# Skill: EDA Analysis

---
name: eda-analysis
description: Ejecuta un análisis exploratorio de datos completo
trigger: /eda
---

## Descripción

Este skill ejecuta un Análisis Exploratorio de Datos (EDA) completo sobre un dataset.

## Uso

```
/eda data/silver/mi_dataset.parquet
```

o

```
/eda data/silver/mi_dataset.csv
```

## Proceso

Cuando se invoque este skill, ejecutar los siguientes pasos:

### 1. Carga y Overview
```python
import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

# Cargar datos
df = pd.read_parquet(path)  # o read_csv

# Overview
print(f"Shape: {df.shape}")
print(f"\nInfo:")
df.info()
print(f"\nDescribe:")
df.describe()
print(f"\nNulos:")
df.isnull().sum()
```

### 2. Análisis de Variables Numéricas
Para cada variable numérica:
- Histograma
- Boxplot
- Estadísticas (media, mediana, std, min, max)

### 3. Análisis de Variables Categóricas
Para cada variable categórica:
- Value counts
- Barplot de frecuencias

### 4. Análisis de Correlaciones
```python
# Matriz de correlación
corr = df.select_dtypes(include='number').corr()
plt.figure(figsize=(10, 8))
sns.heatmap(corr, annot=True, cmap='coolwarm', center=0)
plt.title('Matriz de Correlación')
plt.savefig('outputs/figures/correlacion.png', dpi=150, bbox_inches='tight')
```

### 5. Detección de Outliers
```python
# Para cada variable numérica
Q1 = df[col].quantile(0.25)
Q3 = df[col].quantile(0.75)
IQR = Q3 - Q1
outliers = df[(df[col] < Q1 - 1.5*IQR) | (df[col] > Q3 + 1.5*IQR)]
```

### 6. Missing Values
```python
# Visualización de nulos
plt.figure(figsize=(10, 6))
sns.heatmap(df.isnull(), cbar=True, yticklabels=False)
plt.title('Missing Values')
plt.savefig('outputs/figures/missing_values.png', dpi=150, bbox_inches='tight')
```

## Output

### Visualizaciones
Guardar en `outputs/figures/`:
- `distribucion_{variable}.png` - Para cada variable numérica
- `frecuencia_{variable}.png` - Para cada variable categórica
- `correlacion.png` - Matriz de correlación
- `missing_values.png` - Mapa de valores faltantes
- `boxplots.png` - Boxplots de variables numéricas

### Reporte
Generar `outputs/reports/eda_report.md`:

```markdown
# Reporte de EDA

## Dataset
- Archivo: {path}
- Registros: {n_rows}
- Variables: {n_cols}

## Variables Numéricas
| Variable | Media | Mediana | Std | Min | Max | Nulos |
|----------|-------|---------|-----|-----|-----|-------|
| ... | ... | ... | ... | ... | ... | ... |

## Variables Categóricas
| Variable | Categorías | Más Frecuente | Nulos |
|----------|------------|---------------|-------|
| ... | ... | ... | ... |

## Correlaciones Relevantes
- {var1} vs {var2}: {corr} (alta correlación positiva)
- ...

## Outliers Detectados
| Variable | # Outliers | % del Total |
|----------|------------|-------------|
| ... | ... | ... |

## Missing Values
| Variable | # Nulos | % |
|----------|---------|---|
| ... | ... | ... |

## Observaciones Principales
1. ...
2. ...
3. ...

## Próximos Pasos Sugeridos
1. ...
2. ...
```

## Dependencias

```python
pandas
matplotlib
seaborn
numpy
```

## Ejemplo de Invocación

```
> /eda data/silver/ventas_clean.parquet

Ejecutando EDA en data/silver/ventas_clean.parquet...

✓ Dataset cargado: 10,000 registros x 15 columnas
✓ Análisis de variables numéricas completado
✓ Análisis de variables categóricas completado
✓ Matriz de correlación generada
✓ Outliers detectados
✓ Reporte generado en outputs/reports/eda_report.md
✓ Visualizaciones guardadas en outputs/figures/

Resumen:
- 8 variables numéricas
- 7 variables categóricas
- 3 correlaciones fuertes detectadas
- 2.3% de valores faltantes
```
