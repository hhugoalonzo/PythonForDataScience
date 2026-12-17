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
