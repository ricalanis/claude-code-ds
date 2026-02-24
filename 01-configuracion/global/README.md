# Configuración Global: `~/.claude/`

Esta carpeta simula lo que tendrías en tu directorio home.

**Esta configuración es PERSONAL y NO se comparte via git.**

---

## Ubicación Real

En tu sistema, estos archivos van en:

```
macOS/Linux:  ~/.claude/
Windows:      %USERPROFILE%\.claude\
```

---

## Archivos en Esta Carpeta

### `settings.json`
Configuración general de Claude Code para TODAS tus sesiones:

```json
{
  "preferences": {
    "theme": "dark",
    "autoCompact": true,        // Compactar automáticamente
    "defaultModel": "sonnet",   // Modelo por defecto
    "planModeModel": "opus"     // Modelo para Plan Mode
  },
  "permissions": {
    "allowBash": true,
    "requireConfirmation": {...}
  },
  "context": {
    "maxTokens": 200000,
    "autoSummarize": true
  }
}
```

### `mcp.json`
MCPs que usas en TODOS tus proyectos:

```json
{
  "mcpServers": {
    "context7": {
      "command": "npx",
      "args": ["-y", "@upstash/context7-mcp@latest"],
      "description": "Docs de librerías en tiempo real"
    },
    "sequential-thinking": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-sequential-thinking"],
      "description": "Razonamiento paso a paso"
    }
  }
}
```

### `CLAUDE.md`
Instrucciones personales que aplican a todas tus sesiones:

- Tu rol (Data Scientist, ML Engineer, etc.)
- Estilo de código preferido
- Idioma de comunicación
- Preferencias de herramientas

---

## Cómo Configurar

### Agregar MCPs (Método CLI)

```bash
# Context7 - Documentación de librerías
claude mcp add context7 -- npx -y @upstash/context7-mcp@latest

# Sequential Thinking - Razonamiento estructurado
claude mcp add sequential-thinking -- npx -y @modelcontextprotocol/server-sequential-thinking

# Memory - Memoria entre sesiones
claude mcp add memory -- npx -y @modelcontextprotocol/server-memory

# Verificar
/mcp
```

### Ver Configuración

```bash
claude config list
```

---

## MCPs Recomendados para Data Science

| MCP | Propósito | Comando |
|-----|-----------|---------|
| **context7** | Docs de pandas, sklearn, etc. | `claude mcp add context7 -- npx -y @upstash/context7-mcp@latest` |
| **sequential-thinking** | Razonamiento paso a paso | `claude mcp add sequential-thinking -- npx -y @modelcontextprotocol/server-sequential-thinking` |
| **memory** | Memoria persistente | `claude mcp add memory -- npx -y @modelcontextprotocol/server-memory` |
| **filesystem** | Acceso a archivos | `claude mcp add filesystem -- npx -y @modelcontextprotocol/server-filesystem /ruta` |

---

## Diferencia con Proyecto

| Aspecto | Global (`~/.claude/`) | Proyecto (`.claude/`) |
|---------|----------------------|----------------------|
| **Alcance** | Todas las sesiones | Solo este proyecto |
| **Git** | NO se commitea | SÍ se commitea |
| **Quién lo usa** | Solo tú | Todo el equipo |
| **Cuándo configurar** | Una vez en tu vida | Una vez por proyecto |
| **Ejemplos** | MCPs universales | Agents, skills, hooks |

---

## Ejercicio

1. Abre `settings.json` y revisa las opciones
2. Abre `mcp.json` y ve qué MCPs están configurados
3. Abre `CLAUDE.md` y ve las instrucciones personales
4. **En tu máquina real**, ejecuta:
   ```bash
   claude mcp add context7 -- npx -y @upstash/context7-mcp@latest
   ```
5. Verifica con `/mcp` que se agregó

---

## Siguiente Paso

Ve a `../proyecto/` para ver la configuración a nivel de proyecto.
