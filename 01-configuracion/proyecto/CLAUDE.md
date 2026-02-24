# Proyecto: Análisis de Datos Abiertos de México

## Descripción
Análisis de datos públicos del portal datos.gob.mx usando arquitectura Medallion.

## Estructura del Proyecto

```
proyecto/
├── data/
│   ├── bronze/          # Datos crudos (sin transformar)
│   ├── silver/          # Datos limpios (validados, tipados)
│   └── gold/            # Datos listos para análisis/ML
├── outputs/
│   ├── figures/         # Visualizaciones
│   └── reports/         # Reportes generados
├── notebooks/           # Jupyter notebooks de exploración
└── src/                 # Código fuente
```

## Arquitectura Medallion

### Bronze (Raw)
- Datos exactamente como vienen de la fuente
- Sin transformaciones
- Source of truth
- Formato: CSV, JSON original

### Silver (Enriched)
- Datos limpios y validados
- Tipos de datos correctos
- Nulos manejados
- Deduplicados
- Formato: Parquet

### Gold (Curated)
- Métricas calculadas
- Agregaciones listas para consumo
- Features para ML
- Formato: Parquet

## Convenciones de Código

- Python 3.11+
- pandas para DataFrames
- Nombres de archivos: snake_case
- Docstrings en español
- Type hints obligatorios

## Comandos Útiles

```bash
# Instalar dependencias
pip install -r requirements.txt

# Ejecutar pipeline completo
python src/pipeline.py

# Ejecutar tests
pytest tests/
```

## Subagentes Disponibles

Los agentes en `.claude/agents/` están configurados para:

1. **data-engineer**: Ingestión y transformación Bronze → Silver
2. **data-scientist**: EDA, hipótesis, feature engineering
3. **ml-engineer**: Modelado y evaluación
4. **qa-reviewer**: Validación de calidad y reproducibilidad

## Skills Disponibles

- `/eda-analysis`: Ejecuta análisis exploratorio completo

## Datos

Fuente: Portal de Datos Abiertos de México (datos.gob.mx)

## Notas

- Siempre validar datos después de cada transformación
- Documentar decisiones en los notebooks
- Generar visualizaciones en `outputs/figures/`
