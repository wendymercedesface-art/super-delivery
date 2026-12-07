# SUPER DELIVERY

Base inicial de una plataforma de entregas para Android y web, orientada inicialmente a República Dominicana (DOP).

## Incluye
- `apps/mobile`: app Flutter para Android.
- `apps/web`: web Next.js.
- `apps/api`: API NestJS con salud, categorías y solicitudes de pedido persistidas en PostgreSQL.
- `infrastructure/postgres/migrations`: esquema SQL inicial y tabla de solicitudes de pedido.
- `docker-compose.yml`: PostgreSQL/PostGIS y Redis.

## Desarrollo
Requisitos: Node.js 22, pnpm 9, Docker Compose, Flutter estable, JDK y Android SDK para compilar Android.

1. `cp .env.example .env` y cambia la contraseña local.
2. `corepack enable && corepack prepare pnpm@9.15.5 --activate && pnpm install`.
3. `docker compose up -d` (en un volumen nuevo, PostgreSQL aplica los SQL de inicialización; en volúmenes existentes, comprueba y aplica las migraciones pendientes antes de iniciar la API).
4. En terminales separadas: `pnpm dev:api` y `pnpm dev:web`.
5. API: `curl http://localhost:3001/api/v1/health`.
6. Android: `bash scripts/doctor.sh` y `bash scripts/bootstrap-mobile.sh`.

## Integración continua

El workflow `.github/workflows/ci.yml` instala las dependencias JavaScript desde el lockfile, compila API y web, y en Android instala Java 17, analiza Flutter, ejecuta sus pruebas, compila el APK debug y verifica que el archivo no esté vacío. El APK se publica como artifact de GitHub Actions.

## Endpoints disponibles
- `GET /api/v1/health`
- `GET /api/v1/catalog/categories`
- `POST /api/v1/orders`
- `GET /api/v1/orders`
- `GET /api/v1/orders/:id`

Los endpoints de pedidos guardan y leen solicitudes en PostgreSQL. La migración `002_order_submissions.sql` se aplica automáticamente solo cuando PostgreSQL inicializa un volumen nuevo. En volúmenes preexistentes debe aplicarse explícitamente con `psql` antes de iniciar la API. Estas solicitudes aún no están asociadas a cuentas, negocios ni productos verificados.

## Pendiente antes de producción
Autenticación y roles, pedidos vinculados a cuentas y negocios reales, catálogo y comercios administrables, flujo completo de estados, asignación de repartidores, geolocalización, tarifas, pagos, notificaciones, auditoría, pruebas de integración y revisión de seguridad. No procesar pedidos ni pagos reales con esta versión.

## Alcance funcional actual (importante)

La API incluye comprobación de salud, categorías estáticas y solicitudes de pedido persistidas. No existe todavía autenticación ni autorización, alta real de comercios/repartidores, catálogo persistente, cálculo de tarifas, asignación de repartidor, pagos, tracking GPS, notificaciones ni consola administrativa. La interfaz móvil/web es una base visual y no permite completar una compra real. Esta versión es de desarrollo y no debe usarse para recibir pedidos o pagos reales.

No se pueden finalizar integraciones externas sin credenciales y decisiones del propietario (pasarela de pago, mapas, SMS/push, hosting, dominio y firma Android). No guardar esas credenciales en el código ni en el repositorio.
