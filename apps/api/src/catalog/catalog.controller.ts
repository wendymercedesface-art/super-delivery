import { Controller, Get } from '@nestjs/common';

const categories = [
  { id: 'restaurants', name: 'Restaurantes', icon: 'restaurant', active: true },
  { id: 'supermarkets', name: 'Supermercados', icon: 'shopping_cart', active: true },
  { id: 'pharmacies', name: 'Farmacias', icon: 'local_pharmacy', active: true },
  { id: 'stores', name: 'Tiendas', icon: 'storefront', active: true },
];

@Controller('catalog')
export class CatalogController {
  @Get('categories')
  getCategories() {
    return { data: categories };
  }
}
