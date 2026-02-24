# Setup para Niveles Agénticos

Antes de usar los Niveles 2, 3 o 4, necesitas configurar el entorno.

---

## Quick Start

```bash
# Ejecuta el script
./init-project.sh

# Verifica
ls -la .claude/agents/
```

---

## Qué Hace el Script

### 1. Crea Estructura de Carpetas
```
data/
├── bronze/     # Datos crudos
├── silver/     # Datos limpios
└── gold/       # Datos para consumo

outputs/
├── figures/    # Visualizaciones
├── reports/    # Reportes markdown
└── models/     # Modelos serializados

notebooks/      # Jupyter notebooks
src/            # Scripts Python
```

### 2. Copia Configuración de Claude Code
Desde `01-configuracion/proyecto/`:
- `.claude/` con agents, skills, hooks
- `CLAUDE.md`
- `requirements.txt`
- `.gitignore`

### 3. Configura Permisos
```bash
chmod +x .claude/hooks/*.sh
```

---

## Inicialización Manual

Si prefieres hacerlo sin el script:

```bash
# 1. Crear carpetas
mkdir -p data/{bronze,silver,gold}
mkdir -p outputs/{figures,reports,models}
mkdir -p notebooks src

# 2. Copiar configuración
cp -r ../01-configuracion/proyecto/.claude .
cp ../01-configuracion/proyecto/CLAUDE.md .
cp ../01-configuracion/proyecto/requirements.txt .
cp ../01-configuracion/proyecto/.gitignore .

# 3. Permisos de hooks
chmod +x .claude/hooks/*.sh
```

---

## Verificación

Después de correr el setup:

```bash
# Verificar agents
ls .claude/agents/
# Esperado: data-engineer.md, data-scientist.md, ml-engineer.md, qa-reviewer.md

# Verificar skills
ls .claude/skills/
# Esperado: eda-analysis/

# Verificar hooks
ls .claude/hooks/
# Esperado: pre-tool.sh, post-tool.sh, README.md

# Verificar CLAUDE.md
cat CLAUDE.md
```

---

## Estructura Final Esperada

```
03-niveles-agenticos/
│
├── .claude/
│   ├── agents/
│   │   ├── data-engineer.md
│   │   ├── data-scientist.md
│   │   ├── ml-engineer.md
│   │   └── qa-reviewer.md
│   ├── skills/
│   │   └── eda-analysis/
│   │       └── SKILL.md
│   ├── hooks/
│   │   ├── pre-tool.sh
│   │   ├── post-tool.sh
│   │   └── README.md
│   ├── settings.json
│   └── mcp.json
│
├── data/
│   ├── bronze/
│   ├── silver/
│   └── gold/
│
├── outputs/
│   ├── figures/
│   ├── reports/
│   └── models/
│
├── notebooks/
├── src/
│
├── CLAUDE.md
├── requirements.txt
└── .gitignore
```

---

## Troubleshooting

### "No encuentra la carpeta 01-configuracion"
```bash
# Asegúrate de estar en 03-niveles-agenticos/setup/
pwd
# Debería mostrar: .../03-niveles-agenticos/setup

# Si no, navega ahí
cd ruta/correcta/03-niveles-agenticos/setup
```

### "Permission denied"
```bash
# Dale permisos al script
chmod +x init-project.sh
./init-project.sh
```

### "Los hooks no funcionan"
```bash
# Asegúrate de que tengan permisos de ejecución
chmod +x .claude/hooks/*.sh
```

---

## Siguiente Paso

Una vez configurado:

1. **Nivel 2**: `cd ../nivel2-single-agent && claude`
2. **Nivel 3**: `cd ../nivel3-coordinador && claude`
3. **Nivel 4**: `cd ../nivel4-jerarquico && claude`

Luego copia el prompt correspondiente y pégalo en Claude Code.
