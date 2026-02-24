# Hooks de Claude Code

Los hooks son scripts que se ejecutan automáticamente en respuesta a eventos de Claude Code.

## Tipos de Hooks

### `pre-tool.sh`
Se ejecuta **ANTES** de cada tool call.
- Puede bloquear operaciones (exit 1)
- Útil para validaciones y protecciones

### `post-tool.sh`
Se ejecuta **DESPUÉS** de cada tool call.
- Puede agregar recordatorios
- Útil para logging y notificaciones

## Variables Disponibles

| Variable | Descripción |
|----------|-------------|
| `$CLAUDE_TOOL_NAME` | Nombre de la herramienta (Write, Read, Bash, etc.) |
| `$CLAUDE_TOOL_ARGS` | Argumentos en formato JSON |
| `$CLAUDE_TOOL_RESULT` | Resultado (solo en post-tool) |
| `$CLAUDE_TOOL_SUCCESS` | "true" o "false" (solo en post-tool) |

## Ejemplos de Uso

### Proteger archivos críticos
```bash
# En pre-tool.sh
if echo "$CLAUDE_TOOL_ARGS" | grep -q "config.json"; then
    echo "BLOQUEADO: No se puede modificar config.json"
    exit 1
fi
```

### Logging de actividad
```bash
# En post-tool.sh
echo "[$(date)] $CLAUDE_TOOL_NAME completed" >> activity.log
```

### Notificación al escribir
```bash
# En post-tool.sh
if [[ "$CLAUDE_TOOL_NAME" == "Write" ]]; then
    echo "Archivo creado/modificado"
fi
```

## Activar Hooks

Los hooks deben tener permisos de ejecución:
```bash
chmod +x .claude/hooks/*.sh
```

## Archivo de Log

Los hooks en este proyecto generan un log en:
```
.claude/hooks/activity.log
```
