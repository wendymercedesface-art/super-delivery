# Configuración de entornos

## Desarrollo

- API NestJS: `API_PORT` (por defecto 3001), prefijo `/api/v1`.
- Web Next.js: puerto 3000; `NEXT_PUBLIC_API_URL` apunta a la API.
- PostgreSQL/PostGIS: puerto 5432; Redis: puerto 6379.
- Android: identificador previsto `com.superdelivery.super_delivery`; nombre visible `SUPER DELIVERY`.

## Direcciones según entorno

- Navegador en el mismo equipo: `http://localhost:3001/api/v1`.
- Emulador Android: `http://10.0.2.2:3001/api/v1`.
- Teléfono físico: usar la IP LAN del equipo servidor, no `localhost`, y mantener ambos en la misma red. Para producción se requiere URL HTTPS pública.

No se habilitan permisos de ubicación, cámara ni notificaciones hasta implementar una función que realmente los necesite. Se evita solicitar permisos innecesarios.

## Producción pendiente

No desplegar con contraseñas de ejemplo ni servicios expuestos sin protección. Definir proveedor de hosting, dominio, TLS, secretos, política de CORS, proveedor de pagos local y estrategia de copias antes de abrir el servicio al público.
