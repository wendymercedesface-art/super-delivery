#!/usr/bin/env bash
set -u
check() {
  local name="$1"; shift
  if command -v "$1" >/dev/null 2>&1; then
    printf 'OK   %-12s %s\n' "$name" "$("$@" 2>&1 | head -n 1)"
  else
    printf 'FALTA %-11s no instalado\n' "$name"
  fi
}
check Node node --version
check npm npm --version
check pnpm pnpm --version
check Git git --version
check Docker docker --version
check Flutter flutter --version
check Dart dart --version
check Java java -version
if [[ -n "${ANDROID_HOME:-}${ANDROID_SDK_ROOT:-}" ]]; then
  echo "OK   Android SDK  variable de entorno configurada"
else
  echo "FALTA Android SDK  define ANDROID_HOME o ANDROID_SDK_ROOT"
fi
