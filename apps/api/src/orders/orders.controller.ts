import { Body, Controller, Get, Param, Post } from '@nestjs/common';
import { OrdersService } from './orders.service';

@Controller('orders')
export class OrdersController {
  constructor(private readonly orders: OrdersService) {}

  @Post()
  async create(@Body() body: unknown) {
    return { data: await this.orders.create(body) };
  }

  @Get()
  async findAll() { return { data: await this.orders.findAll() }; }

  @Get(':id')
  async findOne(@Param('id') id: string) {
    return { data: await this.orders.findOne(id) };
  }
}
