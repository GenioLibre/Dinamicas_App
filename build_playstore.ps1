# Script para automatizar la publicación en PlayStore
# Ejecutar desde PowerShell como administrador

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "PUBLICAR EN GOOGLE PLAY STORE" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Paso 1: Verificar que Flutter está instalado
Write-Host "[1/6] Verificando Flutter..." -ForegroundColor Yellow
flutter --version | Out-Null
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Flutter no está instalado o no está en PATH" -ForegroundColor Red
    exit 1
}
Write-Host "✅ Flutter encontrado" -ForegroundColor Green
Write-Host ""

# Paso 2: Verificar key.properties
Write-Host "[2/6] Verificando key.properties..." -ForegroundColor Yellow
if (-not (Test-Path "android/key.properties")) {
    Write-Host "⚠️  No existe android/key.properties" -ForegroundColor Red
    Write-Host "Ejecuta primero: GENERAR_KEYSTORE.md" -ForegroundColor Red
    exit 1
}
Write-Host "✅ key.properties encontrado" -ForegroundColor Green
Write-Host ""

# Paso 3: Verificar key.jks
Write-Host "[3/6] Verificando certificado de firma..." -ForegroundColor Yellow
if (-not (Test-Path "android/key.jks")) {
    Write-Host "⚠️  No existe android/key.jks" -ForegroundColor Red
    Write-Host "Ejecuta primero: GENERAR_KEYSTORE.md" -ForegroundColor Red
    exit 1
}
Write-Host "✅ Certificado encontrado" -ForegroundColor Green
Write-Host ""

# Paso 4: Limpiar y actualizar dependencias
Write-Host "[4/6] Limpiando compilaciones anteriores y actualizando dependencias..." -ForegroundColor Yellow
flutter clean
flutter pub get
Write-Host "✅ Dependencias actualizadas" -ForegroundColor Green
Write-Host ""

# Paso 5: Generar build release
Write-Host "[5/6] Generando App Bundle para PlayStore..." -ForegroundColor Yellow
Write-Host "⏳ Este proceso puede tardar 2-5 minutos..." -ForegroundColor Cyan
flutter build appbundle --release
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Error al generar el build" -ForegroundColor Red
    exit 1
}
Write-Host "✅ App Bundle generado exitosamente" -ForegroundColor Green
Write-Host ""

# Paso 6: Mostrar resultado
Write-Host "[6/6] Resumen de compilación" -ForegroundColor Yellow
$aabFile = "build/app/outputs/bundle/release/app-release.aab"
if (Test-Path $aabFile) {
    $fileSize = (Get-Item $aabFile).Length / 1MB
    Write-Host "✅ Archivo generado: $aabFile" -ForegroundColor Green
    Write-Host "📊 Tamaño: $([math]::Round($fileSize, 2)) MB" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "🎉 ¡LISTO PARA PUBLICAR!" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "Próximos pasos:" -ForegroundColor Yellow
    Write-Host "1. Ve a https://play.google.com/console" -ForegroundColor White
    Write-Host "2. Crea una nueva app (o abre la existente)" -ForegroundColor White
    Write-Host "3. Ve a 'Releases' > 'Production'" -ForegroundColor White
    Write-Host "4. Click 'Create new release'" -ForegroundColor White
    Write-Host "5. Sube el archivo: $aabFile" -ForegroundColor White
    Write-Host "6. Completa información requerida y publica" -ForegroundColor White
    Write-Host ""
    Write-Host "Consulta PLAYSTORE_PUBLISH.md para más detalles" -ForegroundColor Cyan
} else {
    Write-Host "❌ Error: No se encontró el archivo AAB" -ForegroundColor Red
    exit 1
}
