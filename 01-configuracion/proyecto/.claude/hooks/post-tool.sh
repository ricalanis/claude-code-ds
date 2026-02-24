#!/bin/bash
# Hook: post-tool
# Se ejecuta DESPUÉS de cada tool call de Claude Code
#
# Variables disponibles:
#   $CLAUDE_TOOL_NAME - Nombre de la herramienta
#   $CLAUDE_TOOL_RESULT - Resultado de la operación
#   $CLAUDE_TOOL_SUCCESS - "true" o "false"

TOOL_NAME="$CLAUDE_TOOL_NAME"
SUCCESS="$CLAUDE_TOOL_SUCCESS"

# Log de completación
echo "[$(date '+%Y-%m-%d %H:%M:%S')] Completed: $TOOL_NAME (success=$SUCCESS)" >> .claude/hooks/activity.log

# Después de escribir en Silver, sugerir validación
if [[ "$TOOL_NAME" == "Write" && "$SUCCESS" == "true" ]]; then
    if echo "$CLAUDE_TOOL_ARGS" | grep -q "data/silver"; then
        echo ""
        echo "RECORDATORIO: Acabas de escribir en Silver"
        echo "Considera ejecutar validaciones:"
        echo "  - Verificar tipos de datos"
        echo "  - Contar registros"
        echo "  - Revisar nulos"
    fi
fi

# Después de escribir en Gold, sugerir documentación
if [[ "$TOOL_NAME" == "Write" && "$SUCCESS" == "true" ]]; then
    if echo "$CLAUDE_TOOL_ARGS" | grep -q "data/gold"; then
        echo ""
        echo "RECORDATORIO: Acabas de escribir en Gold"
        echo "Asegúrate de documentar:"
        echo "  - Qué métricas/features contiene"
        echo "  - Cómo se calcularon"
        echo "  - Para qué se usarán"
    fi
fi

exit 0
