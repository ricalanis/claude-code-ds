# Configuración de Proyecto: `.claude/` y `CLAUDE.md`

Esta carpeta simula un proyecto completo configurado para Claude Code.

**Esta configuración SÍ se comparte via git con tu equipo.**

---

## Ubicación Real

En cualquier proyecto, la configuración va en la raíz:

```
mi-proyecto/
├── CLAUDE.md           ← Contexto principal
├── .claude/            ← Configuraciones
│   ├── settings.json
│   ├── mcp.json
│   ├── agents/
│   ├── skills/
│   └── hooks/
└── ... (resto del proyecto)
```

---

## Archivos Incluidos

### `CLAUDE.md` (Raíz)
El archivo MÁS importante. Define:
- Qué hace el proyecto
- Estructura de carpetas
- Convenciones del equipo
- Comandos útiles
- Notas importantes

**Se lee automáticamente** al iniciar Claude Code en el proyecto.

### `.claude/settings.json`
Configuración específica del proyecto:
- Directorios permitidos
- Patrones bloqueados (credenciales)
- Modelo default para agentes

### `.claude/mcp.json`
MCPs específicos del proyecto:
- Filesystem restringido
- Bases de datos del proyecto

### `.claude/agents/`
**4 subagentes especializados** para Data Science:

| Archivo | Rol | Usa en |
|---------|-----|--------|
| `data-engineer.md` | Ingestión y limpieza | Nivel 3, 4 |
| `data-scientist.md` | EDA y features | Nivel 3, 4 |
| `ml-engineer.md` | Modelado | Nivel 3, 4 |
| `qa-reviewer.md` | Validación | Nivel 3, 4 |

### `.claude/skills/`
Skills reutilizables:
- `eda-analysis/SKILL.md` - EDA automático

### `.claude/hooks/`
Automatizaciones:
- `pre-tool.sh` - Antes de cada herramienta
- `post-tool.sh` - Después de cada herramienta

---

## Estructura Detallada

```
proyecto/
│
├── CLAUDE.md                    # Contexto del proyecto
│
├── .claude/
│   │
│   ├── settings.json            # Config del proyecto
│   │
│   ├── mcp.json                 # MCPs específicos
│   │
│   ├── agents/                  # Subagentes
│   │   ├── data-engineer.md     # DE: Bronze → Silver
│   │   ├── data-scientist.md    # DS: EDA, features
│   │   ├── ml-engineer.md       # ML: Modelado
│   │   └── qa-reviewer.md       # QA: Validación
│   │
│   ├── skills/                  # Skills
│   │   └── eda-analysis/
│   │       └── SKILL.md         # /eda command
│   │
│   └── hooks/                   # Automatizaciones
│       ├── pre-tool.sh          # Antes de tools
│       ├── post-tool.sh         # Después de tools
│       └── README.md
│
├── data/                        # Arquitectura Medallion
│   ├── bronze/                  # Datos crudos
│   ├── silver/                  # Datos limpios
│   └── gold/                    # Datos para consumo
│
├── outputs/                     # Resultados
│
├── requirements.txt             # Dependencias Python
│
└── .gitignore                   # Qué ignorar en git
```

---

## Los Subagentes Explicados

### `data-engineer.md`

```markdown
---
name: data-engineer
description: Ingestión de datos, transformación, validación
tools: Bash, Read, Write, Grep
model: sonnet
---

Instrucciones específicas para el rol de DE...
- Cómo ingerir datos
- Cómo transformar Bronze → Silver
- Qué validaciones hacer
- Qué reportes generar
```

### `data-scientist.md`

```markdown
---
name: data-scientist
description: EDA, hipótesis, feature engineering
tools: Bash, Read, Write
model: opus
---

Instrucciones específicas para el rol de DS...
- Cómo hacer EDA
- Cómo formular hipótesis
- Cómo crear features
- Qué visualizaciones generar
```

### `ml-engineer.md`

```markdown
---
name: ml-engineer
description: Modelado, tuning, evaluación
tools: Bash, Read, Write
model: sonnet
---

Instrucciones específicas para el rol de ML...
- Cómo dividir train/test
- Qué modelos probar
- Cómo evaluar
- Cómo reportar métricas
```

### `qa-reviewer.md`

```markdown
---
name: qa-reviewer
description: Validación, reproducibilidad
tools: Bash, Read, Grep
model: opus
---

Instrucciones específicas para QA...
- Checklist de validación
- Cómo verificar reproducibilidad
- Cómo emitir veredicto
```

---

## El Skill de EDA

En `.claude/skills/eda-analysis/SKILL.md`:

```markdown
---
name: eda-analysis
description: Ejecuta EDA completo
trigger: /eda
---

Cuando se invoque /eda <archivo>:
1. Cargar datos
2. Análisis univariado
3. Análisis bivariado
4. Correlaciones
5. Outliers
6. Generar visualizaciones
7. Generar reporte
```

Se invoca con: `/eda data/silver/mi_dataset.parquet`

---

## Los Hooks

### `pre-tool.sh`
Se ejecuta **ANTES** de cada tool:

```bash
# Proteger Bronze (inmutable)
if [[ archivo en bronze/ y ya existe ]]; then
    BLOQUEAR
fi

# Advertir sobre eliminaciones
if [[ comando es rm ]]; then
    ADVERTIR
fi
```

### `post-tool.sh`
Se ejecuta **DESPUÉS** de cada tool:

```bash
# Recordar validar Silver
if [[ escribió en silver/ ]]; then
    RECORDAR: "Valida tipos y nulos"
fi

# Recordar documentar Gold
if [[ escribió en gold/ ]]; then
    RECORDAR: "Documenta qué métricas contiene"
fi
```

---

## Cómo Crear Esta Estructura

### Opción 1: Manual

```bash
cd mi-proyecto

# Inicializar CLAUDE.md
claude
/init

# Crear estructura
mkdir -p .claude/agents .claude/skills .claude/hooks
mkdir -p data/{bronze,silver,gold}
mkdir -p outputs/{figures,reports}

# Copiar archivos de este ejemplo
cp -r ruta/a/01-configuracion/proyecto/.claude/* .claude/
```

### Opción 2: Usar este repo

```bash
cp -r 01-configuracion/proyecto/.claude tu-proyecto/
cp 01-configuracion/proyecto/CLAUDE.md tu-proyecto/
```

---

## Ejercicio

1. Explora cada archivo en `.claude/agents/`
2. Lee el skill en `.claude/skills/eda-analysis/`
3. Revisa los hooks en `.claude/hooks/`
4. Abre `CLAUDE.md` y ve el contexto del proyecto
5. **Copia esta estructura** a un proyecto tuyo y modifícala

---

## Verificación

```bash
# Ver estructura completa
find .claude -type f

# Ver agentes
ls .claude/agents/

# Ver hooks
ls .claude/hooks/
```

---

## Siguiente Paso

Ve a `../../02-nivel1-manual/` para ejecutar tu primer proyecto paso a paso.
