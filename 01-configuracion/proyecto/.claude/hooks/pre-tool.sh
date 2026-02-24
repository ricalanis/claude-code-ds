#!/bin/bash
# Hook: pre-tool
# Se ejecuta ANTES de cada tool call de Claude Code
#
# Variables disponibles:
#   $CLAUDE_TOOL_NAME - Nombre de la herramienta
#   $CLAUDE_TOOL_ARGS - Argumentos en JSON
#
# Exit codes:
#   0 = Continuar
#   1 = Bloquear la operación

TOOL_NAME="$CLAUDE_TOOL_NAME"

# Log de actividad
echo "[$(date '+%Y-%m-%d %H:%M:%S')] Tool: $TOOL_NAME" >> .claude/hooks/activity.log

# Proteger archivos de Bronze (no se deben modificar después de creados)
if [[ "$TOOL_NAME" == "Write" || "$TOOL_NAME" == "Edit" ]]; then
    if echo "$CLAUDE_TOOL_ARGS" | grep -q "data/bronze"; then
        # Verificar si el archivo ya existe
        FILE_PATH=$(echo "$CLAUDE_TOOL_ARGS" | jq -r '.file_path // .path // ""')
        if [[ -f "$FILE_PATH" ]]; then
            echo "BLOQUEADO: No se pueden modificar archivos existentes en Bronze"
            echo "Bronze es inmutable. Crea un nuevo archivo o trabaja en Silver."
            exit 1
        fi
    fi
fi

# Advertencia al eliminar archivos
if [[ "$TOOL_NAME" == "Bash" ]]; then
    if echo "$CLAUDE_TOOL_ARGS" | grep -qE "rm |rm$|rmdir"; then
        echo "ADVERTENCIA: Operación de eliminación detectada"
        echo "Verifica que no estés eliminando datos importantes"
    fi
fi

# Todo OK, continuar
exit 0
