# Prompt Nivel 2: Single-Agent

Copia todo el contenido dentro del bloque y pégalo en Claude Code:

---

```
Ejecuta un proyecto completo de Data Science sobre datos abiertos de México.

=== OBJETIVO ===
Descargar, limpiar, analizar y visualizar un dataset del Portal de Datos Abiertos de México (datos.gob.mx).

=== TU TAREA ===
Descompón este proyecto en fases y ejecútalas secuencialmente:

FASE 1 - INGESTIÓN (→ Bronze):
- Descarga un dataset interesante de datos.gob.mx (indicadores socioeconómicos, salud, educación, etc.)
- Si no puedes acceder a la API, busca un CSV público de datos mexicanos
- Guarda RAW en data/bronze/ con metadata.json

FASE 2 - TRANSFORMACIÓN (Bronze → Silver):
- Lee datos de Bronze
- Limpia: nulos, duplicados, tipos de datos
- Estandariza: nombres de columnas en snake_case
- Guarda en data/silver/ como Parquet
- Documenta transformaciones en outputs/reports/

FASE 3 - ANÁLISIS (EDA):
- Carga datos de Silver
- Análisis univariado y bivariado
- Correlaciones y outliers
- Formula 3-5 hipótesis
- Genera visualizaciones en outputs/figures/
- Crea notebook en notebooks/

FASE 4 - CONCLUSIONES:
- Crea métricas agregadas en data/gold/
- Dashboard visual final
- Reporte ejecutivo con hallazgos

=== ESTRUCTURA ===
```
proyecto/
├── data/
│   ├── bronze/     # Datos crudos
│   ├── silver/     # Datos limpios
│   └── gold/       # Métricas
├── notebooks/      # Jupyter
├── outputs/
│   ├── figures/    # Visualizaciones
│   └── reports/    # Reportes
```

=== ENTREGABLES ===
1. data/bronze/*.csv + metadata.json
2. data/silver/*.parquet
3. data/gold/*.parquet
4. notebooks/01_eda.ipynb
5. outputs/figures/dashboard_final.png
6. outputs/reports/conclusiones_finales.md

=== INSTRUCCIONES ===
- Ejecuta TODAS las fases sin esperar confirmación
- Documenta cada decisión
- Si algo falla, intenta una alternativa
- Usa matplotlib y seaborn para gráficos
- Al terminar, muestra un resumen de todo lo generado

think hard
```

---

## Qué esperar

Claude Code debería:
1. Planificar las 4 fases
2. Ejecutar cada una secuencialmente
3. Generar todos los archivos
4. Mostrar un resumen al final

## Duración Estimada

- Tokens: ~50-100K
- Tiempo de ejecución: Variable según complejidad

## Verificación Post-Ejecución

```bash
# Ver estructura generada
tree data outputs notebooks

# Ver reportes
cat outputs/reports/conclusiones_finales.md

# Ver figuras generadas
ls outputs/figures/
```
