# Subqueries

- [Subqueries](#subqueries)
    - [¿Qué es una Subquery (Subconsulta)?](#qué-es-una-subquery-subconsulta)
    - [Sintaxis Básica](#sintaxis-básica)
    - [Tipos de Subqueries](#tipos-de-subqueries)
    - [Ejemplos Prácticos](#ejemplos-prácticos)
      - [Ejemplo 1: Subquery en `WHERE` (múltiples filas con `IN`)](#ejemplo-1-subquery-en-where-múltiples-filas-con-in)
      - [Ejemplo 2: Subquery con `IN`](#ejemplo-2-subquery-con-in)
      - [Ejemplo 3: Subquery escalar en `SELECT`](#ejemplo-3-subquery-escalar-en-select)
      - [Ejemplo 4: Subquery como tabla en `FROM` (Derived Table)](#ejemplo-4-subquery-como-tabla-en-from-derived-table)
      - [Ejemplo 5: Subquery correlacionada](#ejemplo-5-subquery-correlacionada)
    - [💡 Subquery vs `JOIN`: ¿Cuándo usar cada uno?](#-subquery-vs-join-cuándo-usar-cada-uno)
    - [⚠️ Consideraciones importantes](#️-consideraciones-importantes)
    - [Resumen visual](#resumen-visual)
    - [Subquery Correlacionada y Tabla Derivada](#subquery-correlacionada-y-tabla-derivada)
  - [1. Subquery Correlacionada](#1-subquery-correlacionada)
    - [¿Qué es?](#qué-es)
    - [Sintaxis](#sintaxis)
    - [Ejemplo Práctico](#ejemplo-práctico)
      - [Escenario: Encontrar ventas donde la cantidad sea mayor que el promedio de ese mismo vendedor](#escenario-encontrar-ventas-donde-la-cantidad-sea-mayor-que-el-promedio-de-ese-mismo-vendedor)
    - [Alternativa con Window Function (más eficiente)](#alternativa-con-window-function-más-eficiente)
  - [2. Tabla Derivada (Derived Table)](#2-tabla-derivada-derived-table)
    - [¿Qué es?](#qué-es-1)
    - [Sintaxis](#sintaxis-1)
    - [Ejemplo Práctico](#ejemplo-práctico-1)
      - [Escenario 1: Filtrar resultados agregados](#escenario-1-filtrar-resultados-agregados)
      - [Escenario 2: JOIN con tabla derivada](#escenario-2-join-con-tabla-derivada)
      - [Escenario 3: Múltiples tablas derivadas](#escenario-3-múltiples-tablas-derivadas)
  - [Comparación: Subquery Correlacionada vs Tabla Derivada](#comparación-subquery-correlacionada-vs-tabla-derivada)
  - [¿Cuándo usar cada una?](#cuándo-usar-cada-una)
    - [Usa Subquery Correlacionada cuando:](#usa-subquery-correlacionada-cuando)
    - [Usa Tabla Derivada cuando:](#usa-tabla-derivada-cuando)
  - [Alternativas modernas](#alternativas-modernas)
    - [¿Qué es una CTE (Common Table Expression)?](#qué-es-una-cte-common-table-expression)
    - [Sintaxis Básica](#sintaxis-básica-1)
    - [Ejemplos Prácticos](#ejemplos-prácticos-1)
      - [Ejemplo 1: CTE básica](#ejemplo-1-cte-básica)
      - [Ejemplo 2: CTE con múltiples referencias](#ejemplo-2-cte-con-múltiples-referencias)
      - [Ejemplo 3: Múltiples CTEs encadenadas](#ejemplo-3-múltiples-ctes-encadenadas)
      - [Ejemplo 4: CTE para eliminar duplicados](#ejemplo-4-cte-para-eliminar-duplicados)
    - [💡 CTE vs Subquery: ¿Cuándo usar cada una?](#-cte-vs-subquery-cuándo-usar-cada-una)
    - [CTEs Recursivas (Bonus)](#ctes-recursivas-bonus)
    - [⚠️ Consideraciones importantes](#️-consideraciones-importantes-1)
    - [Resumen visual](#resumen-visual-1)
    - [Funciones en SQL: Matemáticas, Texto, Fecha y Tiempo](#funciones-en-sql-matemáticas-texto-fecha-y-tiempo)
  - [1. Funciones Matemáticas](#1-funciones-matemáticas)
    - [Funciones más comunes](#funciones-más-comunes)
    - [Ejemplos Prácticos](#ejemplos-prácticos-2)
      - [Ejemplo 1: Cálculos básicos](#ejemplo-1-cálculos-básicos)
      - [Ejemplo 2: Potencias y raíces](#ejemplo-2-potencias-y-raíces)
  - [2. Funciones de Texto (String)](#2-funciones-de-texto-string)
    - [Funciones más comunes](#funciones-más-comunes-1)
    - [Ejemplos Prácticos](#ejemplos-prácticos-3)
      - [Ejemplo 1: Manipulación de texto](#ejemplo-1-manipulación-de-texto)
      - [Ejemplo 2: Limpieza y formato de datos](#ejemplo-2-limpieza-y-formato-de-datos)
      - [Ejemplo 3: Concatenación y TRIM](#ejemplo-3-concatenación-y-trim)
  - [3. Funciones de Fecha y Tiempo](#3-funciones-de-fecha-y-tiempo)
    - [Funciones más comunes](#funciones-más-comunes-2)
    - [Ejemplos Prácticos](#ejemplos-prácticos-4)
      - [Ejemplo 1: Información básica de fechas](#ejemplo-1-información-básica-de-fechas)
      - [Ejemplo 2: Cálculos de diferencias y manipulación](#ejemplo-2-cálculos-de-diferencias-y-manipulación)
      - [Ejemplo 3: Filtrar por rangos de fechas](#ejemplo-3-filtrar-por-rangos-de-fechas)
      - [Ejemplo 4: Crear fechas desde componentes](#ejemplo-4-crear-fechas-desde-componentes)
  - [4. Combinando Funciones: Ejemplo Integrador](#4-combinando-funciones-ejemplo-integrador)
  - [Resumen Visual](#resumen-visual-2)
  - [⚠️ Consideraciones Importantes](#️-consideraciones-importantes-2)



### ¿Qué es una Subquery (Subconsulta)?

Una **subquery** (también llamada subconsulta o consulta interna) es una **consulta SQL anidada dentro de otra consulta**. Se ejecuta primero para producir un resultado que luego es utilizado por la consulta principal (externa).

Piensa en ella como una "consulta dentro de otra consulta": el resultado de la interna se convierte en un valor, una lista de valores o incluso una tabla temporal que la consulta externa puede usar.

**Características principales:**
- Se encierran entre **paréntesis `()`**
- Se ejecutan **antes** que la consulta principal
- Pueden aparecer en cláusulas como `WHERE`, `FROM`, `SELECT`, `HAVING`, `INSERT`, `UPDATE`, `DELETE`

---

### Sintaxis Básica

```sql
SELECT columna1, columna2
FROM tabla
WHERE columna3 operador (
    SELECT columna
    FROM tabla
    WHERE condicion
);
```

---

### Tipos de Subqueries

| Tipo | Dónde se usa | Qué devuelve |
| :--- | :--- | :--- |
| **Subquery escalar** | `SELECT` o `WHERE` | Un solo valor (1 fila, 1 columna) |
| **Subquery de fila única** | `WHERE` con `=`, `>`, `<` | Una sola fila |
| **Subquery de múltiples filas** | `WHERE` con `IN`, `ANY`, `ALL` | Varias filas (1 columna) |
| **Subquery de tabla (Derived Table)** | `FROM` | Múltiples filas y columnas (se trata como tabla) |
| **Subquery correlacionada** | `WHERE` o `SELECT` | Depende de valores de la consulta externa |

---

### Ejemplos Prácticos

Usaremos la tabla **`Ventas`**:

**Tabla `Ventas`**
| id_venta | producto  | cantidad | vendedor |
| :--- | :--- | :--- | :--- |
| 1 | Manzana | 10 | Ana |
| 2 | Banana | 5 | Luis |
| 3 | Manzana | 15 | Carlos |
| 4 | Naranja | 8 | Ana |
| 5 | Banana | 12 | María |
| 6 | Uva | 12 | Pedro |

#### Ejemplo 1: Subquery en `WHERE` (múltiples filas con `IN`)
*Quiero ver todas las ventas donde la cantidad sea igual a la cantidad máxima vendida.*

```sql
SELECT *
FROM Ventas
WHERE cantidad = (
    SELECT MAX(cantidad) FROM Ventas
);
```

**Resultado:**
| id_venta | producto | cantidad | vendedor |
| :--- | :--- | :--- | :--- |
| 3 | Manzana | 15 | Carlos |

*(La subquery devuelve `15`, y la consulta externa filtra las filas donde `cantidad = 15`).*

#### Ejemplo 2: Subquery con `IN`
*Quiero ver las ventas de los vendedores que hayan vendido más de 10 unidades en alguna transacción.*

```sql
SELECT *
FROM Ventas
WHERE vendedor IN (
    SELECT vendedor FROM Ventas WHERE cantidad > 10
);
```

**Paso a paso:**
1. La subquery devuelve: `Carlos`, `María`, `Pedro`
2. La consulta externa filtra las filas donde el vendedor esté en esa lista.

**Resultado:**
| id_venta | producto | cantidad | vendedor |
| :--- | :--- | :--- | :--- |
| 3 | Manzana | 15 | Carlos |
| 5 | Banana | 12 | María |
| 6 | Uva | 12 | Pedro |

#### Ejemplo 3: Subquery escalar en `SELECT`
*Quiero ver cada venta junto con la cantidad promedio general de todas las ventas.*

```sql
SELECT 
    id_venta,
    producto,
    cantidad,
    (SELECT AVG(cantidad) FROM Ventas) AS promedio_general
FROM Ventas;
```

**Resultado:**
| id_venta | producto | cantidad | promedio_general |
| :--- | :--- | :--- | :--- |
| 1 | Manzana | 10 | 10.33 |
| 2 | Banana | 5 | 10.33 |
| 3 | Manzana | 15 | 10.33 |
| 4 | Naranja | 8 | 10.33 |
| 5 | Banana | 12 | 10.33 |
| 6 | Uva | 12 | 10.33 |

#### Ejemplo 4: Subquery como tabla en `FROM` (Derived Table)
*Quiero ver el promedio de ventas por vendedor, pero solo de aquellos cuyo promedio supere las 10 unidades.*

```sql
SELECT vendedor, promedio_vendedor
FROM (
    SELECT vendedor, AVG(cantidad) AS promedio_vendedor
    FROM Ventas
    GROUP BY vendedor
) AS subconsulta
WHERE promedio_vendedor > 10;
```

**Paso a paso:**
1. La subquery crea una "tabla temporal" con el promedio por vendedor.
2. La consulta externa filtra esa tabla temporal.

**Resultado:**
| vendedor | promedio_vendedor |
| :--- | :--- |
| Ana | 9.00 | ❌ (no cumple > 10) |
| Carlos | 15.00 | ✅ |
| María | 12.00 | ✅ |
| Pedro | 12.00 | ✅ |
| Luis | 5.00 | ❌ |

*(Solo se muestran Carlos, María y Pedro).*

#### Ejemplo 5: Subquery correlacionada
*Quiero ver las ventas donde la cantidad sea mayor que el promedio de ventas de ese mismo vendedor.*

```sql
SELECT v1.*
FROM Ventas v1
WHERE cantidad > (
    SELECT AVG(cantidad) 
    FROM Ventas v2 
    WHERE v2.vendedor = v1.vendedor
);
```

**¿Cómo funciona?**
- Por cada fila de `v1`, la subquery calcula el promedio **solo del vendedor de esa fila**.
- Es "correlacionada" porque la subquery **depende** de un valor de la consulta externa (`v1.vendedor`).

**Resultado:**
| id_venta | producto | cantidad | vendedor |
| :--- | :--- | :--- | :--- |
| 3 | Manzana | 15 | Carlos | *(su promedio es 15, no hay mayor)* |
| 5 | Banana | 12 | María | *(su promedio es 12, no hay mayor)* |
| 6 | Uva | 12 | Pedro | *(su promedio es 12, no hay mayor)* |
| 1 | Manzana | 10 | Ana | *(su promedio es 9, 10 > 9 ✅)* |

---

### 💡 Subquery vs `JOIN`: ¿Cuándo usar cada uno?

| Situación | Mejor opción |
| :--- | :--- |
| Necesitas filtrar basándote en un resultado de otra tabla | **Subquery** |
| Necesitas combinar columnas de varias tablas en el resultado | **JOIN** |
| La subquery es muy compleja o lenta | Considera **JOIN** o **Window Functions** |
| Necesitas verificar existencia de datos | **Subquery con `EXISTS`** |

---

### ⚠️ Consideraciones importantes

1. **Rendimiento**: Las subqueries correlacionadas pueden ser lentas porque se ejecutan una vez por cada fila de la consulta externa.
2. **Legibilidad**: Subqueries muy anidadas son difíciles de leer. En esos casos, considera usar `JOIN`, `WITH` (CTEs) o Window Functions.
3. **NULL**: Ten cuidado con subqueries que devuelven `NULL` al usar operadores como `=`, `>`, `<`.

---

### Resumen visual

```
┌─────────────────────────────────────┐
│  Consulta Principal (Externa)       │
│  ┌─────────────────────────────┐    │
│  │  Subquery (Interna)         │    │
│  │  SELECT ... FROM ...        │    │
│  │  → Devuelve resultado       │    │
│  └─────────────────────────────┘    │
│  Usa el resultado de la subquery    │
└─────────────────────────────────────┘
```

### Subquery Correlacionada y Tabla Derivada

Ambas son tipos especiales de subqueries, pero tienen propósitos y comportamientos muy diferentes. Vamos a ver cada una en detalle.

---

## 1. Subquery Correlacionada

### ¿Qué es?

Una **subquery correlacionada** es una subquery que **depende de valores de la consulta externa**. Esto significa que la subquery **se ejecuta una vez por cada fila** procesada por la consulta principal, usando valores de esa fila específica.

**Características clave:**
- Hace referencia a columnas de la tabla de la consulta externa
- Se ejecuta **repetidamente** (una vez por cada fila candidata)
- Puede ser más lenta que otras alternativas si no está optimizada
- Útil cuando necesitas comparar cada fila contra un cálculo que depende de esa misma fila

### Sintaxis

```sql
SELECT columna1, columna2
FROM tabla_externa t1
WHERE operador (
    SELECT columna
    FROM tabla_interna t2
    WHERE t2.columna = t1.columna  -- Referencia a la consulta externa
);
```

### Ejemplo Práctico

**Tabla `Ventas`**
| id_venta | producto  | cantidad | vendedor |
| :--- | :--- | :--- | :--- |
| 1 | Manzana | 10 | Ana |
| 2 | Banana | 5 | Luis |
| 3 | Manzana | 15 | Carlos |
| 4 | Naranja | 8 | Ana |
| 5 | Banana | 12 | María |
| 6 | Uva | 12 | Pedro |

#### Escenario: Encontrar ventas donde la cantidad sea mayor que el promedio de ese mismo vendedor

```sql
SELECT v1.id_venta, v1.producto, v1.cantidad, v1.vendedor
FROM Ventas v1
WHERE v1.cantidad > (
    SELECT AVG(v2.cantidad)
    FROM Ventas v2
    WHERE v2.vendedor = v1.vendedor  -- Correlación con la fila externa
);
```

**¿Cómo funciona paso a paso?**

Para cada fila de `v1`, SQL ejecuta la subquery:

1. **Fila 1** (Ana, 10 unidades):
   - Subquery calcula: `AVG(cantidad) WHERE vendedor = 'Ana'` → (10 + 8) / 2 = 9
   - ¿10 > 9? ✅ Sí → Se incluye

2. **Fila 2** (Luis, 5 unidades):
   - Subquery calcula: `AVG(cantidad) WHERE vendedor = 'Luis'` → 5
   - ¿5 > 5? ❌ No → Se excluye

3. **Fila 3** (Carlos, 15 unidades):
   - Subquery calcula: `AVG(cantidad) WHERE vendedor = 'Carlos'` → 15
   - ¿15 > 15? ❌ No → Se excluye

4. **Fila 4** (Ana, 8 unidades):
   - Subquery calcula: `AVG(cantidad) WHERE vendedor = 'Ana'` → 9
   - ¿8 > 9? ❌ No → Se excluye

5. **Fila 5** (María, 12 unidades):
   - Subquery calcula: `AVG(cantidad) WHERE vendedor = 'María'` → 12
   - ¿12 > 12? ❌ No → Se excluye

6. **Fila 6** (Pedro, 12 unidades):
   - Subquery calcula: `AVG(cantidad) WHERE vendedor = 'Pedro'` → 12
   - ¿12 > 12? ❌ No → Se excluye

**Resultado:**
| id_venta | producto | cantidad | vendedor |
| :--- | :--- | :--- | :--- |
| 1 | Manzana | 10 | Ana |

*(Solo Ana tiene una venta (10) que supera su propio promedio (9)).*

### Alternativa con Window Function (más eficiente)

```sql
WITH promedios AS (
    SELECT 
        id_venta,
        producto,
        cantidad,
        vendedor,
        AVG(cantidad) OVER (PARTITION BY vendedor) AS promedio_vendedor
    FROM Ventas
)
SELECT id_venta, producto, cantidad, vendedor
FROM promedios
WHERE cantidad > promedio_vendedor;
```

---

## 2. Tabla Derivada (Derived Table)

### ¿Qué es?

Una **tabla derivada** es una subquery que aparece en la cláusula `FROM` de una consulta principal. El resultado de la subquery se trata como una **tabla temporal** que puede ser consultada, unida (JOIN) o filtrada por la consulta externa.

**Características clave:**
- Aparece en la cláusula `FROM`
- Se ejecuta **una sola vez** (no es correlacionada)
- Debe tener un **alias** obligatorio
- Se comporta como una tabla virtual durante la ejecución de la consulta
- Muy útil para simplificar consultas complejas o aplicar filtros sobre resultados agregados

### Sintaxis

```sql
SELECT columna1, columna2
FROM (
    SELECT columna1, columna2
    FROM tabla
    WHERE condicion
) AS alias_tabla
WHERE condicion_adicional;
```

### Ejemplo Práctico

#### Escenario 1: Filtrar resultados agregados
*Quiero ver los vendedores cuyo promedio de ventas sea mayor a 10.*

```sql
SELECT vendedor, promedio_ventas
FROM (
    SELECT 
        vendedor,
        AVG(cantidad) AS promedio_ventas
    FROM Ventas
    GROUP BY vendedor
) AS promedios_vendedor
WHERE promedio_ventas > 10;
```

**Paso a paso:**
1. La subquery crea una tabla temporal con el promedio por vendedor:
   | vendedor | promedio_ventas |
   | :--- | :--- |
   | Ana | 9.00 |
   | Luis | 5.00 |
   | Carlos | 15.00 |
   | María | 12.00 |
   | Pedro | 12.00 |

2. La consulta externa filtra esa tabla temporal.

**Resultado:**
| vendedor | promedio_ventas |
| :--- | :--- |
| Carlos | 15.00 |
| María | 12.00 |
| Pedro | 12.00 |

#### Escenario 2: JOIN con tabla derivada
*Quiero ver todas las ventas junto con el total vendido por cada vendedor.*

```sql
SELECT 
    v.id_venta,
    v.producto,
    v.cantidad,
    v.vendedor,
    totales.total_vendedor
FROM Ventas v
JOIN (
    SELECT 
        vendedor,
        SUM(cantidad) AS total_vendedor
    FROM Ventas
    GROUP BY vendedor
) AS totales ON v.vendedor = totales.vendedor;
```

**Resultado:**
| id_venta | producto | cantidad | vendedor | total_vendedor |
| :--- | :--- | :--- | :--- | :--- |
| 1 | Manzana | 10 | Ana | 18 |
| 4 | Naranja | 8 | Ana | 18 |
| 2 | Banana | 5 | Luis | 5 |
| 3 | Manzana | 15 | Carlos | 15 |
| 5 | Banana | 12 | María | 12 |
| 6 | Uva | 12 | Pedro | 12 |

#### Escenario 3: Múltiples tablas derivadas
*Quiero comparar el promedio general con el promedio por vendedor.*

```sql
SELECT 
    promedios.vendedor,
    promedios.promedio_vendedor,
    general.promedio_general,
    promedios.promedio_vendedor - general.promedio_general AS diferencia
FROM (
    SELECT vendedor, AVG(cantidad) AS promedio_vendedor
    FROM Ventas
    GROUP BY vendedor
) AS promedios
CROSS JOIN (
    SELECT AVG(cantidad) AS promedio_general
    FROM Ventas
) AS general;
```

**Resultado:**
| vendedor | promedio_vendedor | promedio_general | diferencia |
| :--- | :--- | :--- | :--- |
| Ana | 9.00 | 10.33 | -1.33 |
| Luis | 5.00 | 10.33 | -5.33 |
| Carlos | 15.00 | 10.33 | 4.67 |
| María | 12.00 | 10.33 | 1.67 |
| Pedro | 12.00 | 10.33 | 1.67 |

---

## Comparación: Subquery Correlacionada vs Tabla Derivada

| Característica | Subquery Correlacionada | Tabla Derivada |
| :--- | :--- | :--- |
| **Ubicación** | Generalmente en `WHERE` o `SELECT` | Siempre en `FROM` |
| **Dependencia** | Depende de la consulta externa | Independiente de la consulta externa |
| **Ejecución** | Se ejecuta una vez por cada fila externa | Se ejecuta una sola vez |
| **Rendimiento** | Puede ser lento si hay muchas filas | Generalmente más eficiente |
| **Alias** | No requiere alias | Requiere alias obligatorio |
| **Uso típico** | Comparaciones fila por fila | Crear tablas temporales para consultas complejas |

---

## ¿Cuándo usar cada una?

### Usa Subquery Correlacionada cuando:
- Necesitas comparar cada fila contra un cálculo que depende de esa misma fila
- Estás verificando existencia con `EXISTS` o `NOT EXISTS`
- La lógica es naturalmente "para cada fila, calcula algo basado en esa fila"

### Usa Tabla Derivada cuando:
- Necesitas aplicar filtros sobre resultados agregados
- Quieres simplificar una consulta compleja dividiéndola en pasos
- Necesitas hacer JOIN con un resultado intermedio
- Quieres reutilizar un cálculo en múltiples partes de la consulta

---

## Alternativas modernas

En SQL moderno, muchas veces puedes reemplazar estas técnicas con:

| Técnica original | Alternativa moderna |
| :--- | :--- |
| Subquery correlacionada | Window Functions (`OVER()`) |
| Tabla derivada | CTEs (`WITH`) |

**Ejemplo: Reemplazando tabla derivada con CTE**

```sql
-- Con tabla derivada
SELECT vendedor, promedio_ventas
FROM (
    SELECT vendedor, AVG(cantidad) AS promedio_ventas
    FROM Ventas
    GROUP BY vendedor
) AS promedios
WHERE promedio_ventas > 10;

-- Con CTE (más legible)
WITH promedios AS (
    SELECT vendedor, AVG(cantidad) AS promedio_ventas
    FROM Ventas
    GROUP BY vendedor
)
SELECT vendedor, promedio_ventas
FROM promedios
WHERE promedio_ventas > 10;
```

---


### ¿Qué es una CTE (Common Table Expression)?

Una **CTE** (Common Table Expression) o **Expresión de Tabla Común** es un conjunto de resultados **temporal con nombre** que se define dentro de una consulta SQL. Se crea usando la cláusula `WITH` y puede ser referenciada como si fuera una tabla dentro de la consulta principal.

Piensa en una CTE como una **"tabla virtual temporal"** que existe solo durante la ejecución de esa consulta específica. Es una alternativa más legible y organizada a las subqueries complejas.

**Ventajas principales:**
- **Mejor legibilidad**: Divide consultas complejas en pasos lógicos
- **Reutilización**: Puedes referenciar la misma CTE múltiples veces en la consulta principal
- **Mantenibilidad**: Más fácil de modificar y depurar que subqueries anidadas
- **Recursividad**: Las CTEs pueden ser recursivas (útil para datos jerárquicos)

---

### Sintaxis Básica

```sql
WITH nombre_cte AS (
    SELECT columna1, columna2
    FROM tabla
    WHERE condicion
)
SELECT *
FROM nombre_cte;
```

**Sintaxis con múltiples CTEs:**
```sql
WITH 
    cte1 AS (
        SELECT ... FROM ...
    ),
    cte2 AS (
        SELECT ... FROM ...
    )
SELECT *
FROM cte1
JOIN cte2 ON cte1.columna = cte2.columna;
```

---

### Ejemplos Prácticos

Usaremos la tabla **`Ventas`**:

**Tabla `Ventas`**
| id_venta | producto  | cantidad | vendedor |
| :--- | :--- | :--- | :--- |
| 1 | Manzana | 10 | Ana |
| 2 | Banana | 5 | Luis |
| 3 | Manzana | 15 | Carlos |
| 4 | Naranja | 8 | Ana |
| 5 | Banana | 12 | María |
| 6 | Uva | 12 | Pedro |

#### Ejemplo 1: CTE básica
*Quiero ver solo las ventas donde la cantidad sea mayor al promedio general.*

**Con subquery (menos legible):**
```sql
SELECT *
FROM Ventas
WHERE cantidad > (
    SELECT AVG(cantidad) FROM Ventas
);
```

**Con CTE (más legible):**
```sql
WITH promedio_general AS (
    SELECT AVG(cantidad) AS promedio FROM Ventas
)
SELECT v.*
FROM Ventas v
CROSS JOIN promedio_general pg
WHERE v.cantidad > pg.promedio;
```

**Resultado:**
| id_venta | producto | cantidad | vendedor |
| :--- | :--- | :--- | :--- |
| 3 | Manzana | 15 | Carlos |
| 5 | Banana | 12 | María |
| 6 | Uva | 12 | Pedro |

#### Ejemplo 2: CTE con múltiples referencias
*Quiero comparar las ventas de cada vendedor contra el promedio de su propio grupo.*

```sql
WITH stats_vendedor AS (
    SELECT 
        vendedor,
        AVG(cantidad) AS promedio_vendedor,
        MAX(cantidad) AS max_vendedor
    FROM Ventas
    GROUP BY vendedor
)
SELECT 
    v.id_venta,
    v.producto,
    v.cantidad,
    v.vendedor,
    sv.promedio_vendedor,
    sv.max_vendedor,
    v.cantidad - sv.promedio_vendedor AS diferencia_promedio
FROM Ventas v
JOIN stats_vendedor sv ON v.vendedor = sv.vendedor;
```

**Resultado:**
| id_venta | producto | cantidad | vendedor | promedio_vendedor | max_vendedor | diferencia_promedio |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | Manzana | 10 | Ana | 9.00 | 10 | 1.00 |
| 4 | Naranja | 8 | Ana | 9.00 | 10 | -1.00 |
| 2 | Banana | 5 | Luis | 5.00 | 5 | 0.00 |
| 3 | Manzana | 15 | Carlos | 15.00 | 15 | 0.00 |
| 5 | Banana | 12 | María | 12.00 | 12 | 0.00 |
| 6 | Uva | 12 | Pedro | 12.00 | 12 | 0.00 |

*(Nota: La CTE `stats_vendedor` se calcula una vez y se reutiliza en el JOIN).*

#### Ejemplo 3: Múltiples CTEs encadenadas
*Quiero ver el ranking de productos por ventas totales, pero solo de aquellos que superen el promedio general.*

```sql
WITH 
    total_por_producto AS (
        SELECT 
            producto,
            SUM(cantidad) AS total_vendido
        FROM Ventas
        GROUP BY producto
    ),
    promedio_general AS (
        SELECT AVG(total_vendido) AS promedio FROM total_por_producto
    )
SELECT 
    tp.producto,
    tp.total_vendido,
    RANK() OVER (ORDER BY tp.total_vendido DESC) AS ranking
FROM total_por_producto tp
CROSS JOIN promedio_general pg
WHERE tp.total_vendido > pg.promedio;
```

**Paso a paso:**
1. `total_por_producto`: Calcula el total vendido por cada producto
2. `promedio_general`: Calcula el promedio de esos totales
3. Consulta principal: Filtra y rankea solo los productos que superan el promedio

**Resultado:**
| producto | total_vendido | ranking |
| :--- | :--- | :--- |
| Manzana | 25 | 1 |
| Banana | 17 | 2 |

*(Naranja con 8 unidades queda excluida porque está por debajo del promedio de 16.67).*

#### Ejemplo 4: CTE para eliminar duplicados
*Quiero eliminar las ventas duplicadas (mismo producto y vendedor), manteniendo solo la de mayor cantidad.*

```sql
WITH ventas_unicas AS (
    SELECT 
        id_venta,
        producto,
        vendedor,
        cantidad,
        ROW_NUMBER() OVER (
            PARTITION BY producto, vendedor 
            ORDER BY cantidad DESC
        ) AS rn
    FROM Ventas
)
DELETE FROM Ventas
WHERE id_venta IN (
    SELECT id_venta FROM ventas_unicas WHERE rn > 1
);
```

*(Nota: Esta CTE identifica qué filas son duplicadas y la consulta principal las elimina).*

---

### 💡 CTE vs Subquery: ¿Cuándo usar cada una?

| Situación | Mejor opción |
| :--- | :--- |
| Consulta simple de un solo nivel | **Subquery** |
| Necesitas reutilizar el mismo resultado múltiples veces | **CTE** |
| Consulta compleja con múltiples pasos lógicos | **CTE** |
| Necesitas datos jerárquicos o recursivos | **CTE recursiva** |
| Mejor legibilidad y mantenibilidad | **CTE** |
| Compatibilidad con bases de datos antiguas | **Subquery** |

---

### CTEs Recursivas (Bonus)

Las CTEs pueden ser **recursivas**, lo que significa que se referencian a sí mismas. Son útiles para datos jerárquicos (organigramas, árboles de categorías, etc.).

**Sintaxis:**
```sql
WITH RECURSIVE nombre_cte AS (
    -- Caso base
    SELECT ... FROM tabla WHERE condicion_inicial
    
    UNION ALL
    
    -- Caso recursivo
    SELECT ... FROM tabla JOIN nombre_cte ON ...
)
SELECT * FROM nombre_cte;
```

**Ejemplo: Organigrama de empleados**
```sql
WITH RECURSIVE organigrama AS (
    -- Caso base: Empleado sin jefe (CEO)
    SELECT id, nombre, jefe_id, 1 AS nivel
    FROM empleados
    WHERE jefe_id IS NULL
    
    UNION ALL
    
    -- Caso recursivo: Empleados que reportan a alguien
    SELECT e.id, e.nombre, e.jefe_id, o.nivel + 1
    FROM empleados e
    JOIN organigrama o ON e.jefe_id = o.id
)
SELECT * FROM organigrama;
```

---

### ⚠️ Consideraciones importantes

1. **Alcance**: Las CTEs solo existen durante la ejecución de la consulta. No se guardan en la base de datos.
2. **Rendimiento**: En la mayoría de casos, las CTEs tienen el mismo rendimiento que las subqueries equivalentes.
3. **Materialización**: Algunas bases de datos "materializan" las CTEs (las calculan una vez), otras las expanden como subqueries.
4. **Modificación**: Puedes usar CTEs en `INSERT`, `UPDATE`, y `DELETE` (como en el Ejemplo 4).

---

### Resumen visual

```
┌─────────────────────────────────────────┐
│  WITH nombre_cte AS (                   │
│      SELECT ... FROM ...                │
│  )                                      │
│  ┌─────────────────────────────────┐    │
│  │  CTE: Tabla temporal con nombre │    │
│  │  (existe solo en esta consulta) │    │
│  └─────────────────────────────────┘    │
│                                         │
│  SELECT * FROM nombre_cte;              │
│  (Consulta principal usa la CTE)        │
└─────────────────────────────────────────┘
```

### Funciones en SQL: Matemáticas, Texto, Fecha y Tiempo

SQL ofrece una amplia variedad de funciones integradas para manipular datos. Vamos a ver las más importantes organizadas por categoría.

---

## 1. Funciones Matemáticas

Se utilizan para realizar cálculos numéricos sobre los datos.

### Funciones más comunes

| Función | Descripción | Sintaxis |
| :--- | :--- | :--- |
| `ABS()` | Valor absoluto | `ABS(numero)` |
| `CEILING()` / `CEIL()` | Redondea hacia arriba | `CEILING(numero)` |
| `FLOOR()` | Redondea hacia abajo | `FLOOR(numero)` |
| `ROUND()` | Redondea a N decimales | `ROUND(numero, decimales)` |
| `POWER()` | Potencia | `POWER(base, exponente)` |
| `SQRT()` | Raíz cuadrada | `SQRT(numero)` |
| `MOD()` / `%` | Módulo (resto de división) | `MOD(a, b)` o `a % b` |
| `SIGN()` | Signo (-1, 0, 1) | `SIGN(numero)` |
| `RAND()` | Número aleatorio (0-1) | `RAND()` |

### Ejemplos Prácticos

**Tabla `Ventas`**
| id_venta | producto  | cantidad | precio_unitario |
| :--- | :--- | :--- | :--- |
| 1 | Manzana | 10 | 1.50 |
| 2 | Banana | 5 | -0.80 |
| 3 | Manzana | 15 | 1.55 |
| 4 | Naranja | 8 | 1.25 |
| 5 | Banana | 12 | 0.90 |

#### Ejemplo 1: Cálculos básicos
```sql
SELECT 
    producto,
    cantidad,
    precio_unitario,
    cantidad * precio_unitario AS total_bruto,
    ROUND(cantidad * precio_unitario, 2) AS total_redondeado,
    ABS(precio_unitario) AS precio_absoluto,
    CEILING(precio_unitario) AS precio_techo,
    FLOOR(precio_unitario) AS precio_piso
FROM Ventas;
```

**Resultado:**
| producto | cantidad | precio_unitario | total_bruto | total_redondeado | precio_absoluto | precio_techo | precio_piso |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| Manzana | 10 | 1.50 | 15.00 | 15.00 | 1.50 | 2 | 1 |
| Banana | 5 | -0.80 | -4.00 | -4.00 | 0.80 | 0 | -1 |
| Manzana | 15 | 1.55 | 23.25 | 23.25 | 1.55 | 2 | 1 |
| Naranja | 8 | 1.25 | 10.00 | 10.00 | 1.25 | 2 | 1 |
| Banana | 12 | 0.90 | 10.80 | 10.80 | 0.90 | 1 | 0 |

#### Ejemplo 2: Potencias y raíces
```sql
SELECT 
    cantidad,
    POWER(cantidad, 2) AS cantidad_al_cuadrado,
    SQRT(cantidad) AS raiz_cantidad,
    MOD(cantidad, 3) AS residuo_div3
FROM Ventas;
```

**Resultado:**
| cantidad | cantidad_al_cuadrado | raiz_cantidad | residuo_div3 |
| :--- | :--- | :--- | :--- |
| 10 | 100 | 3.16 | 1 |
| 5 | 25 | 2.24 | 2 |
| 15 | 225 | 3.87 | 0 |
| 8 | 64 | 2.83 | 2 |
| 12 | 144 | 3.46 | 0 |

---

## 2. Funciones de Texto (String)

Se utilizan para manipular cadenas de caracteres.

### Funciones más comunes

| Función | Descripción | Sintaxis |
| :--- | :--- | :--- |
| `CONCAT()` | Concatena cadenas | `CONCAT(str1, str2, ...)` |
| `UPPER()` / `UCASE()` | Convierte a mayúsculas | `UPPER(texto)` |
| `LOWER()` / `LCASE()` | Convierte a minúsculas | `LOWER(texto)` |
| `LEN()` / `LENGTH()` | Longitud de la cadena | `LEN(texto)` |
| `SUBSTRING()` | Extrae parte de la cadena | `SUBSTRING(texto, inicio, longitud)` |
| `LEFT()` | Extrae N caracteres desde la izquierda | `LEFT(texto, N)` |
| `RIGHT()` | Extrae N caracteres desde la derecha | `RIGHT(texto, N)` |
| `REPLACE()` | Reemplaza texto | `REPLACE(texto, buscar, reemplazar)` |
| `TRIM()` / `LTRIM()` / `RTRIM()` | Elimina espacios | `TRIM(texto)` |
| `CHARINDEX()` / `LOCATE()` | Busca posición de subcadena | `CHARINDEX(buscar, texto)` |
| `REVERSE()` | Invierte la cadena | `REVERSE(texto)` |

### Ejemplos Prácticos

**Tabla `Clientes`**
| id_cliente | nombre_completo | email | telefono |
| :--- | :--- | :--- | :--- |
| 1 | Ana García López | ana.garcia@email.com | 555-1234 |
| 2 | LUIS MARTINEZ | luis.m@email.com | 555 5678 |
| 3 | María Rodríguez | maria.r@email.com | (555) 9012 |

#### Ejemplo 1: Manipulación de texto
```sql
SELECT 
    nombre_completo,
    UPPER(nombre_completo) AS nombre_mayusculas,
    LOWER(nombre_completo) AS nombre_minusculas,
    LEN(nombre_completo) AS longitud,
    LEFT(nombre_completo, 5) AS primeros_5,
    RIGHT(nombre_completo, 5) AS ultimos_5,
    SUBSTRING(nombre_completo, 1, 4) AS subcadena
FROM Clientes;
```

**Resultado:**
| nombre_completo | nombre_mayusculas | nombre_minusculas | longitud | primeros_5 | ultimos_5 | subcadena |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| Ana García López | ANA GARCÍA LÓPEZ | ana garcía lópez | 16 | Ana G | ópez | Ana |
| LUIS MARTINEZ | LUIS MARTINEZ | luis martinez | 13 | LUIS | INEZ | LUIS |
| María Rodríguez | MARÍA RODRÍGUEZ | maría rodríguez | 15 | María | guez | Marí |

#### Ejemplo 2: Limpieza y formato de datos
```sql
SELECT 
    telefono,
    REPLACE(REPLACE(REPLACE(telefono, '-', ''), ' ', ''), '(', '') AS telefono_limpio,
    CONCAT('+52 ', REPLACE(telefono, '-', '')) AS telefono_formateado,
    CHARINDEX('@', email) AS posicion_arroba,
    SUBSTRING(email, 1, CHARINDEX('@', email) - 1) AS usuario_email
FROM Clientes;
```

**Resultado:**
| telefono | telefono_limpio | telefono_formateado | posicion_arroba | usuario_email |
| :--- | :--- | :--- | :--- | :--- |
| 555-1234 | 5551234 | +52 5551234 | 11 | ana.garcia |
| 555 5678 | 5555678 | +52 555 5678 | 9 | luis.m |
| (555) 9012 | 555)9012 | +52 (555) 9012 | 11 | maria.r |

#### Ejemplo 3: Concatenación y TRIM
```sql
SELECT 
    nombre_completo,
    TRIM(nombre_completo) AS nombre_sin_espacios,
    CONCAT(
        UPPER(LEFT(nombre_completo, 1)),
        LOWER(SUBSTRING(nombre_completo, 2, LEN(nombre_completo)))
    ) AS nombre_formateado
FROM Clientes;
```

---

## 3. Funciones de Fecha y Tiempo

Se utilizan para manipular fechas, horas y calcular diferencias temporales.

### Funciones más comunes

| Función | Descripción | Sintaxis |
| :--- | :--- | :--- |
| `GETDATE()` / `NOW()` | Fecha y hora actual | `GETDATE()` |
| `CURRENT_DATE` | Solo fecha actual | `CURRENT_DATE` |
| `CURRENT_TIME` | Solo hora actual | `CURRENT_TIME` |
| `DATEADD()` | Agrega intervalo a fecha | `DATEADD(intervalo, cantidad, fecha)` |
| `DATEDIFF()` | Diferencia entre dos fechas | `DATEDIFF(intervalo, fecha1, fecha2)` |
| `YEAR()` / `EXTRACT(YEAR FROM)` | Extrae año | `YEAR(fecha)` |
| `MONTH()` / `EXTRACT(MONTH FROM)` | Extrae mes | `MONTH(fecha)` |
| `DAY()` / `EXTRACT(DAY FROM)` | Extrae día | `DAY(fecha)` |
| `DATEPART()` | Extrae parte de fecha | `DATEPART(intervalo, fecha)` |
| `FORMAT()` | Formatea fecha | `FORMAT(fecha, formato)` |
| `DATEFROMPARTS()` | Crea fecha desde partes | `DATEFROMPARTS(año, mes, día)` |

**Intervalos comunes:** `YEAR`, `MONTH`, `DAY`, `HOUR`, `MINUTE`, `SECOND`

### Ejemplos Prácticos

**Tabla `Pedidos`**
| id_pedido | cliente | fecha_pedido | fecha_entrega |
| :--- | :--- | :--- | :--- |
| 1 | Ana | 2026-12-15 10:30:00 | 2026-12-18 14:00:00 |
| 2 | Luis | 2026-12-10 09:15:00 | 2026-12-12 16:30:00 |
| 3 | María | 2026-12-17 14:45:00 | NULL |
| 4 | Carlos | 2026-11-28 11:00:00 | 2026-12-05 10:00:00 |

#### Ejemplo 1: Información básica de fechas
```sql
SELECT 
    cliente,
    fecha_pedido,
    GETDATE() AS fecha_actual,
    YEAR(fecha_pedido) AS anio,
    MONTH(fecha_pedido) AS mes,
    DAY(fecha_pedido) AS dia,
    DATEPART(WEEKDAY, fecha_pedido) AS dia_semana,
    FORMAT(fecha_pedido, 'dd/MM/yyyy') AS fecha_formateada,
    FORMAT(fecha_pedido, 'HH:mm:ss') AS hora_formateada
FROM Pedidos;
```

**Resultado:**
| cliente | fecha_pedido | fecha_actual | anio | mes | dia | dia_semana | fecha_formateada | hora_formateada |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| Ana | 2026-12-15 10:30:00 | 2026-12-18 15:20:00 | 2026 | 12 | 15 | 3 | 15/12/2026 | 10:30:00 |
| Luis | 2026-12-10 09:15:00 | 2026-12-18 15:20:00 | 2026 | 12 | 10 | 5 | 10/12/2026 | 09:15:00 |
| María | 2026-12-17 14:45:00 | 2026-12-18 15:20:00 | 2026 | 12 | 17 | 2 | 17/12/2026 | 14:45:00 |
| Carlos | 2026-11-28 11:00:00 | 2026-12-18 15:20:00 | 2026 | 11 | 28 | 7 | 28/11/2026 | 11:00:00 |

#### Ejemplo 2: Cálculos de diferencias y manipulación
```sql
SELECT 
    cliente,
    fecha_pedido,
    fecha_entrega,
    DATEDIFF(DAY, fecha_pedido, fecha_entrega) AS dias_transcurridos,
    DATEDIFF(HOUR, fecha_pedido, fecha_entrega) AS horas_transcurridas,
    DATEADD(DAY, 7, fecha_pedido) AS fecha_mas_7_dias,
    DATEADD(MONTH, -1, fecha_pedido) AS fecha_menos_1_mes,
    CASE 
        WHEN fecha_entrega IS NULL THEN 'Pendiente'
        WHEN DATEDIFF(DAY, fecha_pedido, fecha_entrega) <= 3 THEN 'Rápido'
        ELSE 'Normal'
    END AS velocidad_entrega
FROM Pedidos;
```

**Resultado:**
| cliente | fecha_pedido | fecha_entrega | dias_transcurridos | horas_transcurridas | fecha_mas_7_dias | fecha_menos_1_mes | velocidad_entrega |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| Ana | 2026-12-15 10:30:00 | 2026-12-18 14:00:00 | 3 | 75 | 2026-12-22 10:30:00 | 2026-11-15 10:30:00 | Rápido |
| Luis | 2026-12-10 09:15:00 | 2026-12-12 16:30:00 | 2 | 55 | 2026-12-17 09:15:00 | 2026-11-10 09:15:00 | Rápido |
| María | 2026-12-17 14:45:00 | NULL | NULL | NULL | 2026-12-24 14:45:00 | 2026-11-17 14:45:00 | Pendiente |
| Carlos | 2026-11-28 11:00:00 | 2026-12-05 10:00:00 | 7 | 167 | 2026-12-05 11:00:00 | 2026-10-28 11:00:00 | Normal |

#### Ejemplo 3: Filtrar por rangos de fechas
```sql
-- Pedidos del mes actual
SELECT *
FROM Pedidos
WHERE MONTH(fecha_pedido) = MONTH(GETDATE())
  AND YEAR(fecha_pedido) = YEAR(GETDATE());

-- Pedidos de los últimos 7 días
SELECT *
FROM Pedidos
WHERE fecha_pedido >= DATEADD(DAY, -7, GETDATE());

-- Pedidos de un trimestre específico
SELECT *
FROM Pedidos
WHERE DATEPART(QUARTER, fecha_pedido) = 4
  AND YEAR(fecha_pedido) = 2026;
```

#### Ejemplo 4: Crear fechas desde componentes
```sql
SELECT 
    cliente,
    DATEFROMPARTS(YEAR(fecha_pedido), MONTH(fecha_pedido), 1) AS primer_dia_mes,
    EOMONTH(fecha_pedido) AS ultimo_dia_mes,
    CONCAT(
        YEAR(fecha_pedido), '-Q',
        DATEPART(QUARTER, fecha_pedido)
    ) AS trimestre
FROM Pedidos;
```

**Resultado:**
| cliente | primer_dia_mes | ultimo_dia_mes | trimestre |
| :--- | :--- | :--- | :--- |
| Ana | 2026-12-01 | 2026-12-31 | 2026-Q4 |
| Luis | 2026-12-01 | 2026-12-31 | 2026-Q4 |
| María | 2026-12-01 | 2026-12-31 | 2026-Q4 |
| Carlos | 2026-11-01 | 2026-11-30 | 2026-Q4 |

---

## 4. Combinando Funciones: Ejemplo Integrador

```sql
SELECT 
    cliente,
    fecha_pedido,
    -- Formato personalizado
    FORMAT(fecha_pedido, 'dddd, dd "de" MMMM "de" yyyy') AS fecha_larga,
    
    -- Cálculo de días desde el pedido
    DATEDIFF(DAY, fecha_pedido, GETDATE()) AS dias_desde_pedido,
    
    -- Categoría basada en antigüedad
    CASE 
        WHEN DATEDIFF(DAY, fecha_pedido, GETDATE()) <= 3 THEN 'Reciente'
        WHEN DATEDIFF(DAY, fecha_pedido, GETDATE()) <= 7 THEN 'Semanal'
        ELSE 'Antiguo'
    END AS categoria,
    
    -- Próxima fecha de revisión (30 días después)
    DATEADD(DAY, 30, fecha_pedido) AS proxima_revision,
    
    -- Día de la semana en texto
    DATENAME(WEEKDAY, fecha_pedido) AS nombre_dia_semana,
    
    -- Semana del año
    DATEPART(WEEK, fecha_pedido) AS semana_anio
    
FROM Pedidos;
```

---

## Resumen Visual

```
┌─────────────────────────────────────────────────────────────┐
│                    FUNCIONES SQL                             │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  📊 MATEMÁTICAS                                             │
│  ABS, ROUND, CEILING, FLOOR, POWER, SQRT, MOD              │
│  → Cálculos numéricos, redondeos, potencias                │
│                                                              │
│  📝 TEXTO                                                    │
│  CONCAT, UPPER, LOWER, LEN, SUBSTRING, REPLACE, TRIM       │
│  → Manipulación de cadenas, limpieza, formato              │
│                                                              │
│  📅 FECHA Y TIEMPO                                          │
│  GETDATE, DATEADD, DATEDIFF, YEAR, MONTH, DAY, FORMAT      │
│  → Manipulación de fechas, cálculos temporales             │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

---

## ⚠️ Consideraciones Importantes

1. **Compatibilidad entre motores**: Algunas funciones varían entre SQL Server, MySQL, PostgreSQL y Oracle. Por ejemplo:
   - SQL Server: `GETDATE()`, `LEN()`
   - MySQL: `NOW()`, `LENGTH()`
   - PostgreSQL: `CURRENT_DATE`, `LENGTH()`

2. **Rendimiento**: Usar funciones en columnas dentro de `WHERE` puede impedir el uso de índices. Ejemplo:
   ```sql
   -- ❌ Malo: No usa índice en fecha_pedido
   WHERE YEAR(fecha_pedido) = 2026
   
   -- ✅ Bueno: Usa índice
   WHERE fecha_pedido >= '2026-01-01' AND fecha_pedido < '2027-01-01'
   ```

3. **NULL**: La mayoría de funciones devuelven `NULL` si algún argumento es `NULL`. Usa `ISNULL()` o `COALESCE()` para manejar esto.

