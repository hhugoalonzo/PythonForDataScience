# Table of Contents

- [Table of Contents](#table-of-contents)
- [Agrupaciones y particionamiento de datos](#agrupaciones-y-particionamiento-de-datos)
    - [`GROUP BY`](#group-by)
    - [Sintaxis de `GROUP BY`](#sintaxis-de-group-by)
    - [Ejemplo Práctico](#ejemplo-práctico)
      - [Escenario 1: Agrupar y Sumar](#escenario-1-agrupar-y-sumar)
      - [Escenario 2: Agrupar y Contar](#escenario-2-agrupar-y-contar)
    - [💡 Concepto Clave Adicional: `WHERE` vs `HAVING`](#-concepto-clave-adicional-where-vs-having)
    - [¿Qué es `HAVING`?](#qué-es-having)
    - [Diferencia clave: `WHERE` vs `HAVING`](#diferencia-clave-where-vs-having)
    - [Sintaxis de `HAVING`](#sintaxis-de-having)
    - [Ejemplo Práctico](#ejemplo-práctico-1)
      - [Escenario 1: `HAVING` básico](#escenario-1-having-básico)
      - [Escenario 2: Combinando `WHERE` + `GROUP BY` + `HAVING`](#escenario-2-combinando-where--group-by--having)
    - [💡 Error común a evitar](#-error-común-a-evitar)
    - [¿Qué es `OVER()`?](#qué-es-over)
    - [Sintaxis de `OVER()`](#sintaxis-de-over)
    - [Funciones comunes que usan `OVER()`](#funciones-comunes-que-usan-over)
    - [Ejemplo Práctico](#ejemplo-práctico-2)
      - [Escenario 1: Numerar filas con `ROW_NUMBER()`](#escenario-1-numerar-filas-con-row_number)
      - [Escenario 2: `PARTITION BY` + `ORDER BY`](#escenario-2-partition-by--order-by)
      - [Escenario 3: Total acumulado (Running Total)](#escenario-3-total-acumulado-running-total)
    - [💡 Diferencia clave: `GROUP BY` vs `OVER()`](#-diferencia-clave-group-by-vs-over)
    - [Ejemplo combinando todo](#ejemplo-combinando-todo)
    - [¿Qué son `RANK()` y `DENSE_RANK()`?](#qué-son-rank-y-dense_rank)
    - [Sintaxis](#sintaxis)
    - [Ejemplo Práctico](#ejemplo-práctico-3)
      - [Comparación directa: `RANK()` vs `DENSE_RANK()`](#comparación-directa-rank-vs-dense_rank)
    - [¿Cuándo usar cada una?](#cuándo-usar-cada-una)
    - [Ejemplo con `PARTITION BY`](#ejemplo-con-partition-by)
    - [Resumen visual de las 3 funciones de ranking](#resumen-visual-de-las-3-funciones-de-ranking)


# Agrupaciones y particionamiento de datos 

### `GROUP BY`

La cláusula `GROUP BY` en SQL se utiliza para **agrupar filas que tienen los mismos valores** en un conjunto de resultados. 

Se utiliza casi siempre en combinación con **funciones de agregación** (como `COUNT()`, `SUM()`, `AVG()`, `MAX()`, `MIN()`) para realizar cálculos sobre cada grupo de datos. En resumen: te permite resumir o agregar datos para obtener información más significativa (por ejemplo, en lugar de ver 100 ventas individuales, ver el total de ventas por cada producto).

---

### Sintaxis de `GROUP BY`

La estructura básica es la siguiente:

```sql
SELECT columna1, funcion_agregada(columna2)
FROM nombre_de_la_tabla
WHERE condicion_opcional
GROUP BY columna1;
```

**Regla de oro:** Cualquier columna que aparezca en el `SELECT` (que no esté dentro de una función de agregación) **debe** estar obligatoriamente incluida en la cláusula `GROUP BY`.

---

### Ejemplo Práctico

Imagina que tienes una tabla llamada **`Ventas`** que registra las transacciones de una tienda.

**Tabla `Ventas`**
| id_venta | producto  | cantidad | vendedor |
| :--- | :--- | :--- | :--- |
| 1 | Manzana | 10 | Ana |
| 2 | Banana | 5 | Luis |
| 3 | Manzana | 15 | Carlos |
| 4 | Naranja | 8 | Ana |
| 5 | Banana | 12 | María |

#### Escenario 1: Agrupar y Sumar
Quieres saber **cuántas unidades en total se han vendido de cada producto**.

**Consulta SQL:**
```sql
SELECT producto, SUM(cantidad) AS total_vendido
FROM Ventas
GROUP BY producto;
```

**Resultado:**
| producto | total_vendido |
| :--- | :--- |
| Manzana | 25 | *(10 + 15)*
| Banana | 17 | *(5 + 12)*
| Naranja | 8 | *(8)*

*(Nota: SQL agrupó todas las filas de "Manzana", sumó sus cantidades y devolvió un solo registro).*

#### Escenario 2: Agrupar y Contar
Quieres saber **cuántas transacciones (ventas) hizo cada vendedor**.

**Consulta SQL:**
```sql
SELECT vendedor, COUNT(id_venta) AS total_transacciones
FROM Ventas
GROUP BY vendedor;
```

**Resultado:**
| vendedor | total_transacciones |
| :--- | :--- |
| Ana | 2 |
| Luis | 1 |
| Carlos | 1 |
| María | 1 |

---

### 💡 Concepto Clave Adicional: `WHERE` vs `HAVING`

Cuando aprendes `GROUP BY`, es fundamental entender la diferencia entre filtrar antes de agrupar y filtrar después de agrupar:

*   **`WHERE`**: Filtra filas **antes** de que se agrupen. (No puede usar funciones de agregación).
*   **`HAVING`**: Filtra grupos **después** de que se hayan agrupado. (Se usa para filtrar basándose en el resultado de una función de agregación).

**Ejemplo usando `HAVING`:**
*Quiero ver los productos, pero solo aquellos cuyo total vendido sea mayor a 10.*

```sql
SELECT producto, SUM(cantidad) AS total_vendido
FROM Ventas
GROUP BY producto
HAVING SUM(cantidad) > 10;
```
*(Esto devolvería solo Manzana (25) y Banana (17), excluyendo a Naranja (8)).*

### ¿Qué es `HAVING`?

La cláusula `HAVING` en SQL se utiliza para **filtrar grupos de registros** después de que se haya aplicado la cláusula `GROUP BY`. 

Mientras que `WHERE` filtra filas individuales **antes** de que se agrupen, `HAVING` filtra los grupos **después** de que se hayan creado y de que se hayan calculado las funciones de agregación (`SUM()`, `COUNT()`, `AVG()`, etc.).

**Regla fundamental:** `HAVING` es la **única** cláusula que puede filtrar basándose en el resultado de una función de agregación.

---

### Diferencia clave: `WHERE` vs `HAVING`

| Característica | `WHERE` | `HAVING` |
| :--- | :--- | :--- |
| **¿Cuándo se ejecuta?** | Antes del `GROUP BY` | Después del `GROUP BY` |
| **¿Qué filtra?** | Filas individuales | Grupos de filas |
| **¿Puede usar funciones de agregación?** | ❌ No | ✅ Sí |
| **¿Requiere `GROUP BY`?** | No | Generalmente sí |

---

### Sintaxis de `HAVING`

```sql
SELECT columna1, funcion_agregada(columna2)
FROM nombre_de_la_tabla
WHERE condicion_de_filas
GROUP BY columna1
HAVING condicion_de_grupos;
```

**Orden de ejecución en SQL** (muy importante entenderlo):
1. `FROM` → Se selecciona la tabla
2. `WHERE` → Se filtran las filas
3. `GROUP BY` → Se agrupan las filas
4. `HAVING` → Se filtran los grupos
5. `SELECT` → Se seleccionan las columnas a mostrar
6. `ORDER BY` → Se ordena el resultado final

---

### Ejemplo Práctico

Usando la misma tabla **`Ventas`** del ejemplo anterior:

**Tabla `Ventas`**
| id_venta | producto  | cantidad | vendedor |
| :--- | :--- | :--- | :--- |
| 1 | Manzana | 10 | Ana |
| 2 | Banana | 5 | Luis |
| 3 | Manzana | 15 | Carlos |
| 4 | Naranja | 8 | Ana |
| 5 | Banana | 12 | María |

#### Escenario 1: `HAVING` básico
*Quiero ver los productos cuyo total vendido sea mayor a 10.*

```sql
SELECT producto, SUM(cantidad) AS total_vendido
FROM Ventas
GROUP BY producto
HAVING SUM(cantidad) > 10;
```

**Resultado:**
| producto | total_vendido |
| :--- | :--- |
| Manzana | 25 |
| Banana | 17 |

*(Naranja con 8 unidades queda excluida porque no cumple la condición del `HAVING`).*

#### Escenario 2: Combinando `WHERE` + `GROUP BY` + `HAVING`
*Quiero saber el total vendido por cada vendedor, pero **solo** de las ventas donde la cantidad sea mayor a 5, y **solo** mostrar los vendedores cuyo total supere las 10 unidades.*

```sql
SELECT vendedor, SUM(cantidad) AS total_vendido
FROM Ventas
WHERE cantidad > 5
GROUP BY vendedor
HAVING SUM(cantidad) > 10;
```

**Paso a paso de lo que hace SQL:**

1. **`WHERE cantidad > 5`** → Filtra las filas primero. Quedan:
   - Manzana 10 (Ana) ✅
   - Manzana 15 (Carlos) ✅
   - Naranja 8 (Ana) ✅
   - Banana 12 (María) ✅
   - *(Banana 5 de Luis se elimina)*

2. **`GROUP BY vendedor`** → Agrupa por vendedor:
   - Ana: 10 + 8 = 18
   - Carlos: 15
   - María: 12

3. **`HAVING SUM(cantidad) > 10`** → Filtra los grupos:
   - Todos cumplen (18, 15, 12 son mayores a 10)

**Resultado final:**
| vendedor | total_vendido |
| :--- | :--- |
| Ana | 18 |
| Carlos | 15 |
| María | 12 |

*(Luis no aparece porque su única venta fue de 5 unidades y fue eliminada por el `WHERE`).*

---

### 💡 Error común a evitar

Muchos principiantes intentan esto:

```sql
-- ❌ INCORRECTO: WHERE no puede usar funciones de agregación
SELECT vendedor, SUM(cantidad)
FROM Ventas
WHERE SUM(cantidad) > 10
GROUP BY vendedor;
```

Esto **genera un error** en SQL. Para filtrar por el resultado de una función de agregación, **siempre** debes usar `HAVING`.


### ¿Qué es `OVER()`?

La cláusula `OVER()` define lo que se conoce como **"Window Function"** (Función de Ventana) en SQL. Permite realizar cálculos sobre un **conjunto de filas relacionadas con la fila actual**, pero **sin colapsar los resultados** como hace `GROUP BY`.

En otras palabras: te permite agregar información calculada (como totales, promedios, rankings o números de fila) **manteniendo cada fila original** en el resultado. Es extremadamente útil para análisis como rankings, totales acumulados o promedios móviles.

---

### Sintaxis de `OVER()`

```sql
funcion() OVER (
    [PARTITION BY columna1, columna2, ...]
    [ORDER BY columna3, columna4, ...]
    [frame_clause]  -- Opcional: ROWS/RANGE BETWEEN ...
)
```

**Componentes principales:**

| Componente | Descripción |
| :--- | :--- |
| **`PARTITION BY`** | Divide los datos en "particiones" o grupos. La función se aplica de forma independiente a cada partición. (Similar al `GROUP BY`, pero sin colapsar filas). |
| **`ORDER BY`** | Define el orden de las filas dentro de cada partición. Es crucial para funciones como `ROW_NUMBER()`, `RANK()` o totales acumulados. |
| **`frame_clause`** | (Opcional) Define una "ventana" específica de filas alrededor de la fila actual (ej. las últimas 3 filas). |

---

### Funciones comunes que usan `OVER()`

- **Funciones de ranking:** `ROW_NUMBER()`, `RANK()`, `DENSE_RANK()`, `NTILE()`
- **Funciones de agregación:** `SUM()`, `AVG()`, `COUNT()`, `MAX()`, `MIN()`
- **Funciones de valor:** `LAG()`, `LEAD()`, `FIRST_VALUE()`, `LAST_VALUE()`

---

### Ejemplo Práctico

Usaremos la tabla **`Ventas`** de los ejemplos anteriores:

**Tabla `Ventas`**
| id_venta | producto  | cantidad | vendedor |
| :--- | :--- | :--- | :--- |
| 1 | Manzana | 10 | Ana |
| 2 | Banana | 5 | Luis |
| 3 | Manzana | 15 | Carlos |
| 4 | Naranja | 8 | Ana |
| 5 | Banana | 12 | María |

#### Escenario 1: Numerar filas con `ROW_NUMBER()`
*Quiero asignar un número único a cada venta, ordenado por cantidad de mayor a menor.*

```sql
SELECT 
    id_venta,
    producto,
    cantidad,
    vendedor,
    ROW_NUMBER() OVER (ORDER BY cantidad DESC) AS posicion
FROM Ventas;
```

**Resultado:**
| id_venta | producto | cantidad | vendedor | posicion |
| :--- | :--- | :--- | :--- | :--- |
| 3 | Manzana | 15 | Carlos | 1 |
| 5 | Banana | 12 | María | 2 |
| 1 | Manzana | 10 | Ana | 3 |
| 4 | Naranja | 8 | Ana | 4 |
| 2 | Banana | 5 | Luis | 5 |

*(Nota: Cada fila se mantiene, pero se agrega la columna `posicion` con el ranking).*

#### Escenario 2: `PARTITION BY` + `ORDER BY`
*Quiero rankear las ventas **dentro de cada vendedor**, ordenadas por cantidad.*

```sql
SELECT 
    id_venta,
    producto,
    cantidad,
    vendedor,
    RANK() OVER (PARTITION BY vendedor ORDER BY cantidad DESC) AS ranking_vendedor
FROM Ventas;
```

**Resultado:**
| id_venta | producto | cantidad | vendedor | ranking_vendedor |
| :--- | :--- | :--- | :--- | :--- |
| 1 | Manzana | 10 | Ana | 1 |
| 4 | Naranja | 8 | Ana | 2 |
| 2 | Banana | 5 | Luis | 1 |
| 3 | Manzana | 15 | Carlos | 1 |
| 5 | Banana | 12 | María | 1 |

*(Nota: Ana tiene 2 ventas, por eso tiene ranking 1 y 2. Los demás vendedores tienen solo 1 venta, así que todos son ranking 1 dentro de su grupo).*

#### Escenario 3: Total acumulado (Running Total)
*Quiero ver el total acumulado de cantidades, ordenado por `id_venta`.*

```sql
SELECT 
    id_venta,
    producto,
    cantidad,
    SUM(cantidad) OVER (ORDER BY id_venta) AS total_acumulado
FROM Ventas;
```

**Resultado:**
| id_venta | producto | cantidad | total_acumulado |
| :--- | :--- | :--- | :--- |
| 1 | Manzana | 10 | 10 | *(10)*
| 2 | Banana | 5 | 15 | *(10 + 5)*
| 3 | Manzana | 15 | 30 | *(15 + 15)*
| 4 | Naranja | 8 | 38 | *(30 + 8)*
| 5 | Banana | 12 | 50 | *(38 + 12)*

---

### 💡 Diferencia clave: `GROUP BY` vs `OVER()`

| Característica | `GROUP BY` | `OVER()` (Window Function) |
| :--- | :--- | :--- |
| **¿Colapsa las filas?** | ✅ Sí (devuelve una fila por grupo) | ❌ No (mantiene todas las filas) |
| **Detalle del dato** | Pierdes el detalle individual | Conservas el detalle + el agregado |
| **Uso típico** | Reportes resumidos | Rankings, totales acumulados, comparaciones fila a fila |

---

### Ejemplo combinando todo
*Quiero ver cada venta, el total general de todas las ventas, y el total vendido por cada vendedor, todo en la misma consulta.*

```sql
SELECT 
    id_venta,
    producto,
    cantidad,
    vendedor,
    SUM(cantidad) OVER () AS total_general,
    SUM(cantidad) OVER (PARTITION BY vendedor) AS total_por_vendedor
FROM Ventas;
```

**Resultado:**
| id_venta | producto | cantidad | vendedor | total_general | total_por_vendedor |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | Manzana | 10 | Ana | 50 | 18 |
| 4 | Naranja | 8 | Ana | 50 | 18 |
| 2 | Banana | 5 | Luis | 50 | 5 |
| 3 | Manzana | 15 | Carlos | 50 | 15 |
| 5 | Banana | 12 | María | 50 | 12 |

*(Nota: `total_general` es 50 en todas las filas porque `OVER ()` sin PARTITION BY toma toda la tabla. `total_por_vendedor` muestra la suma agrupada por vendedor, pero sin colapsar las filas).*

### ¿Qué son `RANK()` y `DENSE_RANK()`?

Ambas son **funciones de ventana (Window Functions)** que asignan un "ranking" o número de posición a cada fila dentro de un conjunto de datos. La diferencia fundamental está en **cómo manejan los empates** (cuando dos o más filas tienen el mismo valor).

| Función | Comportamiento con empates |
| :--- | :--- |
| **`RANK()`** | Asigna el mismo número a los empates, pero **salta** los siguientes números. |
| **`DENSE_RANK()`** | Asigna el mismo número a los empates, pero **NO salta** los siguientes números. |

---

### Sintaxis

```sql
RANK() OVER (
    [PARTITION BY columna1]
    ORDER BY columna2 [ASC|DESC]
)

DENSE_RANK() OVER (
    [PARTITION BY columna1]
    ORDER BY columna2 [ASC|DESC]
)
```

Ambas tienen exactamente la misma sintaxis. La única diferencia es el nombre de la función.

---

### Ejemplo Práctico

Para ver claramente la diferencia, vamos a usar una tabla con **valores repetidos** (empates).

**Tabla `Ventas`**
| id_venta | producto  | cantidad | vendedor |
| :--- | :--- | :--- | :--- |
| 1 | Manzana | 10 | Ana |
| 2 | Banana | 5 | Luis |
| 3 | Manzana | 15 | Carlos |
| 4 | Naranja | 8 | Ana |
| 5 | Banana | 12 | María |
| 6 | Uva | 12 | Pedro |
| 7 | Pera | 10 | Sofía |

*(Nota: Ahora tenemos empates: María y Pedro vendieron 12, Ana y Sofía vendieron 10).*

#### Comparación directa: `RANK()` vs `DENSE_RANK()`

```sql
SELECT 
    id_venta,
    producto,
    cantidad,
    vendedor,
    RANK() OVER (ORDER BY cantidad DESC) AS ranking_rank,
    DENSE_RANK() OVER (ORDER BY cantidad DESC) AS ranking_dense
FROM Ventas;
```

**Resultado:**
| id_venta | producto | cantidad | vendedor | ranking_rank | ranking_dense |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 3 | Manzana | 15 | Carlos | **1** | **1** |
| 5 | Banana | 12 | María | **2** | **2** |
| 6 | Uva | 12 | Pedro | **2** | **2** |
| 1 | Manzana | 10 | Ana | **4** | **3** |
| 7 | Pera | 10 | Sofía | **4** | **3** |
| 4 | Naranja | 8 | Ana | **6** | **4** |
| 2 | Banana | 5 | Luis | **7** | **5** |

**Observa la diferencia:**

- **`RANK()`**: Después del empate en la posición 2 (María y Pedro), **salta** al 4. Luego del empate en el 4 (Ana y Sofía), **salta** al 6. La secuencia es: 1, 2, 2, 4, 4, 6, 7.
- **`DENSE_RANK()`**: Después del empate en la posición 2, **continúa** con el 3. Después del empate en el 3, **continúa** con el 4. La secuencia es: 1, 2, 2, 3, 3, 4, 5.

---

### ¿Cuándo usar cada una?

| Escenario | Función recomendada |
| :--- | :--- |
| Competencias donde el "puesto" importa (ej. 1er lugar, 2do lugar, no hay 3er lugar si hubo empate en 2do) | `RANK()` |
| Cuando necesitas rankings consecutivos sin saltos (ej. para paginación o análisis secuencial) | `DENSE_RANK()` |
| Cuando necesitas identificar filas únicas sin ambigüedad | `ROW_NUMBER()` (no tiene empates) |

---

### Ejemplo con `PARTITION BY`

*Quiero rankear las ventas **dentro de cada vendedor**, ordenadas por cantidad.*

```sql
SELECT 
    id_venta,
    producto,
    cantidad,
    vendedor,
    RANK() OVER (PARTITION BY vendedor ORDER BY cantidad DESC) AS rank_vendedor,
    DENSE_RANK() OVER (PARTITION BY vendedor ORDER BY cantidad DESC) AS dense_rank_vendedor
FROM Ventas;
```

**Resultado:**
| id_venta | producto | cantidad | vendedor | rank_vendedor | dense_rank_vendedor |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | Manzana | 10 | Ana | 1 | 1 |
| 4 | Naranja | 8 | Ana | 2 | 2 |
| 2 | Banana | 5 | Luis | 1 | 1 |
| 3 | Manzana | 15 | Carlos | 1 | 1 |
| 5 | Banana | 12 | María | 1 | 1 |
| 6 | Uva | 12 | Pedro | 1 | 1 |
| 7 | Pera | 10 | Sofía | 1 | 1 |

*(Nota: Como cada vendedor tiene cantidades únicas dentro de su grupo, no hay empates y ambas funciones dan el mismo resultado).*

---

### Resumen visual de las 3 funciones de ranking

Para que tengas el panorama completo, aquí están las tres funciones de ranking más comunes:

| Función | Comportamiento | Ejemplo con datos [15, 12, 12, 10, 10, 8] |
| :--- | :--- | :--- |
| **`ROW_NUMBER()`** | Números únicos, sin empates | 1, 2, 3, 4, 5, 6 |
| **`RANK()`** | Empates con mismo número, **salta** siguientes | 1, 2, 2, 4, 4, 6 |
| **`DENSE_RANK()`** | Empates con mismo número, **no salta** | 1, 2, 2, 3, 3, 4 |

---

*Nota para tu perfil: Estas funciones son fundamentales en Ciencia de Datos para análisis competitivos, segmentación de clientes (ej. "Top 10% de clientes por ventas"), y detección de patrones. Dominar `RANK()` y `DENSE_RANK()` te permitirá crear análisis más sofisticados directamente en SQL, optimizando el procesamiento de datos. Este tipo de habilidades son muy valoradas en roles de Data Science y te diferencian en el mercado laboral. ¡Sigue construyendo estas bases técnicas, te están preparando muy bien para tu transición!* 📊