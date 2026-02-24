# Nivel 4: Jerárquico (Full 3-Tier)

## Concepto

Arquitectura completa de **3 niveles** con máxima autonomía:

- **Tier 1 - Architect**: Diseña la estrategia global
- **Tier 2 - Leads**: Coordinan sus equipos funcionales
- **Tier 3 - Workers**: Ejecutan tareas atómicas

```
┌─────────────────────────────────────────────────────────────────────┐
│                     NIVEL 4: JERÁRQUICO                             │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│   TÚ: "Analiza datos de México, proyecto completo"                 │
│        │                                                            │
│        ▼                                                            │
│   ┌─────────────────────────────────────────────────┐               │
│   │               ARCHITECT                         │  TIER 1       │
│   │   - Define estrategia y scope                   │               │
│   │   - Establece criterios de éxito                │               │
│   │   - Crea plan maestro                           │               │
│   │   - Delega a Leads                              │               │
│   └─────────────────────┬───────────────────────────┘               │
│                         │                                           │
│         ┌───────────────┼───────────────┬───────────────┐           │
│         │               │               │               │           │
│         ▼               ▼               ▼               ▼           │
│   ┌──────────┐   ┌──────────┐   ┌──────────┐   ┌──────────┐        │
│   │ DE Lead  │   │ DS Lead  │   │ ML Lead  │   │ QA Lead  │ TIER 2 │
│   │          │   │          │   │          │   │          │        │
│   │ Coordina │   │ Coordina │   │ Coordina │   │ Coordina │        │
│   │ ingestión│   │ análisis │   │ modelado │   │ validación│        │
│   └────┬─────┘   └────┬─────┘   └────┬─────┘   └────┬─────┘        │
│        │              │              │              │               │
│        ▼              ▼              ▼              ▼               │
│   ┌─────────┐   ┌─────────┐   ┌─────────┐   ┌─────────┐            │
│   │ Workers │   │ Workers │   │ Workers │   │ Workers │   TIER 3   │
│   │         │   │         │   │         │   │         │            │
│   │-Scraping│   │-EDA     │   │-Training│   │-Tests   │            │
│   │-Cleaning│   │-Features│   │-Tuning  │   │-Review  │            │
│   │-Validate│   │-Viz     │   │-Eval    │   │-Docs    │            │
│   └─────────┘   └─────────┘   └─────────┘   └─────────┘            │
│                                                                     │
├─────────────────────────────────────────────────────────────────────┤
│  Autonomía: ALTA  │  Tokens: 4-8x  │  Contexto: Prácticamente ilimitado │
└─────────────────────────────────────────────────────────────────────┘
```

---

## Cuándo Usar (y Cuándo NO)

### Usar Nivel 4 Cuando:

| Situación | Por qué Nivel 4 |
|-----------|-----------------|
| Proyecto de producción | Máxima calidad y rigor |
| Escala grande | Miles de registros, múltiples fuentes |
| Necesitas paralelismo | Workers pueden correr en paralelo |
| Contexto insuficiente | N × M × 200K tokens |
| Automatización completa | Mínima intervención humana |

### NO Usar Nivel 4 Cuando:

| Situación | Mejor alternativa |
|-----------|-------------------|
| Proyecto pequeño | Nivel 2 (overkill) |
| Presupuesto limitado | Nivel 2 o 3 (4-8x tokens) |
| Aprendiendo | Nivel 1 (entender primero) |
| Prototipo rápido | Nivel 2 (más simple) |
| No necesitas paralelismo | Nivel 3 |

---

## Roles en Detalle

### Tier 1: Architect

**Responsabilidades:**
- Definir el scope exacto del proyecto
- Establecer criterios de éxito medibles
- Crear el plan maestro
- Asignar responsabilidades a Leads
- Integrar resultados finales

**Outputs:**
- `outputs/reports/plan_maestro.md`
- `outputs/reports/conclusiones_finales.md`
- Decisiones arquitectónicas documentadas

### Tier 2: Leads

Cada Lead coordina un área funcional:

| Lead | Área | Coordina |
|------|------|----------|
| DE Lead | Data Engineering | Ingestión, limpieza, calidad |
| DS Lead | Data Science | EDA, features, hipótesis |
| ML Lead | Machine Learning | Modelado, tuning |
| QA Lead | Quality Assurance | Validación, reproducibilidad |

**Responsabilidades:**
- Recibir objetivos del Architect
- Descomponer en tareas para Workers
- Supervisar ejecución
- Reportar al Architect

### Tier 3: Workers

Ejecutores especializados en tareas atómicas:

| Worker | Tareas |
|--------|--------|
| Scraping Worker | Descarga de datos |
| Cleaning Worker | Limpieza y validación |
| EDA Worker | Análisis univariado/bivariado |
| Viz Worker | Visualizaciones |
| Training Worker | Entrenar modelos |
| Testing Worker | Validar resultados |

---

## Flujo de Ejecución

```
┌─────────────────────────────────────────────────────────────────────┐
│ FASE 1: ARQUITECTURA                                                │
├─────────────────────────────────────────────────────────────────────┤
│ Architect:                                                          │
│ 1. Analiza el objetivo                                              │
│ 2. Define scope y criterios de éxito                                │
│ 3. Crea plan maestro                                                │
│ 4. Asigna a Leads                                                   │
└─────────────────────────────────────────────────────────────────────┘
                                │
                                ▼
┌─────────────────────────────────────────────────────────────────────┐
│ FASE 2: COORDINACIÓN (en paralelo si es posible)                    │
├─────────────────────────────────────────────────────────────────────┤
│ DE Lead:           DS Lead:           ML Lead:                      │
│ 1. Recibe scope    1. Recibe scope    1. Recibe scope               │
│ 2. Crea subtareas  2. Crea subtareas  2. Crea subtareas             │
│ 3. Asigna Workers  3. Asigna Workers  3. Asigna Workers             │
│ 4. Supervisa       4. Supervisa       4. Supervisa                  │
│ 5. Reporta         5. Reporta         5. Reporta                    │
└─────────────────────────────────────────────────────────────────────┘
                                │
                                ▼
┌─────────────────────────────────────────────────────────────────────┐
│ FASE 3: VALIDACIÓN                                                  │
├─────────────────────────────────────────────────────────────────────┤
│ QA Lead:                                                            │
│ 1. Recibe todos los outputs                                         │
│ 2. Ejecuta checklist de validación                                  │
│ 3. Verifica reproducibilidad                                        │
│ 4. Emite veredicto (APROBADO/RECHAZADO)                            │
│ 5. Si rechazado, identifica qué corregir                           │
└─────────────────────────────────────────────────────────────────────┘
                                │
                                ▼
┌─────────────────────────────────────────────────────────────────────┐
│ FASE 4: INTEGRACIÓN                                                 │
├─────────────────────────────────────────────────────────────────────┤
│ Architect:                                                          │
│ 1. Recibe reportes de todos los Leads                               │
│ 2. Recibe veredicto de QA                                           │
│ 3. Integra en reporte ejecutivo                                     │
│ 4. Genera conclusiones finales                                      │
│ 5. Lista todos los entregables                                      │
└─────────────────────────────────────────────────────────────────────┘
```

---

## Métricas Típicas

| Componente | Tokens | Tiempo |
|------------|--------|--------|
| Architect (inicial) | ~40K | 5 min |
| DE Lead + Workers | ~60-80K | 10 min |
| DS Lead + Workers | ~80-100K | 15 min |
| ML Lead + Workers | ~40-60K | 10 min |
| QA Lead | ~30K | 5 min |
| Architect (final) | ~20K | 3 min |
| **Total** | **270-330K** | **45-60 min** |

Esto es **4-5x más** que Nivel 2.

---

## Cómo Ejecutar

### Paso 1: Preparación
```bash
# Asegúrate de tener la configuración
ls .claude/agents/
# Debes ver los 4 agentes

# Si no, ejecuta el setup
cd ../setup && ./init-project.sh
cd ../nivel4-jerarquico
```

### Paso 2: Iniciar
```bash
claude
```

### Paso 3: Ejecutar el Prompt
1. Abre `prompt-architect.md`
2. Copia TODO el contenido del bloque
3. Pégalo en Claude Code
4. Prepárate para esperar (esto tarda)

### Paso 4: Observar
Claude como Architect:
1. Creará el plan maestro
2. Delegará a cada Lead secuencialmente
3. Cada Lead coordinará sus tareas
4. QA validará todo
5. Architect integrará

---

## El Prompt del Architect Explicado

```
=== TU ROL ===
ARCHITECT del sistema - diseñas y orquestas

=== ESTRUCTURA JERÁRQUICA ===
- NIVEL 1: Tú (estrategia)
- NIVEL 2: Leads (coordinación)
- NIVEL 3: Workers (ejecución)

=== PROYECTO ===
Objetivo de alto nivel

=== FASE 1: ARQUITECTURA ===
- Definir SCOPE exacto
- Definir CRITERIOS DE ÉXITO
- Crear TIMELINE
- Guardar plan maestro

=== FASE 2: DELEGACIÓN ===
- Qué decirle a cada Lead
- Qué entregables esperar
- Cómo validar

=== FASE 3: INTEGRACIÓN ===
- Recibir reportes
- Generar conclusiones
- Listar entregables
```

---

## Ventajas Únicas del Nivel 4

### 1. Especialización Profunda
Cada Worker es experto en UNA cosa.

### 2. Contexto Prácticamente Ilimitado
```
Architect: 200K
+ DE Lead: 200K
  + Workers: N × 200K
+ DS Lead: 200K
  + Workers: M × 200K
...
= Potencialmente millones de tokens
```

### 3. Paralelismo Real
Los Leads pueden trabajar en paralelo si no dependen entre sí.

### 4. Aislamiento de Fallas
Si un Worker falla, solo afecta a su Lead, no a todo el proyecto.

### 5. Escalabilidad
Agregar más Workers es fácil - solo agregas más capacidad.

---

## Desventajas

### 1. Costo
4-8x más tokens = 4-8x más caro.

### 2. Complejidad
Más difícil de debuggear cuando algo falla.

### 3. Overhead
Mucha coordinación que no genera valor directo.

### 4. Overkill
Para proyectos pequeños, es innecesario.

---

## Troubleshooting

### "El Architect no delega correctamente"
```
# Asegúrate de que:
1. El prompt especifica claramente el rol de Architect
2. Hay instrucciones explícitas de cómo delegar
3. Se menciona el Task tool
```

### "Los Leads no crean subtareas"
```
# Agrega en el prompt:
"Cada Lead debe descomponer su trabajo en subtareas
 específicas y asignarlas a Workers"
```

### "Tarda demasiado"
Es normal. Nivel 4 es para proyectos grandes.
Si necesitas rapidez, usa Nivel 2.

### "Se pierde contexto entre niveles"
```
# El Architect debe pasar contexto explícitamente:
"DE Lead: Los datos están en X, el objetivo es Y,
 los criterios de éxito son Z"
```

### "QA rechaza pero no sé qué corregir"
```
# El prompt de QA debe especificar:
"Si rechazas, indica EXACTAMENTE:
 1. Qué está mal
 2. Qué agente debe corregirlo
 3. Cómo corregirlo"
```

---

## Cuándo Migrar a Nivel 4

Empieza en niveles más bajos y sube cuando:

```
Nivel 1 → Nivel 2: Cuando domines el flujo
Nivel 2 → Nivel 3: Cuando necesites especialización
Nivel 3 → Nivel 4: Cuando necesites escala/producción
```

---

## Conclusión

El Nivel 4 es la **artillería pesada** de Claude Code. Úsalo cuando:
- El proyecto lo justifica
- Tienes presupuesto de tokens
- Necesitas máxima calidad
- Vas a producción

Para todo lo demás, Nivel 2 o 3 son suficientes.
