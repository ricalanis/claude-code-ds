# Fase 2: Transformación Bronze → Silver

## Prompt para Claude Code

Copia y pega esto en Claude Code:

---

```
Ahora vamos a limpiar los datos de Bronze y crear la capa Silver.

LEE primero:
- data/bronze/metadata.json para entender qué tenemos
- El archivo CSV/JSON en data/bronze/

TRANSFORMACIONES A APLICAR:

1. CARGA:
   - Lee el archivo de Bronze con pandas
   - Muestra df.info() y df.describe()

2. LIMPIEZA DE COLUMNAS:
   - Renombra columnas a snake_case
   - Elimina columnas vacías o irrelevantes
   - Documenta qué columnas eliminaste y por qué

3. TIPOS DE DATOS:
   - Convierte fechas a datetime
   - Convierte números que están como texto
   - Convierte categorías a category dtype

4. MANEJO DE NULOS:
   - Identifica columnas con nulos
   - Decide estrategia para cada una:
     - Eliminar filas si son pocas (<5%)
     - Imputar con media/mediana si son numéricas
     - Imputar con moda si son categóricas
     - Marcar como "Desconocido" si aplica
   - DOCUMENTA cada decisión

5. DEDUPLICACIÓN:
   - Busca registros duplicados
   - Elimínalos si existen
   - Reporta cuántos eliminaste

6. VALIDACIÓN:
   - Verifica que no hay nulos críticos
   - Verifica que los tipos son correctos
   - Verifica rangos razonables (ej: porcentajes entre 0-100)

7. GUARDADO:
   - Guarda en data/silver/ como Parquet
   - Nombre: {tema}_clean.parquet

8. REPORTE:
   Genera outputs/reports/bronze_to_silver.md con:
   - Registros originales vs finales
   - Columnas eliminadas y por qué
   - Nulos manejados y cómo
   - Duplicados eliminados
   - Transformaciones de tipos

IMPORTANTE:
- NO hagas análisis estadístico (eso es fase 3)
- Solo limpia y transforma
```

---

## Qué esperar

Claude Code debería:
1. Cargar datos de Bronze
2. Aplicar todas las transformaciones
3. Guardar en Silver como Parquet
4. Generar un reporte detallado

## Verificación

```bash
ls -la data/silver/
cat outputs/reports/bronze_to_silver.md
```

## Métricas a Validar

- [ ] Parquet creado en data/silver/
- [ ] Reporte generado
- [ ] Menos registros que Bronze (o igual si no había duplicados/nulos)
- [ ] Tipos de datos correctos

## Siguiente Paso

→ `03-eda.md`
