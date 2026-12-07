#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
MOBILE="$ROOT/apps/mobile"

fail() { echo "ERROR: $*" >&2; exit 1; }
command -v flutter >/dev/null 2>&1 || fail "Flutter SDK no está instalado. Instala Flutter estable y vuelve a ejecutar este script."
command -v java >/dev/null 2>&1 || fail "Java no está instalado. Se necesita un JDK compatible con la versión de Flutter/Gradle instalada."

cd "$MOBILE"
if [[ ! -d android ]]; then
  flutter create --platforms=android --org com.superdelivery --project-name super_delivery .
fi

python3 "$ROOT/scripts/configure-android.py" "$MOBILE"

flutter doctor -v
flutter pub get
flutter analyze
flutter test
flutter build apk --debug

APK="$MOBILE/build/app/outputs/flutter-apk/app-debug.apk"
[[ -s "$APK" ]] || fail "Flutter terminó sin producir un APK válido en la ruta esperada."
if command -v sha256sum >/dev/null 2>&1; then sha256sum "$APK"; fi
echo "APK de depuración generado: $APK"
