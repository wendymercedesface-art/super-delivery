# API MVP (prototipo)

Prefijo: `/api/v1`.

- `GET /health`: estado de la API.
- `GET /catalog/categories`: categorías iniciales.
- `POST /orders`: crea un pedido de prueba. Body: `{ "customerName": "Ana", "address": "Calle ...", "items": [{ "name": "Producto", "quantity": 2, "unitPrice": 150 }] }`.
- `GET /orders`: lista los pedidos creados durante la ejecución actual.
- `GET /orders/:id`: consulta un pedido.

**Limitación:** los pedidos del API actual viven en memoria y desaparecen al reiniciar. El SQL de `infrastructure/postgres/migrations/001_initial_schema.sql` es el esquema inicial propuesto, pero todavía no está conectado al backend. No hay autenticación, asignación de repartidor, cobros ni operación real.
