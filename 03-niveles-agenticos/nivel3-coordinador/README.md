# Nivel 3: Coordinador (2-Tier)

## Concepto

Un **Manager/Coordinador** orquesta múltiples **subagentes especializados**. Cada subagente tiene su propio contexto (200K) y expertise.

```
┌─────────────────────────────────────────────────────────────────────┐
│                     NIVEL 3: COORDINADOR                            │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│   TÚ: "Analiza datos abiertos de México, pipeline completo"        │
│        │                                                            │
│        ▼                                                            │
│   ┌─────────────────────────────────────┐                           │
│   │           MANAGER                   │                           │
│   │   "Voy a coordinar especialistas"   │                           │
│   └─────────────────┬───────────────────┘                           │
│                     │                                               │
│        ┌────────────┼────────────┬────────────┐                     │
│        │            │            │            │                     │
│        ▼            ▼            ▼            ▼                     │
│   ┌─────────┐  ┌─────────┐  ┌─────────┐  ┌─────────┐               │
│   │   DE    │  │   DS    │  │   ML    │  │   QA    │               │
│   │ Agent   │  │ Agent   │  │ Agent   │  │ Agent   │               │
│   ├─────────┤  ├─────────┤  ├─────────┤  ├─────────┤               │
│   │Ingestión│  │  EDA    │  │Modelado │  │Validar  │               │
│   │Limpieza │  │Features │  │ Tuning  │  │Revisar  │               │
│   │Bronze→  │  │Silver→  │  │ Gold→   │  │ Todo    │               │
│   │ Silver  │  │  Gold   │  │ Modelo  │  │         │               │
│   └─────────┘  └─────────┘  └─────────┘  └─────────┘               │
│       │            │            │            │                      │
│       └────────────┴────────────┴────────────┘                      │
│                         │                                           │
│                         ▼                                           │
│                    MANAGER                                          │
│               "Integro resultados"                                  │
│                         │                                           │
│                         ▼                                           │
│                   ENTREGABLES                                       │
│                                                                     │
├─────────────────────────────────────────────────────────────────────┤
│  Autonomía: MEDIA  │  Tokens: 2-4x  │  Contexto: N × 200K          │
└─────────────────────────────────────────────────────────────────────┘
```

---

## Los 4 Subagentes

Los agentes están definidos en `.claude/agents/`:

| Agente | Archivo | Rol | Entregables |
|--------|---------|-----|-------------|
| **Data Engineer** | `data-engineer.md` | Ingestión, limpieza, validación | Bronze, Silver, reporte DE |
| **Data Scientist** | `data-scientist.md` | EDA, hipótesis, features | Gold, notebook, reporte DS |
| **ML Engineer** | `ml-engineer.md` | Modelado, tuning | Modelo, métricas |
| **QA Reviewer** | `qa-reviewer.md` | Validación, reproducibilidad | Checklist, veredicto |

---

## Flujo de Coordinación

```
1. MANAGER recibe el objetivo
         │
         ▼
2. MANAGER analiza y planifica
         │
         ▼
3. MANAGER delega a DE Agent ────────► DE trabaja (Bronze → Silver)
         │                                     │
         │◄────────────────────────────────────┘ (reporte)
         │
4. MANAGER delega a DS Agent ────────► DS trabaja (Silver → Gold)
         │                                     │
         │◄────────────────────────────────────┘ (reporte)
         │
5. MANAGER delega a QA Agent ────────► QA valida todo
         │                                     │
         │◄────────────────────────────────────┘ (veredicto)
         │
6. MANAGER integra y genera conclusiones
         │
         ▼
7. ENTREGABLES FINALES
```

---

## Ventajas sobre Nivel 2

| Aspecto | Nivel 2 | Nivel 3 |
|---------|---------|---------|
| Especialización | Generalista | Expertos por área |
| Contexto | 200K total | 200K × N agentes |
| Calidad | Buena | Muy buena |
| Profundidad | Superficial | Profunda por área |
| Aislamiento | Todo junto | Fallas aisladas |

---

## Cuándo Usar

| Situación | Nivel 3 es ideal |
|-----------|------------------|
| Pipelines con fases claras | DE → DS → QA encaja perfecto |
| Necesitas especialización | Cada agente es experto |
| Contexto limitado | N × 200K tokens |
| Proyectos medianos | Complejidad moderada |
| Quieres calidad | Revisión por QA |

---

## Prerrequisitos

### 1. Configuración del Proyecto
```bash
# Debe existir:
.claude/
├── agents/
│   ├── data-engineer.md
│   ├── data-scientist.md
│   ├── ml-engineer.md
│   └── qa-reviewer.md
```

### 2. Verificar
```bash
ls .claude/agents/
# Debes ver los 4 archivos .md
```

### 3. Si no existe, ejecuta el setup
```bash
cd ../setup
./init-project.sh
cd ../nivel3-coordinador
```

---

## Cómo Ejecutar

### Paso 1: Iniciar Claude Code
```bash
cd nivel3-coordinador
claude
```

### Paso 2: Copiar el Prompt
1. Abre `prompt-manager.md`
2. Copia TODO el contenido del bloque
3. Pégalo en Claude Code

### Paso 3: Observar la Orquestación
Claude debería:
1. Identificarse como Manager
2. Planificar la delegación
3. Invocar al DE Agent → esperar resultado
4. Invocar al DS Agent → esperar resultado
5. Invocar al QA Agent → esperar resultado
6. Integrar todo en un reporte final

### Paso 4: Verificar
```bash
# Reportes de cada agente
cat outputs/reports/de_report.md
cat outputs/reports/ds_report.md
cat outputs/reports/qa_report.md

# Conclusiones integradas
cat outputs/reports/conclusiones_finales.md
```

---

## El Prompt del Manager Explicado

```
=== TU ROL ===
Eres el MANAGER que ORQUESTA (no ejecuta directamente)

=== TUS SUBAGENTES ===
Lista de agentes disponibles y qué hace cada uno

=== FLUJO DE TRABAJO ===
1. DELEGAR A DE → especifica qué debe hacer
2. REVISAR OUTPUT → verifica que existan archivos
3. DELEGAR A DS → especifica qué debe hacer
4. REVISAR OUTPUT → verifica visualizaciones
5. DELEGAR A QA → especifica qué validar
6. INTEGRAR → generar reporte final

=== INSTRUCCIONES ===
Cómo invocar subagentes (Task tool)
```

---

## Cómo Funcionan las Invocaciones

Cuando el Manager dice "Invoca al subagente X", Claude Code:

1. Lee la definición en `.claude/agents/X.md`
2. Crea un nuevo contexto (200K tokens)
3. Ejecuta la tarea en ese contexto
4. Retorna un resumen al Manager
5. El Manager continúa con el siguiente paso

```
┌─────────────┐      ┌─────────────┐      ┌─────────────┐
│   Manager   │ ───► │  Subagent   │ ───► │   Manager   │
│ (delega)    │      │ (ejecuta)   │      │ (recibe)    │
│             │      │             │      │             │
│ 180K tokens │      │ 200K tokens │      │ 185K tokens │
└─────────────┘      └─────────────┘      └─────────────┘
                          │
                          ▼
                   Solo el RESUMEN
                   vuelve al Manager
```

---

## Métricas Típicas

| Métrica | Valor esperado |
|---------|----------------|
| Tokens Manager | ~30-40K |
| Tokens DE Agent | ~40-50K |
| Tokens DS Agent | ~50-70K |
| Tokens QA Agent | ~20-30K |
| **Total** | **140-190K** (2-3x Nivel 2) |
| Tiempo | 15-30 min |

---

## Tips para Mejores Resultados

### 1. Sé específico en las delegaciones
```
# Menos bueno:
"Delega al data-engineer la ingestión"

# Mejor:
"Delega al data-engineer:
 1. Buscar dataset de indicadores de pobreza en datos.gob.mx
 2. Descargar y guardar en data/bronze/ con metadata
 3. Limpiar y transformar a data/silver/ como Parquet
 4. Generar reporte en outputs/reports/de_report.md"
```

### 2. Pide que revise antes de continuar
```
"Después de que el DE termine, verifica:
 - Que existan archivos en bronze/ y silver/
 - Lee el reporte para confirmar éxito
 - Si hay errores, pide correcciones antes de continuar"
```

### 3. Usa ultrathink para el Manager
El Manager toma decisiones importantes, dale más capacidad de razonamiento.

---

## Troubleshooting

### "El Manager no delega"
```
# Asegúrate de que el prompt diga explícitamente:
"Usa el Task tool para invocar al subagente data-engineer"
```

### "El subagente no encuentra los datos"
```
# Asegúrate de que el Manager le diga exactamente dónde están:
"Los datos están en data/bronze/archivo.csv"
```

### "El QA no recibe contexto"
```
# El Manager debe darle toda la info:
"Valida:
 - Bronze: data/bronze/
 - Silver: data/silver/
 - Reportes: outputs/reports/de_report.md y ds_report.md"
```

### "Consume demasiados tokens"
Es normal. Cada subagente tiene su propio contexto. Si es problema:
1. Reduce el scope del proyecto
2. Elimina el ML Engineer si no lo necesitas
3. Vuelve a Nivel 2

---

## Siguiente Paso

Si necesitas aún más autonomía y escala:

→ Ve a `../nivel4-jerarquico/` para ver una arquitectura de **3 niveles**: Architect → Leads → Workers.

Esto es para proyectos de producción donde necesitas máxima capacidad.
