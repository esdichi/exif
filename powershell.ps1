Add-Type -AssemblyName System.Drawing

# 1. Asegúrate de incluir la extensión correcta (.jpg, .jpeg, .png)
$ruta = "C:\Users\equipo\Desktop\9 como sacar los datos de una foto\IMG-20171001-WA0000.jpg"

if (Test-Path $ruta) {
    try {
        $img = [System.Drawing.Image]::FromFile($ruta)
        
        if ($img.PropertyItems.Count -eq 0) {
            Write-Host "El archivo existe pero NO contiene metadatos EXIF (común en fotos de WhatsApp)." -ForegroundColor Yellow
        } else {
            $img.PropertyItems | ForEach-Object {
                # Evita error si $_.Value es nulo o contiene bytes binarios no imprimibles
                $valString = if ($_.Value) { 
                    [System.Text.Encoding]::UTF8.GetString($_.Value) -replace '[^\x20-\x7E]', '' 
                } else { '' }

                [PSCustomObject]@{
                    ID    = "0x{0:X4}" -f $_.Id
                    Type  = $_.Type
                    Len   = $_.Len
                    Value = $valString
                }
            }
        }
        $img.Dispose()
    } catch {
        Write-Error "Error al procesar la imagen: $_"
    }
} else {
    Write-Host "Archivo no encontrado. Revisa la extensión o el nombre de la ruta." -ForegroundColor Red
}
