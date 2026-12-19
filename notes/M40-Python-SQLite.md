# 📝 Python y SQLite y Ciencia de Datos

## 1. Introducción a SQLite

### ¿Qué es SQLite?
Es un motor de base de datos relacional (RDBMS) muy ligero.
*   **Sin servidor:** A diferencia de MySQL o PostgreSQL, SQLite no requiere un proceso servidor separado.
*   **Un solo archivo:** Toda la base de datos (tablas, índices, datos) se guarda en un único archivo en tu disco (ej. `mi_base.db`).
*   **Integrado en Python:** Python trae por defecto la librería `sqlite3`, por lo que **no necesitas instalar nada extra** para empezar a usarla.

---

## 2. Conectando Python con SQLite

Para interactuar con SQLite en Python, el flujo de trabajo siempre sigue estos 5 pasos fundamentales:

1.  **Importar** la librería.
2.  **Conectar** (o crear) la base de datos.
3.  **Crear un Cursor** (el objeto que ejecuta los comandos SQL).
4.  **Ejecutar** las queries (CREATE, INSERT, SELECT, etc.).
5.  **Confirmar (Commit)** los cambios y **Cerrar** la conexión.

### 💻 Ejemplo Práctico (Código)

```python
import sqlite3

# 1. Conectar a la base de datos (Si el archivo no existe, lo crea)
conn = sqlite3.connect('datos_ds.db')

# 2. Crear un objeto cursor
cursor = conn.cursor()

# 3. Crear una tabla (Ejecutar SQL)
cursor.execute('''
    CREATE TABLE IF NOT EXISTS proyectos (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre TEXT NOT NULL,
        area TEXT,
        horas_estimadas INTEGER
    )
''')

# 4. Insertar datos (Usa '?' para evitar inyecciones SQL - Buena práctica)
datos_nuevos = [
    ('Limpieza de Datos', 'Preprocesamiento', 40),
    ('Modelo Predictivo', 'Machine Learning', 120),
    ('Dashboard', 'Visualización', 60)
]
cursor.executemany('INSERT INTO proyectos (nombre, area, horas_estimadas) VALUES (?, ?, ?)', datos_nuevos)

# 5. Guardar (Commit) los cambios en la base de datos
conn.commit()

# 6. Consultar datos (SELECT)
cursor.execute('SELECT * FROM proyectos WHERE area = ?', ('Machine Learning',))
resultados = cursor.fetchall()

for fila in resultados:
    print(fila)

# 7. Cerrar el cursor y la conexión (¡Muy importante!)
cursor.close()
conn.close()
```

---

## 3. 🚀 El Puente a la Ciencia de Datos: Pandas + SQLite

En la vida real como Científico de Datos, rara vez usarás el cursor de `sqlite3` para manipular datos fila por fila. En su lugar, usarás **Pandas** para cargar la base de datos directamente en un *DataFrame* (una tabla en memoria) con una sola línea de código.

### Ejemplo con Pandas:

```python
import pandas as pd
import sqlite3

# Conectar a la base de datos
conn = sqlite3.connect('datos_ds.db')

# ¡Magia de Pandas! Leer una tabla SQL directamente a un DataFrame
query = "SELECT * FROM proyectos WHERE horas_estimadas > 50"
df_proyectos = pd.read_sql_query(query, conn)

# Ahora puedes usar todas las herramientas de Pandas
print(df_proyectos.head())
print(df_proyectos.describe()) # Estadísticas rápidas

# Cerrar la conexión cuando termines
conn.close()
```

---

### 💡 Tips para tu aprendizaje:
*   **Practica con datos reales:** Puedes descargar bases de datos en formato `.sqlite` o `.csv` de sitios como *Kaggle* y practicar cargándolas en Python.
*   **Jupyter Notebooks:** Usa Jupyter para estos ejercicios. Te permite ejecutar la conexión, ver el DataFrame y hacer gráficos de los datos paso a paso sin tener que correr todo el script desde cero.
*   **Gestión de errores:** En proyectos más grandes, envuelve tus conexiones a bases de datos en bloques `try...except...finally` para asegurar que la conexión se cierre incluso si el código falla.