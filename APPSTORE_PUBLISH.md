# 📱 Publicar Cartas Cristianas en App Store

## Requisitos Previos
- ✅ Cuenta Apple Developer ($99/año)
- ✅ Mac con Xcode instalado
- ✅ Certificados y Provisioning Profiles

---

## 1️⃣ PREPARAR LA APLICACIÓN

### 1.1 Actualiza versión en pubspec.yaml
```yaml
version: 1.0.0+1  # Cambiar cuando hagas actualizaciones
# Formato: major.minor.patch+buildNumber
# Ejemplo: 1.0.1+2 (versión 1.0.1, build 2)
```

### 1.2 Ejecuta estos comandos en terminal:

```bash
# Limpia compilaciones anteriores
flutter clean

# Obtiene dependencias
flutter pub get

# Actualiza código generado
dart run build_runner build --delete-conflicting-outputs
```

---

## 2️⃣ GENERAR ARCHIVO PARA APP STORE

### 2.1 Desde Mac (necesario):
```bash
cd ios
pod install --repo-update
cd ..

# Genera el .ipa (iOS app package)
flutter build ipa --release
```

**Resultado:** Archivo ubicado en `build/ios/ipa/cartas_cristianas.ipa`

---

## 3️⃣ CONFIGURAR EN APPLE DEVELOPER & APP STORE CONNECT

### 3.1 Crear App ID
1. Ve a [Apple Developer - Certificates, Identifiers & Profiles](https://developer.apple.com/account/resources/identifiers/list)
2. Click "+" → Identifiers → App IDs
3. Ingresa:
   - **App Name:** Cartas Cristianas
   - **Bundle ID:** com.tucompania.cartascristianas (o similar único)
   - Selecciona los servicios necesarios (push notifications, etc.)

### 3.2 Crear Certificate
1. En Developer Account → Certificates
2. Crea un "Apple Distribution Certificate"
3. Descárgalo y añádelo a tu Keychain

### 3.3 Crear Provisioning Profile
1. Crea un "App Store Distribution" provisioning profile
2. Descárgalo y abre con Xcode

---

## 4️⃣ CONFIGURAR APP STORE CONNECT

### 4.1 Crear la app en App Store Connect
1. Ve a [App Store Connect](https://appstoreconnect.apple.com)
2. Apps → New App
3. Rellena:
   - **Name:** Cartas Cristianas
   - **Bundle ID:** (el que creaste en Developer)
   - **SKU:** cartascristianas-001 (identificador único)
   - **User Access:** Selecciona categoria

### 4.2 Rellena información requerida:
- ✏️ **Descripción** (máx 4000 caracteres)
- 📸 **Screenshots** (mínimo 2, máximo 5)
  - iPhone (1170x2532 px)
  - iPad (2048x2732 px)
- 🖼️ **Preview** (opcional, video de producto)
- 📋 **Palabras clave** (10 máximo)
- 📧 **Información de soporte**
- 🔒 **Política de privacidad** (URL)
- ⚖️ **Categoría edad**

### 4.3 Configuración técnica:
- **Version Release Notes** (cambios en esta versión)
- **Build:** Selecciona el que subiste
- **Rating Questionnaire** (contenido clasificado)
- **Pricing & Availability:** Define precio/región

---

## 5️⃣ SUBIR BUILD CON XCODE

### 5.1 Abre Xcode:
```bash
open ios/Runner.xcworkspace
```

### 5.2 En Xcode:
1. Product → Archive
2. (Espera a que compile y archive)
3. Window → Organizer
4. Selecciona el Archive más reciente
5. Click "Distribute App"
6. Elige "App Store Connect"
7. Sigue los pasos de distribución

### Alternativa con Apple Transporter:
1. Descarga [Apple Transporter](https://apps.apple.com/us/app/transporter/id1450874784)
2. Abre `build/ios/ipa/cartas_cristianas.ipa`
3. Click "Deliver"

---

## 6️⃣ VALIDACIÓN Y ENVÍO

### 6.1 En App Store Connect:
1. Espera a que Apple valide tu build (10-30 min)
2. Si hay errores, corrige en la app y sube nuevo build

### 6.2 Completar formularios:
- ✅ App review information (instrucciones prueba si es necesario)
- ✅ Advertencias de contenido (si aplica)
- ✅ Información de contacto

### 6.3 Enviar a revisión:
1. Todas las secciones deben estar completas (✅)
2. Click "Submit for Review"
3. Apple revisa en 24-48 horas

---

## ⚠️ IMPORTANTE - CONFIGURACIÓN PROYECTO

Verifica que estos valores en tu proyecto sean correctos:

### En `ios/Runner.xcodeproj/project.pbxproj`:
```
PRODUCT_BUNDLE_IDENTIFIER = com.tucompania.cartascristianas
DEVELOPMENT_TEAM = XXXXXXXXXX  (Tu Team ID)
```

### En `ios/Runner/Info.plist`:
```xml
<key>CFBundleIdentifier</key>
<string>$(PRODUCT_BUNDLE_IDENTIFIER)</string>
```

---

## 🔍 Checklist Final

- [ ] Version en pubspec.yaml actualizada
- [ ] `flutter clean && flutter pub get` ejecutado
- [ ] Build generado sin errores
- [ ] Certificados Apple configurados
- [ ] Bundle ID único registrado
- [ ] Descripción y capturas listas
- [ ] Política de privacidad disponible
- [ ] Categoría de contenido seleccionada
- [ ] Información de contacto completa
- [ ] Build subido a App Store Connect
- [ ] Validación exitosa de Apple
- [ ] Enviado a revisión

---

## 📞 Soporte

Si encuentras errores:
1. Revisa los logs: `flutter logs`
2. Verifica certificados en Keychain Access
3. Consulta [Flutter Docs - App Store](https://flutter.dev/docs/deployment/ios)
4. Contacita [Apple Developer Support](https://developer.apple.com/support/)

¡Éxito! 🎉
