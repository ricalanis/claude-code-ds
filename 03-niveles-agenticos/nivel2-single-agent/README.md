# Nivel 2: Single-Agent (Auto-Decomposición)

## Concepto

Un **solo agente** recibe el objetivo completo y:
1. Planifica los pasos internamente
2. Ejecuta cada paso en orden
3. Valida resultados intermedios
4. Genera todos los entregables

```
┌─────────────────────────────────────────────────────────────────────┐
│                     NIVEL 2: SINGLE-AGENT                           │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│   TÚ: "Analiza datos abiertos de México, pipeline completo"        │
│        │                                                            │
│        ▼                                                            │
│   ┌─────────────────────────────────────────────────┐               │
│   │              SINGLE AGENT                       │               │
│   │                                                 │               │
│   │  "Voy a descomponer esto en pasos..."          │               │
│   │                                                 │               │
│   │  [1] Buscar/descargar datos    ████████░░ 20%  │               │
│   │  [2] Guardar en Bronze         ████████░░ 30%  │               │
│   │  [3] Limpiar → Silver          ████████░░ 50%  │               │
│   │  [4] EDA completo              ████████░░ 70%  │               │
│   │  [5] Visualizaciones           ████████░░ 85%  │               │
│   │  [6] Reporte final             ████████░░ 100% │               │
│   │                                                 │               │
│   └─────────────────────────────────────────────────┘               │
│                         │                                           │
│                         ▼                                           │
│                   ENTREGABLES                                       │
│                                                                     │
├─────────────────────────────────────────────────────────────────────┤
│  Autonomía: BAJA  │  Tokens: 1x (eficiente)  │  Contexto: 200K     │
└─────────────────────────────────────────────────────────────────────┘
```

---

## Diferencia con Nivel 1

| Aspecto | Nivel 1 (Manual) | Nivel 2 (Single-Agent) |
|---------|------------------|------------------------|
| Prompts | 4 prompts separados | 1 prompt único |
| Decisiones | Tú defines cada fase | Claude define las fases |
| Intervención | Entre cada fase | Solo al final |
| Contexto | Se reinicia cada prompt | Acumulativo (200K) |
| Control | Total | Por resultado |

---

## Cuándo Usar

| Situación | Nivel 2 es bueno |
|-----------|------------------|
| Tareas pequeñas (<30 min) | El contexto de 200K alcanza |
| Prototipos rápidos | Quieres ver resultados pronto |
| Presupuesto limitado | 1x tokens es lo más eficiente |
| Flujos lineales | No necesitas paralelismo |
| Primera automatización | Siguiente paso después de Nivel 1 |

---

## Cuándo NO Usar

| Situación | Mejor alternativa |
|-----------|-------------------|
| Proyecto muy grande | Nivel 3 o 4 |
| Necesitas especialización | Nivel 3 |
| Quieres paralelismo | Nivel 4 |
| Tarea crítica | Nivel 1 (más control) |
| Contexto insuficiente | Nivel 3+ |

---

## Cómo Ejecutar

### Paso 1: Preparación
```bash
# Asegúrate de tener la configuración
cd ../setup
./init-project.sh
cd ../nivel2-single-agent
```

### Paso 2: Iniciar Claude Code
```bash
claude
```

### Paso 3: Ejecutar el Prompt
1. Abre `prompt.md`
2. Copia TODO el contenido del bloque de código
3. Pégalo en Claude Code
4. Espera a que termine

### Paso 4: Verificar Resultados
```bash
# Ver estructura generada
ls -la data/bronze data/silver data/gold

# Ver reportes
ls -la outputs/reports

# Ver visualizaciones
ls -la outputs/figures
```

---

## Qué Esperar

### Durante la Ejecución
Claude debería mostrar:
1. "Voy a descomponer esta tarea en pasos..."
2. Lista de fases que planea ejecutar
3. Ejecución de cada fase con outputs
4. Resumen al final

### Archivos Generados
```
data/
├── bronze/
│   ├── *.csv (o .json)
│   └── metadata.json
├── silver/
│   └── *.parquet
└── gold/
    └── *.parquet

notebooks/
└── 01_eda.ipynb

outputs/
├── figures/
│   ├── dashboard_final.png
│   └── (varias visualizaciones)
└── reports/
    └── conclusiones_finales.md
```

---

## El Prompt Explicado

El prompt en `prompt.md` tiene esta estructura:

```
=== OBJETIVO ===
Qué queremos lograr (análisis de datos abiertos)

=== TU TAREA ===
Las 4 fases que debe ejecutar:
- FASE 1: Ingestión → Bronze
- FASE 2: Transformación → Silver
- FASE 3: Análisis (EDA)
- FASE 4: Conclusiones

=== ESTRUCTURA ===
Dónde guardar cada cosa

=== ENTREGABLES ===
Lista específica de archivos esperados

=== INSTRUCCIONES ===
Comportamiento esperado (sin esperar confirmación, etc.)
```

---

## Tips para Mejores Resultados

### 1. Sé específico en el objetivo
```
# Menos bueno:
"Analiza datos de México"

# Mejor:
"Analiza datos de indicadores de pobreza por estado de México,
 enfocándote en la correlación con acceso a servicios de salud"
```

### 2. Usa thinking modes para tareas complejas
```
# Al final del prompt, agrega:
think hard
# o
ultrathink
```

### 3. Pide validaciones explícitas
```
# Agrega en las instrucciones:
"Después de cada fase, valida que los archivos se crearon correctamente"
```

---

## Métricas Típicas

| Métrica | Valor esperado |
|---------|----------------|
| Tokens de entrada | ~2-3K |
| Tokens de salida | ~40-60K |
| Tiempo | 5-15 min |
| Archivos generados | 8-15 |

---

## Troubleshooting

### "Se queda sin contexto"
```
# El contexto de 200K no fue suficiente
# Opciones:
1. Usa /compact para reducir
2. Pasa a Nivel 3 para más contexto
3. Simplifica el proyecto
```

### "Falla a mitad de camino"
```
# Claude puede continuar desde donde quedó:
"Continúa desde donde te quedaste. Ya tienes datos en Bronze,
 ahora haz la transformación a Silver y continúa."
```

### "No genera todas las visualizaciones"
```
# Sé más explícito:
"Genera AL MENOS estas visualizaciones:
 - Histogramas de cada variable numérica
 - Matriz de correlación
 - Boxplots por categoría
 - Serie temporal (si aplica)"
```

### "El reporte es muy corto"
```
# Agrega:
"El reporte debe tener al menos 500 palabras e incluir:
 - Resumen ejecutivo
 - 5+ hallazgos con números
 - Recomendaciones accionables"
```

---

## Siguiente Paso

Una vez que domines Nivel 2:

→ Ve a `../nivel3-coordinador/` para ver cómo los **subagentes especializados** mejoran la calidad del análisis.

La diferencia: en lugar de un agente generalista, tendrás un Data Engineer, Data Scientist, y QA Reviewer trabajando en coordinación.
