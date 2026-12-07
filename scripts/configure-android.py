#!/usr/bin/env python3
"""Aplica de forma idempotente la configuración Android de SUPER DELIVERY."""
from pathlib import Path
import re
import sys

mobile = Path(sys.argv[1]).resolve()
android = mobile / "android"
manifest = android / "app/src/main/AndroidManifest.xml"
if not manifest.exists():
    raise SystemExit("No existe android/app/src/main/AndroidManifest.xml. Ejecuta primero flutter create.")

text = manifest.read_text(encoding="utf-8")
text = re.sub(r'android:label="[^"]*"', 'android:label="SUPER DELIVERY"', text, count=1)
if 'android:icon=' not in text:
    text = text.replace('<application', '<application\n        android:icon="@mipmap/ic_launcher"', 1)
if 'android.permission.INTERNET' not in text:
    text = text.replace('<application', '    <uses-permission android:name="android.permission.INTERNET" />\n    <application', 1)
manifest.write_text(text, encoding="utf-8")

# Configura el identificador y SDK mínimo sin depender del formato Groovy/Kotlin.
for gradle in (android / "app/build.gradle", android / "app/build.gradle.kts"):
    if not gradle.exists():
        continue
    content = gradle.read_text(encoding="utf-8")
    if gradle.suffix == ".kts":
        content = re.sub(r'applicationId\s*=\s*"[^"]+"', 'applicationId = "com.superdelivery.super_delivery"', content)
        content = re.sub(r'minSdk\s*=\s*flutter\.minSdkVersion', 'minSdk = 23', content)
        content = re.sub(r'namespace\s*=\s*"[^"]+"', 'namespace = "com.superdelivery.super_delivery"', content)
    else:
        content = re.sub(r'applicationId\s+["\'][^"\']+["\']', 'applicationId "com.superdelivery.super_delivery"', content)
        content = re.sub(r'minSdkVersion\s+flutter\.minSdkVersion', 'minSdkVersion 23', content)
        content = re.sub(r'namespace\s+["\'][^"\']+["\']', 'namespace "com.superdelivery.super_delivery"', content)
    gradle.write_text(content, encoding="utf-8")

# Icono vectorial y adaptativo; Android 6+ (minSdk 23) lo admite nativamente.
res = android / "app/src/main/res"
(res / "drawable").mkdir(parents=True, exist_ok=True)
(res / "mipmap-anydpi-v26").mkdir(parents=True, exist_ok=True)
foreground = '''<vector xmlns:android="http://schemas.android.com/apk/res/android" android:width="108dp" android:height="108dp" android:viewportWidth="108" android:viewportHeight="108">
    <path android:fillColor="#FFFFFF" android:pathData="M24,31 L32,31 L39,63 L72,63 L81,40 L42,40 L40,33 L86,33 L75,70 L36,70 Z"/>
    <path android:fillColor="#FFFFFF" android:pathData="M43,77 A5,5 0,1 0,43 87 A5,5 0,1 0,43 77 M70,77 A5,5 0,1 0,70 87 A5,5 0,1 0,70 77"/>
    <path android:fillColor="#FFFFFF" android:pathData="M50,18 L58,18 L58,29 L50,29 Z M45,23 L63,23 L63,29 L45,29 Z"/>
</vector>'''
(res / "drawable/ic_launcher_foreground.xml").write_text(foreground + "\n", encoding="utf-8")
adaptive = '''<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@color/ic_launcher_background" />
    <foreground android:drawable="@drawable/ic_launcher_foreground" />
</adaptive-icon>'''
(res / "mipmap-anydpi-v26/ic_launcher.xml").write_text(adaptive + "\n", encoding="utf-8")
values = res / "values"
values.mkdir(parents=True, exist_ok=True)
colors = values / "ic_launcher_background.xml"
colors.write_text('''<resources><color name="ic_launcher_background">#176B4B</color></resources>\n''', encoding="utf-8")

print("Configuración Android aplicada:")
print("- Nombre: SUPER DELIVERY")
print("- applicationId: com.superdelivery.super_delivery")
print("- minSdk: 23 (Android 6.0)")
print("- Permiso de Internet")
print("- Icono adaptativo de marca")
