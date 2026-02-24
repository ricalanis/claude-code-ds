# 01 - Configuración: Global vs Proyecto

## Concepto Fundamental

Claude Code tiene **dos niveles de configuración** que debes entender:

```
┌─────────────────────────────────────────────────────────────────────┐
│                        TU MÁQUINA                                   │
│  ┌───────────────────────────────────────────────────────────────┐  │
│  │  ~/.claude/                         GLOBAL                    │  │
│  │  ├── settings.json    ← Preferencias personales               │  │
│  │  ├── mcp.json         ← MCPs que usas SIEMPRE                 │  │
│  │  └── CLAUDE.md        ← Tu "personalidad" como dev            │  │
│  │                                                               │  │
│  │  NO se commitea · Personal · Una vez en tu vida               │  │
│  └───────────────────────────────────────────────────────────────┘  │
│                                                                     │
│  ┌───────────────────────────────────────────────────────────────┐  │
│  │  mi-proyecto/.claude/               PROYECTO                  │  │
│  │  ├── settings.json    ← Config específica del proyecto        │  │
│  │  ├── mcp.json         ← MCPs solo para este proyecto          │  │
│  │  ├── agents/          ← Subagentes personalizados             │  │
│  │  ├── skills/          ← Skills reutilizables                  │  │
│  │  └── hooks/           ← Automatizaciones                      │  │
│  │                                                               │  │
│  │  SÍ se commitea · Compartido · Una vez por proyecto           │  │
│  └───────────────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────────────┘
```

---

## Diferencia Clave

| Aspecto | Global (`~/.claude/`) | Proyecto (`.claude/`) |
|---------|----------------------|----------------------|
| **Ubicación** | Tu home directory | Raíz del repositorio |
| **Alcance** | Todas tus sesiones | Solo este proyecto |
| **Git** | NO se commitea | SÍ se commitea |
| **Colaboración** | Solo tú | Todo el equipo |
| **Frecuencia** | Configuras una vez | Cada proyecto nuevo |
| **Ejemplos** | MCPs universales, preferencias | Agents, skills, hooks |

---

## Estructura de Esta Carpeta

```
01-configuracion/
│
├── global/                    # Simula ~/.claude/
│   ├── settings.json          # Configuración global
│   ├── mcp.json              # MCPs para todos los proyectos
│   ├── CLAUDE.md             # Instrucciones personales
│   └── README.md             # Explicación
│
├── proyecto/                  # Simula un proyecto real
│   ├── CLAUDE.md             # Contexto del proyecto
│   ├── requirements.txt
│   ├── .gitignore
│   ├── .claude/
│   │   ├── settings.json     # Config del proyecto
│   │   ├── mcp.json          # MCPs específicos
│   │   ├── agents/           # 4 subagentes
│   │   │   ├── data-engineer.md
│   │   │   ├── data-scientist.md
│   │   │   ├── ml-engineer.md
│   │   │   └── qa-reviewer.md
│   │   ├── skills/           # Skills
│   │   │   └── eda-analysis/
│   │   └── hooks/            # Hooks pre/post
│   │       ├── pre-tool.sh
│   │       └── post-tool.sh
│   └── data/
│       ├── bronze/
│       ├── silver/
│       └── gold/
│
└── README.md                  # Este archivo
```

---

## Qué Contiene Cada Archivo

### Global (Tu Máquina)

| Archivo | Propósito | Cuándo Modificar |
|---------|-----------|------------------|
| `settings.json` | Tema, permisos, modelo default | Una vez, según preferencias |
| `mcp.json` | Context7, Sequential Thinking, etc. | Cuando descubras un MCP útil |
| `CLAUDE.md` | Tu rol, estilo de código, idioma | Cuando cambien tus preferencias |

### Proyecto (El Repo)

| Archivo | Propósito | Cuándo Modificar |
|---------|-----------|------------------|
| `CLAUDE.md` (raíz) | Qué hace el proyecto, estructura, convenciones | Al inicio y cuando cambie |
| `.claude/settings.json` | Permisos específicos, paths | Al crear el proyecto |
| `.claude/agents/*.md` | Definir subagentes especializados | Cuando necesites nuevos roles |
| `.claude/skills/*.md` | Flujos reutilizables | Cuando identifiques patrones |
| `.claude/hooks/*.sh` | Automatizaciones | Para validaciones/logging |

---

## Cómo Configurar (Paso a Paso)

### Paso 1: Configuración Global (Una vez)

```bash
# Agregar MCPs esenciales
claude mcp add context7 -- npx -y @upstash/context7-mcp@latest
claude mcp add sequential-thinking -- npx -y @modelcontextprotocol/server-sequential-thinking

# Ver que se agregaron
claude mcp list
```

Esto crea/modifica `~/.claude/mcp.json`

### Paso 2: Configuración de Proyecto (Cada proyecto)

```bash
# En tu proyecto
cd mi-proyecto
claude

# Generar CLAUDE.md
/init

# Crear estructura
mkdir -p .claude/agents .claude/skills .claude/hooks
mkdir -p data/{bronze,silver,gold} outputs
```

---

## MCPs Recomendados para Data Science

### Globales (Todos los proyectos)

```bash
# Context7 - Docs de cualquier librería en tiempo real
claude mcp add context7 -- npx -y @upstash/context7-mcp@latest

# Sequential Thinking - Razonamiento paso a paso
claude mcp add sequential-thinking -- npx -y @modelcontextprotocol/server-sequential-thinking

# Memory - Memoria entre sesiones
claude mcp add memory -- npx -y @modelcontextprotocol/server-memory
```

### Por Proyecto (Opcional)

```bash
# Filesystem restringido a carpetas del proyecto
claude mcp add filesystem --scope project -- npx -y @modelcontextprotocol/server-filesystem ./data

# SQLite para análisis
claude mcp add sqlite --scope project -- npx -y @modelcontextprotocol/server-sqlite --db-path ./data/analytics.db
```

---

## Los 4 Subagentes Incluidos

En `.claude/agents/` encontrarás:

| Agente | Rol | Cuándo se usa |
|--------|-----|---------------|
| `data-engineer.md` | Ingestión, limpieza, validación | Bronze → Silver |
| `data-scientist.md` | EDA, hipótesis, features | Silver → Gold |
| `ml-engineer.md` | Modelado, tuning, evaluación | Gold → Modelo |
| `qa-reviewer.md` | Validación, reproducibilidad | Todo el pipeline |

Estos agentes se usan en **Nivel 3 y 4** de automatización.

---

## El Skill de EDA

En `.claude/skills/eda-analysis/` hay un skill que:

1. Carga un dataset
2. Ejecuta análisis univariado y bivariado
3. Genera matriz de correlación
4. Detecta outliers
5. Crea visualizaciones
6. Genera reporte markdown

Se invoca con: `/eda data/silver/mi_dataset.parquet`

---

## Los Hooks

En `.claude/hooks/` hay dos scripts:

### `pre-tool.sh`
Se ejecuta **ANTES** de cada herramienta:
- Protege archivos de Bronze (inmutables)
- Advierte sobre operaciones de eliminación
- Logea actividad

### `post-tool.sh`
Se ejecuta **DESPUÉS** de cada herramienta:
- Recuerda validar después de escribir en Silver
- Recuerda documentar después de escribir en Gold
- Logea completación

---

## Ejercicio Práctico

1. **Explora** la carpeta `global/` - son tus configuraciones personales
2. **Explora** la carpeta `proyecto/` - es un proyecto completo configurado
3. **Compara** los `mcp.json` de cada uno
4. **Lee** los archivos en `.claude/agents/` para entender cada rol
5. **Revisa** el skill en `.claude/skills/eda-analysis/`

---

## Preguntas Frecuentes

**¿Puedo tener MCPs en ambos niveles?**
Sí. Los globales siempre están disponibles. Los de proyecto solo cuando trabajas en ese proyecto.

**¿Qué pasa si hay conflicto?**
La configuración de proyecto tiene precedencia sobre la global.

**¿Los agents son obligatorios?**
No. Solo los necesitas para Nivel 3+ de automatización.

**¿Puedo crear mis propios skills?**
Sí. Crea una carpeta en `.claude/skills/` con un `SKILL.md` dentro.

---

## Siguiente Paso

Ve a `02-nivel1-manual/` para ejecutar tu primer proyecto paso a paso.
