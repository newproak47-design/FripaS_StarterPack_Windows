# FripaS Starter Pack (Windows)

## Requisitos
- Flutter instalado
- Java JDK instalado
- PowerShell

## Uso
1. Abre PowerShell en la carpeta del proyecto.
2. Ejecuta:
   ```powershell
   powershell -ExecutionPolicy Bypass -File scripts\build_and_sign.ps1 -AppName "FripaS"
   ```
3. El script:
   - Generará el keystore si no existe.
   - Compilará el `.aab`.
   - Lo firmará automáticamente.
   - Guardará todo en `/release/`.
   - Generará capturas verticales automáticas (pendiente implementación).
