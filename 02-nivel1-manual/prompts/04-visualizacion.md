# Fase 4: Visualización y Conclusiones

## Prompt para Claude Code

Copia y pega esto en Claude Code:

---

```
Crea visualizaciones finales y un reporte de conclusiones basado en todo el análisis.

LEE:
- data/silver/*.parquet (datos limpios)
- outputs/reports/eda_report.md (hallazgos del EDA)

VISUALIZACIONES FINALES:

1. DASHBOARD SUMMARY (una sola imagen):
   - Crear figura con subplots (2x2 o 3x2)
   - Incluir las 4-6 visualizaciones más importantes
   - Título general del análisis
   - Guardar como: outputs/figures/dashboard_final.png

2. VISUALIZACIÓN GEOGRÁFICA (si aplica):
   - Mapa o gráfico de barras por estado/región
   - Colorear por intensidad del indicador
   - Guardar como: outputs/figures/mapa_indicador.png

3. VISUALIZACIÓN TEMPORAL (si aplica):
   - Serie de tiempo con tendencia
   - Marcar eventos importantes si los hay
   - Guardar como: outputs/figures/serie_temporal.png

4. COMPARATIVAS:
   - Top 10 vs Bottom 10
   - Antes/Después si hay periodos
   - Guardar como: outputs/figures/comparativa.png

REPORTE FINAL:

Genera outputs/reports/conclusiones_finales.md:

```markdown
# Análisis de [Tema]: Conclusiones Finales

## Resumen Ejecutivo
[3-5 oraciones que resuman TODO el análisis]

## Contexto
- Fuente de datos: datos.gob.mx
- Periodo analizado: [fechas]
- Registros analizados: [número]
- Variables clave: [lista]

## Metodología
1. Descarga de datos del portal de datos abiertos
2. Limpieza y transformación (Bronze → Silver)
3. Análisis exploratorio
4. Visualización de hallazgos

## Hallazgos Principales

### Hallazgo 1: [Título]
[Descripción con números]
[Referencia a visualización]

### Hallazgo 2: [Título]
...

### Hallazgo 3: [Título]
...

## Insights Clave

1. **[Insight 1]**: ...
2. **[Insight 2]**: ...
3. **[Insight 3]**: ...

## Recomendaciones

Basado en el análisis, se recomienda:
1. ...
2. ...
3. ...

## Limitaciones

- [Limitación 1]
- [Limitación 2]

## Próximos Pasos

Para profundizar el análisis:
1. ...
2. ...

## Anexos

- Ver visualizaciones en `outputs/figures/`
- Ver notebook de EDA en `notebooks/01_eda.ipynb`
- Datos limpios en `data/silver/`
```

DATOS GOLD:

Si tiene sentido, crea una tabla agregada en data/gold/:
- Métricas por región
- Indicadores calculados
- Features para posible modelado

ESTILO DE VISUALIZACIONES:
- Usar colores consistentes
- Títulos descriptivos
- Etiquetas legibles
- Tamaño apropiado para presentación

think hard
```

---

## Qué esperar

Claude Code debería:
1. Crear visualizaciones de alta calidad
2. Generar un reporte ejecutivo
3. Sintetizar todos los hallazgos
4. Proponer próximos pasos

## Verificación

```bash
ls outputs/figures/
cat outputs/reports/conclusiones_finales.md
ls data/gold/
```

## Entregables Finales

Al terminar esta fase deberías tener:

```
02-nivel1-manual/
├── data/
│   ├── bronze/           ✓ Datos crudos
│   ├── silver/           ✓ Datos limpios
│   └── gold/             ✓ Métricas agregadas
├── notebooks/
│   └── 01_eda.ipynb      ✓ Análisis exploratorio
├── outputs/
│   ├── figures/
│   │   ├── dashboard_final.png
│   │   ├── correlacion_heatmap.png
│   │   └── ...
│   └── reports/
│       ├── bronze_to_silver.md
│       ├── eda_report.md
│       └── conclusiones_finales.md
```

## Resumen del Nivel 1

Has completado un flujo completo de Data Science:

1. **Scraping** → Obtuviste datos públicos
2. **Bronze → Silver** → Limpiaste y validaste
3. **EDA** → Exploraste y generaste hipótesis
4. **Visualización** → Comunicaste hallazgos

Todo esto ejecutando prompts manualmente, uno por uno.

## Siguiente: Niveles Agénticos

Ahora ve a `03-niveles-agenticos/` para ver cómo automatizar este mismo proceso con:
- Nivel 2: Un solo agente que hace todo
- Nivel 3: Coordinador con subagentes
- Nivel 4: Arquitectura jerárquica completa
