# 02 - Nivel 1: Human Architect (Manual)

## Concepto

En el Nivel 1, **TÚ eres el arquitecto**:
- Tú defines las fases del proyecto
- Tú decides cuándo pasar a la siguiente fase
- Tú copias y pegas cada prompt manualmente
- Claude ejecuta lo que le pides, nada más

```
┌─────────────────────────────────────────────────────────────────────┐
│                     NIVEL 1: HUMAN ARCHITECT                        │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│   TÚ                          CLAUDE                                │
│   ───                         ──────                                │
│   Define las fases     →      Ejecuta cada una                      │
│   Copia prompt 1       →      Descarga datos                        │
│   Revisa resultado     →      (espera)                              │
│   Copia prompt 2       →      Limpia datos                          │
│   Revisa resultado     →      (espera)                              │
│   Copia prompt 3       →      Hace EDA                              │
│   ...                  →      ...                                   │
│                                                                     │
├─────────────────────────────────────────────────────────────────────┤
│  Autonomía: MUY BAJA  │  Tokens: 1.5x  │  Control: TOTAL            │
└─────────────────────────────────────────────────────────────────────┘
```

---

## Cuándo Usar Este Nivel

| Situación | Nivel 1 es ideal |
|-----------|------------------|
| Aprendiendo Claude Code | Para entender el flujo |
| Tarea crítica | Necesitas validar cada paso |
| Debugging | Identificar dónde falla |
| Datos sensibles | Control total sobre operaciones |
| Primera vez con un pipeline | Entender antes de automatizar |

---

## El Proyecto: Datos Abiertos de México

Vamos a ejecutar un proyecto completo de Data Science:

```
┌──────────────┐    ┌──────────────┐    ┌──────────────┐    ┌──────────────┐
│   FASE 1     │───▶│   FASE 2     │───▶│   FASE 3     │───▶│   FASE 4     │
│  Scraping    │    │ Bronze→Silver│    │     EDA      │    │ Visualización│
├──────────────┤    ├──────────────┤    ├──────────────┤    ├──────────────┤
│ Descarga de  │    │ Limpieza     │    │ Análisis     │    │ Dashboard    │
│ datos.gob.mx │    │ Validación   │    │ Hipótesis    │    │ Conclusiones │
│ → Bronze     │    │ → Silver     │    │ → Gold       │    │ → Reportes   │
└──────────────┘    └──────────────┘    └──────────────┘    └──────────────┘
       │                  │                   │                   │
       ▼                  ▼                   ▼                   ▼
   01-scraping.md   02-bronze...md      03-eda.md      04-visualizacion.md
```

---

## Estructura de Esta Carpeta

```
02-nivel1-manual/
│
├── prompts/                    # Los 4 prompts a ejecutar
│   ├── 01-scraping.md          # Fase 1: Descargar datos
│   ├── 02-bronze-to-silver.md  # Fase 2: Limpiar y transformar
│   ├── 03-eda.md               # Fase 3: Análisis exploratorio
│   └── 04-visualizacion.md     # Fase 4: Reportes y conclusiones
│
├── data/                       # Aquí se guardan los datos
│   ├── bronze/                 # Datos crudos (Fase 1)
│   ├── silver/                 # Datos limpios (Fase 2)
│   └── gold/                   # Métricas agregadas (Fase 3-4)
│
├── notebooks/                  # Jupyter notebooks generados
│
├── outputs/
│   ├── figures/                # Visualizaciones
│   └── reports/                # Reportes markdown
│
├── src/                        # Scripts Python generados
│
└── README.md                   # Este archivo
```

---

## Cómo Ejecutar (Paso a Paso)

### Paso 0: Preparación

```bash
# Entra a la carpeta
cd 02-nivel1-manual

# Inicia Claude Code
claude
```

### Paso 1: Scraping (Fase 1)

1. Abre `prompts/01-scraping.md`
2. Copia el contenido del bloque de código
3. Pégalo en Claude Code
4. Espera a que termine
5. Verifica: `ls data/bronze/`

**Resultado esperado:**
- `data/bronze/*.csv` (datos crudos)
- `data/bronze/metadata.json` (info de la fuente)

### Paso 2: Bronze → Silver (Fase 2)

1. Abre `prompts/02-bronze-to-silver.md`
2. Copia y pega el prompt
3. Espera a que termine
4. Verifica: `ls data/silver/`

**Resultado esperado:**
- `data/silver/*.parquet` (datos limpios)
- `outputs/reports/bronze_to_silver.md` (reporte de transformaciones)

### Paso 3: EDA (Fase 3)

1. Abre `prompts/03-eda.md`
2. Copia y pega el prompt
3. Espera a que termine (este tarda más)
4. Verifica: `ls outputs/figures/`

**Resultado esperado:**
- `notebooks/01_eda.ipynb` (análisis completo)
- `outputs/figures/*.png` (visualizaciones)
- `outputs/reports/eda_report.md` (hallazgos)

### Paso 4: Visualización (Fase 4)

1. Abre `prompts/04-visualizacion.md`
2. Copia y pega el prompt
3. Espera a que termine
4. Verifica: `ls outputs/reports/`

**Resultado esperado:**
- `data/gold/*.parquet` (métricas agregadas)
- `outputs/figures/dashboard_final.png`
- `outputs/reports/conclusiones_finales.md`

---

## Checklist de Verificación

### Después de Fase 1 (Scraping)
- [ ] Existe archivo CSV/JSON en `data/bronze/`
- [ ] Existe `data/bronze/metadata.json`
- [ ] El metadata tiene: fuente, fecha, descripción

### Después de Fase 2 (Limpieza)
- [ ] Existe archivo Parquet en `data/silver/`
- [ ] El Parquet tiene menos o igual registros que Bronze
- [ ] Existe reporte de transformaciones

### Después de Fase 3 (EDA)
- [ ] Existe notebook en `notebooks/`
- [ ] Existen al menos 5 visualizaciones en `outputs/figures/`
- [ ] El reporte tiene hipótesis formuladas

### Después de Fase 4 (Conclusiones)
- [ ] Existe `outputs/figures/dashboard_final.png`
- [ ] Existe `outputs/reports/conclusiones_finales.md`
- [ ] Las conclusiones tienen insights accionables

---

## Tips para Ejecutar

### Si algo falla
```
# En Claude Code, puedes pedir que corrija:
"El paso anterior falló con error X. Por favor corrige y continúa."
```

### Si quieres más detalle
```
# Agrega al final del prompt:
"think hard"
# o
"ultrathink"
```

### Si se agota el contexto
```
# Usa el comando:
/compact

# O empieza una nueva sesión
```

### Para ver el progreso
```
# En cualquier momento:
/context
```

---

## Ventajas de Este Nivel

1. **Control total**: Ves exactamente qué hace Claude
2. **Validación**: Puedes revisar antes de continuar
3. **Aprendizaje**: Entiendes el flujo completo
4. **Debugging**: Fácil identificar dónde hay problemas
5. **Seguridad**: Nada pasa sin tu aprobación

---

## Desventajas de Este Nivel

1. **Lento**: Requiere tu intervención constante
2. **Tedioso**: Copiar/pegar 4 prompts
3. **No escalable**: No sirve para 100 datasets
4. **Propenso a error humano**: Puedes olvidar un paso

---

## Tiempo Estimado

| Fase | Tiempo |
|------|--------|
| Scraping | 2-5 min |
| Bronze → Silver | 3-5 min |
| EDA | 5-10 min |
| Visualización | 3-5 min |
| **Total** | **15-25 min** |

---

## Siguiente Paso

Una vez que completes este nivel y entiendas el flujo:

→ Ve a `03-niveles-agenticos/nivel2-single-agent/` para hacer lo mismo con **UN SOLO PROMPT**

La diferencia: en lugar de 4 prompts, copias uno y Claude hace todo solo.

---

## Ejercicio Extra

Después de completar el proyecto, intenta:

1. Usar un dataset diferente de datos.gob.mx
2. Agregar una fase de modelado predictivo
3. Crear un skill que automatice una de las fases

---

## Troubleshooting

### "No puedo acceder a datos.gob.mx"
El prompt incluye URLs alternativas. Claude usará un dataset de respaldo.

### "El Parquet no se genera"
Verifica que tengas `pyarrow` instalado: `pip install pyarrow`

### "Las visualizaciones no aparecen"
Verifica que tengas `matplotlib` y `seaborn`: `pip install matplotlib seaborn`

### "Se agotó el contexto"
Usa `/compact` o empieza una nueva sesión con `/clear`
