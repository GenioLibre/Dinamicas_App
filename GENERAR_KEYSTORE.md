# 🔐 GENERAR CERTIFICADO DE FIRMA PARA PLAYSTORE

## Paso 1: Abre PowerShell como Administrador

1. Click derecho en **PowerShell**
2. Selecciona **"Run as administrator"**
3. Navega a tu proyecto:

```powershell
cd "d:\Trabajos\Sistemas\Bingo Cristiano\Flutter App\cartas_cristianas"
```

## Paso 2: Genera el Keystore

Ejecuta este comando (TODO EN UNA LÍNEA):

```powershell
keytool -genkey -v -keystore android/key.jks -keyalg RSA -keysize 2048 -validity 10950 -alias cartas_key
```

## Paso 3: Responde las preguntas

El comando te pedirá información:

```
Enter keystore password: 
Re-enter new password:              ← Escribe tu contraseña (mínimo 6 caracteres)

What is your first and last name?
  [Unknown]: John Doe             ← Tu nombre completo

What is the name of your organizational unit?
  [Unknown]: Development          ← Tu departamento o "Development"

What is the name of your organization?
  [Unknown]: Mi Iglesia           ← Tu iglesia/empresa

What is the name of your City or Locality?
  [Unknown]: Madrid               ← Tu ciudad

What is the name of your State or Province?
  [Unknown]: Madrid               ← Tu provincia

What is the two-letter country code for this unit?
  [Unknown]: ES                   ← Código país (ES=España, US=USA, etc.)

Is CN=John Doe, OU=Development, O=Mi Iglesia, L=Madrid, ST=Madrid, C=ES correct?
  [no]:  yes                      ← Escribe "yes"

Enter key password for <cartas_key>
  (RETURN if same as keystore password):
                                  ← Presiona ENTER (misma contraseña)
```

## Paso 4: Resultado

Si todo es correcto, verás:

```
Generating 2,048 bit RSA key pair and self-signed certificate (SHA256withRSA) with a validity of 10,950 days
    for: CN=John Doe, OU=Development, O=Mi Iglesia, L=Madrid, ST=Madrid, C=ES
Storing keystore to D:\...\cartas_cristianas\android\key.jks
```

✅ Archivo **`android/key.jks`** creado exitosamente

## Paso 5: Configurar key.properties

Abre: `android/key.properties`

Reemplaza `TU_CONTRASEÑA_DEL_KEYSTORE` con la contraseña que creaste:

```properties
storePassword=micontraseña123
keyPassword=micontraseña123
keyAlias=cartas_key
storeFile=key.jks
```

## ⚠️ IMPORTANTE

- 🔒 **Guarda tu contraseña en lugar seguro** (gestor de contraseñas)
- 🚫 **NUNCA** compartas `key.jks` o `key.properties` con nadie
- 📂 **NUNCA** borres `key.jks` (lo necesitarás para futuras versiones)
- 🔗 Los archivos ya están en `.gitignore`, no se subirán a Git

## Próximo paso

Una vez hecho esto, ejecuta:

```powershell
flutter clean
flutter pub get
flutter build appbundle --release
```

¿Listo? ✅
