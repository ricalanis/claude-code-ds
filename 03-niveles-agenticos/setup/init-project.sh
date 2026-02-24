#!/bin/bash
# Script para inicializar el proyecto agentic

echo "=== Inicializando proyecto para niveles agénticos ==="

# Crear estructura de carpetas
echo "Creando estructura de carpetas..."
mkdir -p data/{bronze,silver,gold}
mkdir -p outputs/{figures,reports,models}
mkdir -p notebooks
mkdir -p src

# Copiar configuración de Claude Code
echo "Copiando configuración de Claude Code..."
if [ -d "../../01-configuracion/proyecto/.claude" ]; then
    cp -r ../../01-configuracion/proyecto/.claude .
    cp ../../01-configuracion/proyecto/CLAUDE.md .
    cp ../../01-configuracion/proyecto/requirements.txt .
    cp ../../01-configuracion/proyecto/.gitignore .
    echo "  ✓ Configuración copiada"
else
    echo "  ⚠ No se encontró la configuración en 01-configuracion/proyecto/"
    echo "    Creando configuración básica..."
    mkdir -p .claude/agents
fi

# Hacer ejecutables los hooks
if [ -d ".claude/hooks" ]; then
    chmod +x .claude/hooks/*.sh 2>/dev/null
    echo "  ✓ Hooks configurados"
fi

# Crear archivo de log para hooks
mkdir -p .claude/hooks
touch .claude/hooks/activity.log

echo ""
echo "=== Estructura creada ==="
echo ""
tree -L 3 --dirsfirst 2>/dev/null || find . -type d -maxdepth 3

echo ""
echo "=== Siguiente paso ==="
echo "1. Abre Claude Code: claude"
echo "2. Ejecuta /init si quieres regenerar CLAUDE.md"
echo "3. Ve a nivel2-single-agent/, nivel3-coordinador/, o nivel4-jerarquico/"
echo "4. Copia y pega el prompt correspondiente"
echo ""
