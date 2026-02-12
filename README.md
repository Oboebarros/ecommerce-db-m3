# Proyecto: Sistema de Base de Datos E-commerce 🛒

Este proyecto implementa una base de datos relacional para un MVP de comercio electrónico, cumpliendo con los estándares de integridad, consultas analíticas y control de inventario mediante transacciones.

## 📊 1. Modelo de Datos (Diagrama ER)
El diagrama entidad-relación define la estructura de tablas y sus conexiones.
![Diagrama ER](./docs/er.png)

## 🛠️ 2. Requisitos Técnicos Aplicados
- **RDBMS:** MySQL / PostgreSQL.
- **Integridad:** Uso de Claves Primarias (PK), Foráneas (FK) y restricciones `CHECK` para precios y stock.
- **Optimización:** Índices creados en campos de alta concurrencia (Nombres y Categorías).

## 📁 3. Estructura de Archivos
- `/sql/schema.sql`: Definición del DDL y esquema.
- `/sql/seed.sql`: Inserción de datos de prueba.
- `/sql/queries.sql`: Consultas de negocio y transacciones.
- `/docs/`: Documentación y evidencias gráficas.

## 📈 4. Evidencias de Ejecución (KPIs)
A continuación se detallan los resultados de las consultas solicitadas en la rúbrica:

### A. Stock Bajo (Umbral ≤ 5)
Permite identificar productos críticos para reposición.
> 

### B. Ticket Promedio
Cálculo del monto promedio por orden en el sistema.
> 

## 🔐 5. Transacción de Venta e Integridad
Se implementó una transacción para asegurar que la creación de una orden, su detalle y la actualización del stock ocurran de forma atómica.
* **Prueba de éxito:** El stock disminuyó correctamente tras procesar una orden.


## 🔗 6. Repositorio Público en GitHub
[PEGA AQUÍ EL LINK DE TU REPO CUANDO LO CREES]