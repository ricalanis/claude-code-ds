# Fase 1: Scraping / Descarga de Datos

## Prompt para Claude Code

Copia y pega esto en Claude Code:

---

```
Necesito descargar datos del Portal de Datos Abiertos de México (datos.gob.mx).

OBJETIVO: Obtener un dataset interesante para análisis. Busca datos sobre uno de estos temas:
- Indicadores de pobreza por estado
- Infraestructura de salud
- Indicadores económicos por municipio
- Datos de educación

INSTRUCCIONES:

1. Usa requests o wget para descargar el CSV/JSON desde la API de datos.gob.mx
   - Endpoint base: https://api.datos.gob.mx/v1/
   - Busca un recurso con suficientes registros (>1000)

2. Si no puedes acceder a la API, usa este dataset de ejemplo:
   URL alternativa: https://raw.githubusercontent.com/datos-abiertos-mx/catalogo-datos/main/example_data.csv

3. Guarda el archivo RAW (sin modificar) en: data/bronze/
   - Nombre: {tema}_{fecha_descarga}.csv
   - Ejemplo: pobreza_2024-02-24.csv

4. Crea un archivo de metadata: data/bronze/metadata.json
   {
     "fuente": "datos.gob.mx",
     "url": "<url usada>",
     "fecha_descarga": "<fecha>",
     "descripcion": "<qué contiene>",
     "registros": <número>,
     "columnas": [<lista>]
   }

5. Muéstrame:
   - Las primeras 5 filas del dataset
   - Cuántos registros tiene
   - Lista de columnas

NO modifiques los datos, solo descarga y guarda.
```

---

## Qué esperar

Claude Code debería:
1. Buscar o usar un dataset de datos abiertos
2. Descargarlo a `data/bronze/`
3. Crear el archivo de metadata
4. Mostrarte un preview

## Verificación

Después de ejecutar, verifica:
```bash
ls -la data/bronze/
```

Deberías ver:
- Un archivo CSV o JSON
- metadata.json

## Siguiente Paso

Una vez tengas los datos en Bronze, continúa con:
→ `02-bronze-to-silver.md`
