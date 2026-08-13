from PIL import Image
from PIL.ExifTags import TAGS, GPSTAGS

def extraer_metadatos(ruta_imagen):
    imagen = Image.open(ruta_imagen)
    exif_data = imagen.getexif()

    if not exif_data:
        print("No se encontraron metadatos EXIF.")
        return

    # Iterar sobre las etiquetas EXIF principales
    for tag_id, value in exif_data.items():
        tag_name = TAGS.get(tag_id, tag_id)
        print(f"{tag_name}: {value}")

    # Para obtener coordenadas GPS si existen
    gps_ifd = exif_data.get_ifd(0x8825)
    for key, val in gps_ifd.items():
        print(f"GPS_{GPSTAGS.get(key, key)}: {val}")

extraer_metadatos("fotografia.jpg")
