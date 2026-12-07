# Arquitectura — SUPER DELIVERY

## Principios

1. Backend como autoridad para precios, permisos, pedidos y pagos.
2. Modularidad por dominio.
3. Validación en los límites de cada módulo.
4. Registro auditable de cambios de estados sensibles.
5. Dinero representado en unidades menores enteras (centavos), nunca `float`.
6. Fechas almacenadas en UTC y presentadas según zona horaria.
7. Separación entre entornos local, pruebas y producción.

## Decisiones pendientes

- Proveedor de autenticación y estrategia de verificación.
- Pasarela de pago compatible con República Dominicana.
- Proveedor de mapas/geocodificación.
- Política de retención y privacidad.
- Estrategia de despliegue y copias de seguridad.
