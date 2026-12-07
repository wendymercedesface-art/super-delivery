# Configuración Android

La app usa Flutter y genera el proyecto nativo Android al ejecutar `flutter create` desde `scripts/bootstrap-mobile.sh` si todavía no existe la carpeta `apps/mobile/android`.

## Valores de aplicación

- Nombre visible: `SUPER DELIVERY`
- Identificador Android: `com.superdelivery.super_delivery`
- SDK mínimo: Android 6.0 (API 23)
- Permiso declarado: `android.permission.INTERNET`
- Icono: vectorial adaptativo con fondo verde de marca
- Versión inicial: `0.1.0+1` (en `apps/mobile/pubspec.yaml`)

El identificador debe tratarse como permanente antes de publicar en Play Store: cambiarlo después crea una aplicación distinta para Android.

## Preparar y compilar

En un entorno con Flutter estable, JDK y Android SDK instalados y con licencias aceptadas:

```bash
bash scripts/doctor.sh
bash scripts/bootstrap-mobile.sh
```

El proceso ejecuta `flutter doctor`, descarga dependencias, analiza Dart, ejecuta pruebas y compila un APK debug. Salida esperada:

`apps/mobile/build/app/outputs/flutter-apk/app-debug.apk`

## Compilación de publicación

No se configura una firma de publicación ni se incluye ningún keystore. Antes de publicar hay que crear una clave privada propia, guardarla fuera del repositorio y configurar la firma release mediante variables/secretos seguros. Nunca subir el keystore ni sus contraseñas a Git.

## Notas de red

La app declara permiso de Internet. Para pruebas con un backend remoto debe configurarse una URL HTTPS en la futura capa de configuración de la app. `localhost` dentro del teléfono apunta al propio teléfono, no al servidor de desarrollo de otro equipo. No se habilita tráfico HTTP sin cifrar globalmente.
