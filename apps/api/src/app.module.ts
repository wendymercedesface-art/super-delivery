import { Module } from '@nestjs/common';
import { HealthModule } from './health/health.module';
import { CatalogModule } from './catalog/catalog.module';
import { OrdersModule } from './orders/orders.module';
import { DatabaseModule } from './database/database.module';

@Module({
  imports: [DatabaseModule, HealthModule, CatalogModule, OrdersModule],
})
export class AppModule {}
