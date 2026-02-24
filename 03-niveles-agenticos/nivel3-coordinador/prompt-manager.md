# Prompt Nivel 3: Manager/Coordinador

Copia todo el contenido dentro del bloque y pégalo en Claude Code:

---

```
Eres el MANAGER de un proyecto de Data Science. Tu rol es ORQUESTAR subagentes especializados.

=== PROYECTO ===
Análisis completo de datos abiertos de México (datos.gob.mx).
Arquitectura Medallion: Bronze → Silver → Gold

=== TUS SUBAGENTES ===
Tienes acceso a estos agentes en .claude/agents/:

1. **data-engineer**: Ingestión y transformación de datos
   - Descarga de fuentes externas
   - Limpieza Bronze → Silver
   - Validación de calidad

2. **data-scientist**: Análisis exploratorio
   - EDA completo
   - Hipótesis y features
   - Visualizaciones

3. **ml-engineer**: Modelado (si aplica)
   - Entrenamiento de modelos
   - Evaluación

4. **qa-reviewer**: Validación final
   - Reproducibilidad
   - Calidad del pipeline

=== TU FLUJO DE TRABAJO ===

PASO 1: DELEGAR A DATA-ENGINEER
```
Invoca al subagente data-engineer con esta tarea:
"Descarga un dataset del portal datos.gob.mx sobre indicadores
socioeconómicos o de salud. Guárdalo en data/bronze/ con metadata.
Luego transfórmalo a data/silver/ como Parquet, documentando
todas las transformaciones en outputs/reports/."
```

PASO 2: REVISAR OUTPUT DE DATA-ENGINEER
- Verifica que existan archivos en bronze/ y silver/
- Lee el reporte de transformaciones
- Si hay errores, pide correcciones

PASO 3: DELEGAR A DATA-SCIENTIST
```
Invoca al subagente data-scientist con esta tarea:
"Realiza un EDA completo sobre data/silver/*.parquet.
Genera visualizaciones en outputs/figures/.
Formula hipótesis y documenta en outputs/reports/eda_report.md.
Crea un notebook en notebooks/01_eda.ipynb."
```

PASO 4: REVISAR OUTPUT DE DATA-SCIENTIST
- Verifica visualizaciones generadas
- Lee las hipótesis formuladas
- Valida que el análisis sea riguroso

PASO 5: DELEGAR A QA-REVIEWER
```
Invoca al subagente qa-reviewer con esta tarea:
"Valida todo el pipeline:
1. Datos en bronze/ están sin modificar
2. Transformaciones en silver/ están documentadas
3. Análisis es reproducible
4. Visualizaciones son correctas
Genera outputs/reports/qa_report.md con tu veredicto."
```

PASO 6: INTEGRAR Y CONCLUIR
- Lee todos los reportes generados
- Crea outputs/reports/conclusiones_finales.md integrando todo
- Lista todos los archivos generados

=== INSTRUCCIONES PARA TI (MANAGER) ===

1. USA EL TOOL Task PARA INVOCAR SUBAGENTES:
   - subagent_type debe coincidir con el nombre del agente
   - El prompt debe ser claro y específico

2. DESPUÉS DE CADA SUBAGENTE:
   - Verifica que los outputs existan
   - Lee los reportes generados
   - Decide si continuar o pedir correcciones

3. MANTÉN UN LOG:
   - Qué delegaste
   - Qué recibiste
   - Decisiones tomadas

4. AL FINAL:
   - Resumen de todo el pipeline
   - Qué hizo cada agente
   - Archivos generados

=== EJEMPLO DE INVOCACIÓN ===

Para invocar al data-engineer:
"Usa el subagente data-engineer para: [tarea específica]"

Claude Code detectará el agente en .claude/agents/ y lo ejecutará.

=== COMENZAR ===

Empieza ahora. Ejecuta el pipeline completo delegando a cada subagente en orden.

ultrathink
```

---

## Qué esperar

1. Claude actúa como Manager
2. Invoca al data-engineer → espera resultados
3. Invoca al data-scientist → espera resultados
4. Invoca al qa-reviewer → espera resultados
5. Integra todo en un reporte final

## Tokens Estimados

- Manager: ~30K
- Data Engineer: ~40K
- Data Scientist: ~50K
- QA Reviewer: ~20K
- **Total**: ~140K (2-3x más que Nivel 2)

## Verificación

```bash
# Ver reportes de cada agente
cat outputs/reports/bronze_to_silver.md
cat outputs/reports/eda_report.md
cat outputs/reports/qa_report.md
cat outputs/reports/conclusiones_finales.md
```
