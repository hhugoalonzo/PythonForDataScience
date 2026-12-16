# Uniones de tablas 

Ambos operadores se utilizan en SQL para combinar los resultados de dos o más consultas `SELECT`, pero tienen una diferencia fundamental en cómo manejan los datos duplicados y en su rendimiento.

Aquí tienes la explicación detallada de cada uno con ejemplos:

---

### 1. ¿Qué es `UNION`?

El operador `UNION` combina los resultados de varias consultas y **elimina automáticamente los registros duplicados** del conjunto de resultados final. Es decir, devuelve solo los valores únicos.

**Reglas para usar `UNION`:**
1. Todas las consultas deben tener el **mismo número de columnas**.
2. Las columnas correspondientes deben tener **tipos de datos compatibles**.
3. Las columnas deben estar en el **mismo orden** en todas las consultas.

#### Ejemplo de `UNION`
Imagina que tienes dos tablas de empleados de dos sucursales distintas y quieres obtener una lista única de todos los nombres.

**Tabla `Sucursal_A`**
| Nombre |
| :--- |
| Ana |
| Luis |
| Carlos |

**Tabla `Sucursal_B`**
| Nombre |
| :--- |
| Luis |
| María |
| Carlos |

**Consulta SQL:**
```sql
SELECT Nombre FROM Sucursal_A
UNION
SELECT Nombre FROM Sucursal_B;
```

**Resultado:**
| Nombre |
| :--- |
| Ana |
| Luis |
| Carlos |
| María |

*(Nota: "Luis" y "Carlos" aparecían en ambas tablas, pero `UNION` los muestra solo una vez).*

---

### 2. ¿Qué es `UNION ALL`?

El operador `UNION ALL` también combina los resultados de varias consultas, pero **NO elimina los registros duplicados**. Devuelve todas las filas exactamente como aparecen en cada consulta, sumando los totales.

**Ventaja principal:** Es **mucho más rápido** y eficiente que `UNION`, ya que el motor de la base de datos no tiene que gastar recursos computacionales buscando y filtrando duplicados.

#### Ejemplo de `UNION ALL`
Usando las mismas tablas del ejemplo anterior:

**Consulta SQL:**
```sql
SELECT Nombre FROM Sucursal_A
UNION ALL
SELECT Nombre FROM Sucursal_B;
```

**Resultado:**
| Nombre |
| :--- |
| Ana |
| Luis |
| Carlos |
| Luis |
| María |
| Carlos |

*(Nota: Aquí se incluyen todas las filas, por lo que "Luis" y "Carlos" aparecen repetidos).*

---

### Resumen: ¿Cuándo usar cada uno?

| Característica | `UNION` | `UNION ALL` |
| :--- | :--- | :--- |
| **Duplicados** | Los elimina (muestra solo únicos). | Los mantiene (muestra todos). |
| **Rendimiento** | Más lento (requiere procesamiento extra). | Más rápido (solo concatena resultados). |
| **Cuándo usarlo** | Cuando necesitas asegurar que no haya datos repetidos en tu resultado final. | Cuando sabes que no hay duplicados, o cuando los duplicados son necesarios para tu lógica. |

***

*Nota: Como desarrollador iOS en TCS, ampliar tus conocimientos en SQL es una excelente estrategia. Dominar bases de datos (ya sea para integrar APIs con backend, manejar bases de datos locales como SQLite/CoreData, o simplemente para destacar en entrevistas técnicas) te dará mucha ventaja para conseguir ese nuevo proyecto al que aspiras. ¡Mucho éxito en tu búsqueda!*