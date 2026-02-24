# Guía Rápida - Claude Code para Data Science

**Cheatsheet para el curso de 1 hora**

---

## 1. Instalación (2 min)

```bash
# Opción 1: npm
npm install -g @anthropic-ai/claude-code

# Opción 2: curl
curl -fsSL https://claude.ai/install.sh | bash

# Login
claude login

# Verificar
claude --version
```

---

## 2. MCPs Esenciales (3 min)

```bash
# Context7 - Docs de librerías en tiempo real
claude mcp add context7 -- npx -y @upstash/context7-mcp@latest

# Sequential Thinking - Razonamiento paso a paso
claude mcp add sequential-thinking -- npx -y @modelcontextprotocol/server-sequential-thinking

# Ver MCPs activos
/mcp
```

---

## 3. Comandos Clave

| Comando | Qué hace |
|---------|----------|
| `claude` | Iniciar sesión |
| `/init` | Generar CLAUDE.md |
| `/help` | Ver comandos |
| `/compact` | Reducir contexto |
| `/context` | Ver uso de tokens |
| `/mcp` | Ver MCPs |
| `/usage` | Ver consumo ($) |
| `!cmd` | Ejecutar bash |
| `Esc` | Cancelar |
| `Shift+Tab×2` | Plan Mode |

---

## 4. Modos de Pensamiento

| Keyword | Tokens | Cuándo usar |
|---------|--------|-------------|
| `think` | 4K | Normal |
| `think hard` | 10K | Medio |
| `think harder` | 20K | Complejo |
| `ultrathink` | 32K | Máximo |

---

## 5. Global vs Proyecto

```
~/.claude/              ← Tu máquina (NO git)
├── settings.json
├── mcp.json            ← MCPs universales
└── CLAUDE.md

proyecto/.claude/       ← El repo (SÍ git)
├── settings.json
├── mcp.json            ← MCPs específicos
├── agents/             ← Subagentes
├── skills/             ← Skills
└── hooks/              ← Automatizaciones
```

---

## 6. Los 4 Niveles de Autonomía

```
┌─────────┬────────────────┬─────────┬───────────┐
│ Nivel   │ Nombre         │ Tokens  │ Uso       │
├─────────┼────────────────┼─────────┼───────────┤
│ 1       │ Manual         │ 1.5x    │ Aprender  │
│ 2       │ Single-Agent   │ 1x      │ Prototipos│
│ 3       │ Coordinador    │ 2-4x    │ Pipelines │
│ 4       │ Jerárquico     │ 4-8x    │ Producción│
└─────────┴────────────────┴─────────┴───────────┘
```

---

## 7. Arquitectura Medallion

```
BRONZE          SILVER          GOLD
(Raw)     →     (Clean)    →    (Business)
─────────────────────────────────────────
Crudo           Validado        Métricas
Sin tocar       Tipado          KPIs
Source truth    Deduplicado     ML-ready
```

---

## 8. Estructura de Proyecto

```
mi-proyecto/
├── CLAUDE.md                 ← Contexto
├── .claude/
│   ├── agents/               ← Subagentes
│   ├── skills/               ← Skills
│   └── hooks/                ← Hooks
├── data/
│   ├── bronze/               ← Raw
│   ├── silver/               ← Clean
│   └── gold/                 ← Business
├── notebooks/
├── outputs/
│   ├── figures/
│   └── reports/
└── requirements.txt
```

---

## 9. Los 4 Subagentes

| Agente | Rol | Capa |
|--------|-----|------|
| `data-engineer` | Ingestión, limpieza | Bronze→Silver |
| `data-scientist` | EDA, features | Silver→Gold |
| `ml-engineer` | Modelado | Gold |
| `qa-reviewer` | Validación | Todo |

---

## 10. Flujo del Proyecto de Ejemplo

```
datos.gob.mx → Bronze → Silver → Gold → EDA → Viz
     │           │         │        │      │
   Scraping   Limpiar   Features  Análisis Dashboard
```

---

## 11. Prompts Quick Reference

### Nivel 1 (4 prompts manuales)
```
02-nivel1-manual/prompts/
├── 01-scraping.md
├── 02-bronze-to-silver.md
├── 03-eda.md
└── 04-visualizacion.md
```

### Nivel 2 (1 prompt)
```
03-niveles-agenticos/nivel2-single-agent/prompt.md
```

### Nivel 3 (1 prompt con subagentes)
```
03-niveles-agenticos/nivel3-coordinador/prompt-manager.md
```

### Nivel 4 (1 prompt jerárquico)
```
03-niveles-agenticos/nivel4-jerarquico/prompt-architect.md
```

---

## 12. Troubleshooting Rápido

| Problema | Solución |
|----------|----------|
| Sin contexto | `/compact` |
| MCP no conecta | `/mcp` y reiniciar |
| Agente no delega | Agregar "usa Task tool" |
| Parquet no genera | `pip install pyarrow` |
| Viz no aparece | `pip install matplotlib seaborn` |

---

## 13. Verificar Resultados

```bash
# Ver estructura
ls -la data/bronze data/silver data/gold

# Ver reportes
cat outputs/reports/conclusiones_finales.md

# Ver figuras
ls outputs/figures/

# Ver tokens usados
/usage
```

---

## 14. Tips de Prompting

```markdown
# Mejor
"Analiza indicadores de pobreza por estado,
 correlaciona con acceso a salud,
 genera 5 visualizaciones en outputs/figures/"

# Peor
"Analiza datos"
```

---

## 15. Recursos

- **Docs**: docs.anthropic.com/claude-code
- **MCP**: modelcontextprotocol.io
- **Datos**: datos.gob.mx
- **Repo**: github.com/...

---

## Takeaway

> **El humano piensa. El agente ejecuta. El rigor se mantiene.**

```
Nivel 1: Tú controlas todo
Nivel 2: Claude descompone
Nivel 3: Especialistas colaboran
Nivel 4: Arquitectura completa
```

---

**@elricalanis · AI HACKS · Feb 2026**
