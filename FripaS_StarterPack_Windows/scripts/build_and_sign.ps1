param(
    [string]$AppName = "FripaS"
)

$keystorePath = "android/app/ia_gents_genius.keystore"
$keyAlias = "ia_gents"
$keyPass = "12345678"

Write-Host "==== FripaS Build Script ===="

# 1. Generar keystore si no existe
if (!(Test-Path $keystorePath)) {
    Write-Host "No se encontró el keystore. Creando uno nuevo..."
    & keytool -genkeypair -v `
        -keystore $keystorePath `
        -alias $keyAlias `
        -keyalg RSA `
        -keysize 2048 `
        -validity 10000 `
        -storepass $keyPass `
        -keypass $keyPass `
        -dname "CN=FripaS, OU=Dev, O=FripaS, L=City, S=State, C=ES"
}

# 2. Compilar appbundle
Write-Host "Compilando .aab..."
flutter build appbundle

# 3. Copiar resultado a /release/
$version = (Select-String -Path "pubspec.yaml" -Pattern 'version:' | ForEach-Object { $_.ToString().Split(' ')[1] })
if (-not $version) { $version = "1.0.0" }
$outputFile = "release/${AppName}_v${version}.aab"
Copy-Item "build/app/outputs/bundle/release/app-release.aab" $outputFile -Force

Write-Host "Build finalizado. Archivo en $outputFile"

# 4. Generar capturas automáticas (verticales)
Write-Host "Generando capturas automáticas (verticales)..."
# TODO: Implementar generación automática de capturas
