# 03 - Niveles Agénticos (2, 3 y 4)

## Concepto

En los niveles agénticos, **Claude toma más decisiones**:
- Tú das el objetivo general
- Claude decide cómo descomponerlo
- Claude orquesta la ejecución

```
┌─────────────────────────────────────────────────────────────────────┐
│              EVOLUCIÓN DE LA AUTONOMÍA                              │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│  NIVEL 1          NIVEL 2          NIVEL 3          NIVEL 4        │
│  (Manual)         (Single)         (Coord)          (Jerárq)       │
│                                                                     │
│    TÚ              TÚ               TÚ               TÚ            │
│     │               │                │                │             │
│     ▼               ▼                ▼                ▼             │
│  ┌─────┐        ┌─────┐         ┌─────┐         ┌─────────┐        │
│  │Fase1│        │     │         │Mngr │         │Architect│        │
│  └──┬──┘        │Agent│         └──┬──┘         └────┬────┘        │
│     │           │     │      ┌─────┼─────┐      ┌────┼────┐        │
│  ┌──▼──┐        │     │      │     │     │      │    │    │        │
│  │Fase2│        │     │    ┌─▼─┐ ┌─▼─┐ ┌─▼─┐  ┌─▼─┐ ┌▼─┐ ┌▼─┐      │
│  └──┬──┘        │     │    │DE │ │DS │ │QA │  │Lead│Lead│Lead│     │
│     │           └─────┘    └───┘ └───┘ └───┘  └─┬─┘└─┬┘ └─┬┘      │
│  ┌──▼──┐                                        │    │    │        │
│  │Fase3│                                      Workers Workers      │
│  └──┬──┘                                                           │
│     │                                                              │
│  ┌──▼──┐                                                           │
│  │Fase4│                                                           │
│  └─────┘                                                           │
│                                                                     │
│  Tokens: 1.5x      1x           2-4x           4-8x                │
└─────────────────────────────────────────────────────────────────────┘
```

---

## Comparativa de Niveles

| Aspecto | Nivel 2 | Nivel 3 | Nivel 4 |
|---------|---------|---------|---------|
| **Nombre** | Single-Agent | Coordinador | Jerárquico |
| **Estructura** | 1 agente | Manager + Workers | Architect + Leads + Workers |
| **Autonomía** | Baja | Media | Alta |
| **Tokens** | 1x (eficiente) | 2-4x | 4-8x |
| **Paralelismo** | No | Limitado | Sí |
| **Especialización** | No | Por rol | Por rol + nivel |
| **Contexto total** | 200K | N × 200K | N × M × 200K |
| **Ideal para** | Prototipos | Pipelines estándar | Producción |

---

## El Mismo Proyecto, Diferente Autonomía

Todos los niveles ejecutan exactamente el mismo flujo:

```
Datos Abiertos MX → Bronze → Silver → Gold → EDA → Visualización
```

Lo que cambia es **quién decide los pasos** y **cómo se organizan**.

---

## Estructura de Esta Carpeta

```
03-niveles-agenticos/
│
├── setup/                      # Configuración inicial
│   ├── init-project.sh         # Script de inicialización
│   └── README.md
│
├── nivel2-single-agent/        # Un agente hace todo
│   ├── prompt.md               # EL prompt (uno solo)
│   └── README.md
│
├── nivel3-coordinador/         # Manager orquesta
│   ├── prompt-manager.md       # Prompt del coordinador
│   └── README.md
│
├── nivel4-jerarquico/          # Arquitectura completa
│   ├── prompt-architect.md     # Prompt del arquitecto
│   └── README.md
│
└── README.md                   # Este archivo
```

---

## Prerrequisito: Setup

Antes de usar cualquier nivel, necesitas la configuración del proyecto:

```bash
# Opción 1: Script automático
cd setup
./init-project.sh
cd ..

# Opción 2: Manual
cp -r ../01-configuracion/proyecto/.claude .
cp ../01-configuracion/proyecto/CLAUDE.md .
mkdir -p data/{bronze,silver,gold} outputs/{figures,reports} notebooks
```

Esto copia:
- `.claude/agents/` con los 4 subagentes
- `.claude/skills/` con el skill de EDA
- `.claude/hooks/` con los hooks
- `CLAUDE.md` con el contexto del proyecto

---

## Nivel 2: Single-Agent

### Concepto
Un solo agente recibe el objetivo y lo descompone internamente.

```
TÚ: "Haz el proyecto completo"
     │
     ▼
┌─────────────────┐
│   SINGLE AGENT  │
│                 │
│ 1. Planifica    │
│ 2. Scraping     │
│ 3. Limpieza     │
│ 4. EDA          │
│ 5. Viz          │
│ 6. Reporta      │
└─────────────────┘
```

### Cuándo Usar
- Tareas pequeñas/medianas
- Cuando el costo de tokens importa
- Para prototipos rápidos
- Cuando no necesitas especialización

### Cómo Ejecutar
```bash
cd nivel2-single-agent
claude
# Copia el contenido de prompt.md
```

### Ventajas
- Mínimo consumo de tokens
- Simple de entender
- Rápido para tareas lineales

### Desventajas
- Sin especialización por rol
- Contexto limitado a 200K
- Si falla a mitad, pierde todo

---

## Nivel 3: Coordinador

### Concepto
Un Manager orquesta subagentes especializados.

```
TÚ: "Haz el proyecto completo"
     │
     ▼
┌─────────────────┐
│     MANAGER     │
│   (Orquesta)    │
└────────┬────────┘
         │
    ┌────┴────┬────────┐
    │         │        │
    ▼         ▼        ▼
┌──────┐  ┌──────┐  ┌──────┐
│  DE  │  │  DS  │  │  QA  │
│Agent │  │Agent │  │Agent │
└──────┘  └──────┘  └──────┘
```

### Cuándo Usar
- Pipelines con fases claramente separadas
- Cuando necesitas especialización
- Proyectos de complejidad moderada
- Cuando 200K tokens no alcanzan

### Cómo Ejecutar
```bash
cd nivel3-coordinador
claude
# Copia el contenido de prompt-manager.md
```

### Ventajas
- Cada agente es experto en su área
- Contexto expandido (N × 200K)
- Fallas aisladas

### Desventajas
- 2-4x más tokens
- Overhead de coordinación
- Requiere buenos prompts de agentes

---

## Nivel 4: Jerárquico

### Concepto
Estructura de 3 niveles: Architect → Leads → Workers

```
TÚ: "Haz el proyecto completo"
     │
     ▼
┌─────────────────────┐
│      ARCHITECT      │
│  (Diseña estrategia)│
└──────────┬──────────┘
           │
    ┌──────┴──────┬──────────┐
    │             │          │
    ▼             ▼          ▼
┌────────┐  ┌────────┐  ┌────────┐
│DE Lead │  │DS Lead │  │QA Lead │
│(Coord) │  │(Coord) │  │(Coord) │
└───┬────┘  └───┬────┘  └───┬────┘
    │           │           │
┌───┴───┐   ┌───┴───┐   ┌───┴───┐
│Workers│   │Workers│   │Workers│
└───────┘   └───────┘   └───────┘
```

### Cuándo Usar
- Proyectos complejos/grandes
- Producción y automatización
- Cuando necesitas paralelismo real
- Cuando el contexto es insuficiente

### Cómo Ejecutar
```bash
cd nivel4-jerarquico
claude
# Copia el contenido de prompt-architect.md
```

### Ventajas
- Máxima capacidad de contexto
- Paralelismo real
- Escalable a proyectos grandes
- Especialización profunda

### Desventajas
- 4-8x más tokens
- Más complejo de debuggear
- Overhead significativo
- No siempre necesario

---

## Tabla de Decisión

```
¿Cuánto tiempo tomará la tarea?

   < 30 min         30 min - 2 hrs        > 2 hrs
      │                   │                   │
      ▼                   ▼                   ▼
   Nivel 2            Nivel 3             Nivel 4
 (Single-Agent)    (Coordinador)       (Jerárquico)


¿Qué tan crítica es la especialización?

   No importa         Importante         Crítica
      │                   │                 │
      ▼                   ▼                 ▼
   Nivel 2            Nivel 3           Nivel 4


¿Cuál es tu presupuesto de tokens?

   Limitado          Moderado          Sin límite
      │                  │                  │
      ▼                  ▼                  ▼
   Nivel 2           Nivel 3            Nivel 4
```

---

## Flujo Recomendado para Aprender

1. **Primero**: Completa `02-nivel1-manual/` para entender el flujo
2. **Segundo**: Prueba `nivel2-single-agent/` - nota la diferencia
3. **Tercero**: Prueba `nivel3-coordinador/` - ve cómo se usan los agents
4. **Opcional**: Explora `nivel4-jerarquico/` si tienes tiempo

---

## Comparativa de Prompts

| Nivel | Líneas de prompt | Qué defines tú | Qué decide Claude |
|-------|------------------|----------------|-------------------|
| 1 | 4 × ~30 = 120 | Todo | Nada |
| 2 | ~50 | Objetivo + estructura | Pasos específicos |
| 3 | ~80 | Objetivo + roles | Qué delegar a quién |
| 4 | ~120 | Objetivo | Arquitectura + roles + tareas |

---

## Ejercicio: Mismo Proyecto, 3 Niveles

Para ver la diferencia en acción:

1. Ejecuta Nivel 2 con un dataset pequeño
2. Ejecuta Nivel 3 con el mismo dataset
3. Compara:
   - Tiempo de ejecución
   - Tokens consumidos (usa `/usage`)
   - Calidad de resultados
   - Detalle de los reportes

---

## Troubleshooting

### "No encuentra los agents"
```bash
# Verifica que existan
ls .claude/agents/
# Si no existen, corre el setup
cd setup && ./init-project.sh
```

### "El Manager no delega"
Asegúrate de que el prompt diga explícitamente "usa el subagente X" o "delega a X".

### "Se consume mucho contexto"
En Nivel 3+, cada subagente tiene su propio contexto. Es normal que el total sea mayor.

### "Un subagente falla"
El Manager debería detectarlo y pedir corrección. Si no, puedes intervenir manualmente.
