# SUPER DELIVERY

Plataforma multipropósito de entregas: clientes, restaurantes, supermercados, tiendas, repartidores y administración.

## Arquitectura inicial

- `apps/mobile`: aplicación Flutter para Android.
- `apps/web`: aplicación web Next.js.
- `apps/api`: API NestJS.
- `packages/contracts`: contratos y tipos compartidos.
- `infrastructure`: servicios locales con Docker Compose.
- `docs`: documentación técnica.

## Requisitos del entorno

- Node.js 20+
- pnpm 9+
- Docker Compose
- Flutter SDK (para compilar y ejecutar la app móvil)

## Primeros pasos

1. Copia `.env.example` a `.env`.
2. Instala dependencias JavaScript: `corepack enable && pnpm install`.
3. Inicia PostgreSQL/PostGIS y Redis: `docker compose up -d`.
4. Inicia la API: `pnpm --filter @super-delivery/api start:dev`.
5. Inicia la web: `pnpm --filter @super-delivery/web dev`.

La app Flutter se prepara por separado porque necesita el SDK de Flutter:
`cd apps/mobile && flutter pub get && flutter run`.

## Endpoints iniciales

- `GET /api/v1/health`: comprobación básica de disponibilidad de la API.

## Estado

Scaffold inicial. No incluye todavía autenticación real, pagos, pedidos ni conexión productiva.
No usar en producción hasta completar configuración, migraciones, pruebas y revisión de seguridad.
