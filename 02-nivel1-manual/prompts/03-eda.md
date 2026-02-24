# Fase 3: Análisis Exploratorio de Datos (EDA)

## Prompt para Claude Code

Copia y pega esto en Claude Code:

---

```
Realiza un Análisis Exploratorio de Datos (EDA) completo sobre los datos de Silver.

LEE: data/silver/*.parquet

ANÁLISIS A REALIZAR:

1. OVERVIEW DEL DATASET:
   - Shape (filas x columnas)
   - Tipos de datos
   - Memoria usada
   - Preview de datos

2. ANÁLISIS UNIVARIADO - NUMÉRICAS:
   Para cada variable numérica:
   - Estadísticas: media, mediana, std, min, max, cuartiles
   - Histograma con KDE
   - Boxplot para detectar outliers
   - Guardar gráficos en outputs/figures/

3. ANÁLISIS UNIVARIADO - CATEGÓRICAS:
   Para cada variable categórica:
   - Conteo de valores únicos
   - Top 10 categorías más frecuentes
   - Gráfico de barras
   - Guardar gráficos en outputs/figures/

4. ANÁLISIS BIVARIADO:
   - Matriz de correlación (heatmap)
   - Scatter plots de variables con alta correlación
   - Análisis de categorías vs numéricas (boxplots por grupo)

5. ANÁLISIS TEMPORAL (si hay fechas):
   - Tendencias en el tiempo
   - Estacionalidad
   - Anomalías temporales

6. ANÁLISIS GEOGRÁFICO (si hay estados/municipios):
   - Distribución por región
   - Mapa de calor si es posible
   - Top/Bottom estados

7. DETECCIÓN DE OUTLIERS:
   - Método IQR
   - Z-score para variables normales
   - Listar outliers significativos

8. HIPÓTESIS:
   Basado en lo observado, formula 3-5 hipótesis:
   - H1: "..."
   - H2: "..."
   - H3: "..."

9. CONCLUSIONES PRELIMINARES:
   - 5 hallazgos principales
   - Patrones interesantes
   - Anomalías detectadas
   - Preguntas que surgen

OUTPUTS:

1. Jupyter Notebook: notebooks/01_eda.ipynb
   - Código ejecutable
   - Visualizaciones inline
   - Markdown explicativo

2. Reporte: outputs/reports/eda_report.md
   - Resumen ejecutivo
   - Hallazgos clave
   - Hipótesis
   - Visualizaciones referenciadas

3. Visualizaciones en outputs/figures/:
   - distribucion_*.png
   - correlacion_heatmap.png
   - temporal_*.png (si aplica)
   - geografico_*.png (si aplica)
   - outliers_*.png

USA: matplotlib, seaborn, pandas

ultrathink
```

---

## Qué esperar

Claude Code debería:
1. Cargar datos de Silver
2. Realizar análisis exhaustivo
3. Generar múltiples visualizaciones
4. Formular hipótesis basadas en datos
5. Crear notebook y reporte

## Verificación

```bash
ls outputs/figures/
cat outputs/reports/eda_report.md
```

## Preguntas a Responder

Después del EDA deberías poder responder:
- ¿Cuáles son las variables más importantes?
- ¿Hay correlaciones significativas?
- ¿Existen outliers problemáticos?
- ¿Qué patrones emergen?

## Siguiente Paso

→ `04-visualizacion.md`
