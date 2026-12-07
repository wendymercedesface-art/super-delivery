import { Injectable, NotFoundException, BadRequestException } from '@nestjs/common';
import { randomUUID } from 'node:crypto';
import { QueryResultRow } from 'pg';
import { DatabaseService } from '../database/database.service';

export type OrderStatus = 'pending' | 'accepted' | 'preparing' | 'on_the_way' | 'delivered' | 'cancelled';
export interface OrderItem { name: string; quantity: number; unitPrice: number }
export interface Order { id: string; customerName: string; address: string; items: OrderItem[]; total: number; currency: 'DOP'; status: OrderStatus; createdAt: string }

interface StoredOrder extends QueryResultRow {
  id: string;
  customer_name: string;
  delivery_address: string;
  items: OrderItem[];
  total_dop: string;
  status: OrderStatus;
  created_at: Date;
}

@Injectable()
export class OrdersService {
  constructor(private readonly database: DatabaseService) {}

  async create(input: unknown): Promise<Order> {
    if (!input || typeof input !== 'object') {
      throw new BadRequestException('El cuerpo del pedido no es válido.');
    }
    const payload = input as Record<string, unknown>;
    const customerName = typeof payload.customerName === 'string' ? payload.customerName.trim() : '';
    const address = typeof payload.address === 'string' ? payload.address.trim() : '';
    if (!customerName || customerName.length > 120 || !address || address.length > 500 || !Array.isArray(payload.items) || payload.items.length === 0 || payload.items.length > 50) {
      throw new BadRequestException('Indica nombre, dirección y al menos un artículo.');
    }
    const items = payload.items as unknown[];
    for (const rawItem of items) {
      if (!rawItem || typeof rawItem !== 'object') throw new BadRequestException('Los artículos contienen datos inválidos.');
      const item = rawItem as Record<string, unknown>;
      if (typeof item.name !== 'string' || !item.name.trim() || item.name.length > 160 || !Number.isInteger(item.quantity) || Number(item.quantity) < 1 || Number(item.quantity) > 100 || typeof item.unitPrice !== 'number' || !Number.isFinite(item.unitPrice) || item.unitPrice < 0 || item.unitPrice > 1000000) {
        throw new BadRequestException('Los artículos contienen datos inválidos.');
      }
    }
    const normalizedItems = items as OrderItem[];
    const total = normalizedItems.reduce((sum, item) => sum + item.quantity * item.unitPrice, 0);
    if (!Number.isFinite(total) || total > 100000000) {
      throw new BadRequestException('El total del pedido supera el límite permitido.');
    }
    const orderItems = normalizedItems.map((item) => ({ ...item, name: item.name.trim() }));
    const result = await this.database.query<StoredOrder>(
      `INSERT INTO order_submissions (id, customer_name, delivery_address, items, total_dop)
       VALUES ($1, $2, $3, $4::jsonb, $5)
       RETURNING id, customer_name, delivery_address, items, total_dop, status, created_at`,
      [randomUUID(), customerName, address, JSON.stringify(orderItems), Math.round(total * 100) / 100],
    );
    return this.toOrder(result.rows[0]);
  }

  async findAll(): Promise<Order[]> {
    const result = await this.database.query<StoredOrder>(
      `SELECT id, customer_name, delivery_address, items, total_dop, status, created_at
       FROM order_submissions
       ORDER BY created_at DESC, id DESC`,
    );
    return result.rows.map((row) => this.toOrder(row));
  }

  async findOne(id: string): Promise<Order> {
    if (!/^[0-9a-f]{8}-[0-9a-f]{4}-[1-8][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i.test(id)) {
      throw new NotFoundException('Pedido no encontrado.');
    }
    const result = await this.database.query<StoredOrder>(
      `SELECT id, customer_name, delivery_address, items, total_dop, status, created_at
       FROM order_submissions
       WHERE id = $1`,
      [id],
    );
    if (!result.rows[0]) throw new NotFoundException('Pedido no encontrado.');
    return this.toOrder(result.rows[0]);
  }

  private toOrder(row: StoredOrder): Order {
    return {
      id: row.id,
      customerName: row.customer_name,
      address: row.delivery_address,
      items: row.items,
      total: Number(row.total_dop),
      currency: 'DOP',
      status: row.status,
      createdAt: row.created_at.toISOString(),
    };
  }
}
