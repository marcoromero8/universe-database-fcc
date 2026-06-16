# Universe Database 

Este repositorio contiene el diseño e implementación de una base de datos relacional sobre el universo, desarrollada como proyecto para la certificación de **Relational Database** de [FreeCodeCamp](https://www.freecodecamp.org/).

El objetivo principal fue estructurar un modelo de datos sólido y aplicar conceptos fundamentales de SQL, asegurando la integridad y consistencia de la información mediante restricciones y relaciones bien definidas.

##  Tecnologías Utilizadas
* **PostgreSQL** (Motor de base de datos)
* **SQL** (Estructuración y consultas)
* **Linux / Bash** (Entorno de desarrollo)

##  Estructura de la Base de Datos

El esquema está compuesto por 5 tablas interconectadas que modelan elementos del cosmos, utilizando relaciones de uno a muchos (1:N), llaves primarias (`PRIMARY KEY`) y llaves foráneas (`FOREIGN KEY`):

1. **`galaxy`**: Registro de galaxias con datos específicos como su tipo y distancia aproximada.
2. **`star`**: Estrellas vinculadas a una galaxia específica.
3. **`planet`**: Planetas que orbitan alrededor de las estrellas registradas.
4. **`moon`**: Lunas asociadas a sus respectivos planetas.
5. **`constellation`**: Tabla adicional personalizada para registrar constelaciones y cumplir con la estructura requerida del proyecto.

### Características del Diseño:
* Uso de tipos de datos óptimos (`INT`, `NUMERIC`, `VARCHAR`, `TEXT`, `BOOLEAN`).
* Implementación de secuencias automáticas para los identificadores (`SERIAL`).
* Restricciones estrictas de integridad mediante atributos `NOT NULL` y `UNIQUE`.

---
Desarrollado por [Marco Romero](https://github.com/marcoromero8)
