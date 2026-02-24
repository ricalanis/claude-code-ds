# Full Stack Data Science con Claude Code

**De cero a un flujo agentic completo en 1 hora**

Ricardo Alanis · AI HACKS · Feb 2026

---

## La Hipótesis

> El "unicorn" data scientist está de regreso — y los agentes lo hacen posible.

Con herramientas como Claude Code, una persona puede orquestar el loop completo de Data Science: no haciendo todo manualmente, sino **diseñando y supervisando agentes de IA** que manejan la amplitud mientras tú vas profundo donde importa.

- **Tú**: Piensas en las preguntas correctas, interpretas resultados, comunicas a stakeholders
- **Agentes**: Manejan ETL, boilerplate, pipeline plumbing

---

## Qué Aprenderás

| Módulo | Contenido | Tiempo |
|--------|-----------|--------|
| **01-configuracion** | Global vs Proyecto, MCPs, Skills, Hooks, Subagentes | 15 min |
| **02-nivel1-manual** | Ejecutar un proyecto paso a paso (Human Architect) | 20 min |
| **03-niveles-agenticos** | Automatizar con niveles 2, 3 y 4 de autonomía | 25 min |

---

## Quick Start

```bash
# 1. Instalar Claude Code
npm install -g @anthropic-ai/claude-code

# 2. Login
claude login

# 3. Configurar MCPs esenciales (una vez en tu vida)
claude mcp add context7 -- npx -y @upstash/context7-mcp@latest
claude mcp add sequential-thinking -- npx -y @modelcontextprotocol/server-sequential-thinking

# 4. Clonar este repo
git clone <url-del-repo>
cd claude-code-ds

# 5. Ir a la carpeta que quieras explorar
cd 02-nivel1-manual
claude
```

---

## Estructura del Repositorio

```
claude-code-ds/
│
├── 01-configuracion/            # Configuración Global vs Proyecto
│   ├── global/                  # Lo que va en ~/.claude/ (tu máquina)
│   │   ├── settings.json        # Preferencias globales
│   │   ├── mcp.json            # MCPs para todos los proyectos
│   │   └── CLAUDE.md           # Tu "personalidad" como dev
│   │
│   └── proyecto/               # Lo que va en .claude/ (se commitea)
│       ├── CLAUDE.md           # Contexto del proyecto
│       ├── .claude/
│       │   ├── agents/         # 4 subagentes especializados
│       │   ├── skills/         # Skill de EDA
│       │   └── hooks/          # Automatizaciones pre/post
│       └── data/               # Arquitectura Medallion
│
├── 02-nivel1-manual/           # Nivel 1: Human Architect
│   └── prompts/                # 4 prompts para ejecutar en orden
│       ├── 01-scraping.md      # Descargar datos
│       ├── 02-bronze-to-silver.md
│       ├── 03-eda.md
│       └── 04-visualizacion.md
│
├── 03-niveles-agenticos/       # Niveles 2, 3 y 4
│   ├── nivel2-single-agent/    # Un agente hace todo
│   ├── nivel3-coordinador/     # Manager + subagentes
│   └── nivel4-jerarquico/      # Architect → Leads → Workers
│
├── GUIA-RAPIDA.md              # Cheatsheet para la clase
└── README.md                   # Este archivo
```

---

## Los 4 Niveles de Agentic Prompting

```
┌─────────────────────────────────────────────────────────────────────┐
│  NIVEL 1: MANUAL          │  Tú defines fases, pegas cada prompt   │
│  (Human Architect)        │  Control total, ideal para aprender    │
├─────────────────────────────────────────────────────────────────────┤
│  NIVEL 2: SINGLE-AGENT    │  Un agente descompone y ejecuta todo   │
│  (Auto-Decomposición)     │  Mínimo tokens, bueno para prototipos  │
├─────────────────────────────────────────────────────────────────────┤
│  NIVEL 3: COORDINADOR     │  Manager orquesta subagentes           │
│  (2-Tier)                 │  Especialización por rol               │
├─────────────────────────────────────────────────────────────────────┤
│  NIVEL 4: JERÁRQUICO      │  Architect → Leads → Workers           │
│  (Full 3-Tier)            │  Máxima autonomía, producción          │
└─────────────────────────────────────────────────────────────────────┘
```

| Nivel | Autonomía | Tokens | Cuándo Usar |
|-------|-----------|--------|-------------|
| 1 | Muy Baja | 1.5x | Aprender, validar, tareas críticas |
| 2 | Baja | 1x | Tareas pequeñas (<30 min) |
| 3 | Media | 2-4x | Pipelines estándar |
| 4 | Alta | 4-8x | Producción, escala |

---

## Arquitectura Medallion

El proyecto usa la arquitectura de Data Lakehouse:

```
┌──────────────┐    ┌──────────────┐    ┌──────────────┐
│    BRONZE    │───▶│    SILVER    │───▶│     GOLD     │
│     (Raw)    │    │   (Clean)    │    │  (Business)  │
├──────────────┤    ├──────────────┤    ├──────────────┤
│ Datos crudos │    │ Validados    │    │ Métricas     │
│ Sin tocar    │    │ Tipados      │    │ KPIs         │
│ Source truth │    │ Deduplicados │    │ ML-ready     │
└──────────────┘    └──────────────┘    └──────────────┘
```

---

## El Proyecto de Ejemplo

Analizamos datos del **Portal de Datos Abiertos de México** (datos.gob.mx):

1. **Scraping/Descarga** → Obtener dataset público
2. **Bronze → Silver** → Limpiar y validar
3. **EDA** → Explorar, visualizar, formular hipótesis
4. **Gold** → Métricas agregadas
5. **Visualización** → Dashboard y reporte ejecutivo

Este mismo proyecto se ejecuta en los 4 niveles, variando la autonomía.

---

## Comandos Esenciales de Claude Code

| Comando | Descripción |
|---------|-------------|
| `claude` | Iniciar sesión interactiva |
| `/init` | Generar CLAUDE.md del proyecto |
| `/help` | Ver todos los comandos |
| `/compact` | Reducir contexto (sesiones largas) |
| `/mcp` | Ver MCPs conectados |
| `/context` | Ver uso de tokens |
| `!comando` | Ejecutar bash directo |
| `Shift+Tab x2` | Entrar a Plan Mode |

---

## Modos de Pensamiento

Agrega estas palabras a tu prompt para más razonamiento:

| Keyword | Tokens | Uso |
|---------|--------|-----|
| `think` | 4K | Tareas normales |
| `think hard` | 10K | Problemas medianos |
| `think harder` | 20K | Problemas complejos |
| `ultrathink` | 32K | Máximo razonamiento |

---

## Flujo Recomendado para la Clase

### Opción Corta (20 min)
1. Mostrar `01-configuracion/` → Diferencia Global vs Proyecto
2. Ejecutar UN prompt de `02-nivel1-manual/`
3. Mostrar el prompt de `nivel2-single-agent`

### Opción Completa (45 min)
1. Setup y configuración (10 min)
2. Nivel 1 completo con 2 prompts (15 min)
3. Nivel 2 automático (10 min)
4. Demo de Nivel 3 con subagentes (10 min)

---

## Prerequisitos

- **Node.js 18+**
- **Cuenta Claude Pro o Max** (para Claude Code)
- **Python 3.11+** (para ejecutar los scripts generados)
- **Git** (para clonar el repo)

---

## Recursos Adicionales

- [Documentación Claude Code](https://docs.anthropic.com/claude-code)
- [Model Context Protocol](https://modelcontextprotocol.io)
- [Portal Datos Abiertos México](https://datos.gob.mx)
- [Context7 MCP](https://github.com/upstash/context7-mcp)

---

## Takeaway

> **El humano piensa. El agente ejecuta. El rigor se mantiene.**

Claude Code no reemplaza al Data Scientist — lo **amplifica**. Tú sigues necesitando pensamiento riguroso sobre features, causalidad y calidad de datos. Pero los agentes manejan el ETL, el boilerplate, y el pipeline plumbing.

---

**Instructor:** Ricardo Alanis
**Contacto:** @elricalanis / @ricalanis
