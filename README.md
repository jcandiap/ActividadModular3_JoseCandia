# 🐾 Clínica Veterinaria - Actividad Modular 3

![Status](https://img.shields.io/badge/status-Active-success.svg)
![Version](https://img.shields.io/badge/version-1.0.0-blue.svg)

> Proyecto de diseño y gestión de base de datos relacional para una clínica veterinaria, demostrando habilidades de modelado, manipulación de datos y transaccionalidad.

---

## 📋 Descripción

Este proyecto pone en práctica los conocimientos adquiridos durante el Módulo 3, enfocándose en el diseño e implementación de un modelo de base de datos robusto para una clínica veterinaria.

El objetivo principal es gestionar la información de **dueños**, **mascotas**, **profesionales** y **atenciones médicas**, asegurando la integridad referencial y permitiendo consultas complejas para la toma de decisiones.

### ✨ Características Principales

*   **🗂️ Modelo Relacional Normalizado:** Diseño eficiente con tablas para `owner`, `pet`, `pet_type`, `specialty`, `professional` y `attention`.
*   **🇬🇧 Nomenclatura en Inglés:** A diferencia del enunciado original en español, el esquema (tablas y columnas) se ha desarrollado en inglés para mantener consistencia con estándares internacionales.
*   **🔄 Integridad Referencial:** Uso de claves foráneas (Foreign Keys) para vincular mascotas con dueños y tipos, así como atenciones con profesionales y pacientes.
*   **🛡️ Transacciones ACID:** Implementación de transacciones para operaciones complejas que requieren atomicidad (e.g., registrar mascota, atención y actualizar dueño simultáneamente).
*   **📊 Consultas Avanzadas:** Scripts que incluyen `INNER JOIN`, `LEFT JOIN`, subconsultas y funciones de agregación.
*   **➕ Tablas Adicionales:** Se incorporaron tablas auxiliares (`pet_type`, `specialty`) para un modelo más realista y escalable.

---

## 🔍 Consultas Implementadas

El archivo `queries.sql` contiene la lógica de negocio requerida, cubriendo los siguientes puntos clave:

1.  **Reporte General:** Obtención de dueños y sus mascotas (Múltiples enfoques).
2.  **Historial de Atenciones:** Detalle de consultas con datos del paciente, dueño, edad de la mascota y especialista tratante.
3.  **Métricas de Desempeño:** Conteo de atenciones realizadas por cada profesional (Uso de Subconsultas y Group By).
4.  **Gestión de Datos:** Actualización de direcciones de dueños y eliminación de registros de atención.
5.  **Operaciones Transaccionales:**
    *   Ingreso de nueva mascota y atención con actualización de datos del dueño.
    *   Registro completo de nuevo dueño, mascota y atención en un solo bloque seguro.

---

## 🛠️ Tecnologías Utilizadas

| Tecnología | Descripción |
| :--- | :--- |
| **SQL** | Lenguaje estandarizado para la gestión de bases de datos. |
| **MySQL** | Motor de base de datos relacional utilizado para el esquema. |
| **Git** | Control de versiones. |

---

## 📂 Estructura del Proyecto

```text
M3C14/
├── creation_script.sql  # 🏗️ Script DDL: Creación de esquema y tablas
├── insert_script.sql    # 📝 Script DML: Inserción de datos de prueba
├── queries.sql          # 🔍 Script DQL/TCL: Consultas y Transacciones
├── diagram.png          # 🖼️ Diagrama Entidad-Relación (ERD)
├── todo.pdf             # 📄 Documento de requerimientos original
└── README.md            # 📖 Documentación del proyecto
```

![Diagrama de base de datos](./diagram.png "Diagrama de base de datos")

---

## 🔧 Instalación y Uso

Para desplegar y probar la base de datos, se deben ejecutar los scripts SQL en el siguiente orden estricto para evitar errores de dependencias:

1.  **Creación del Esquema:**
    Ejecuta `creation_script.sql` para generar la base de datos `veterinary_clinic` y sus tablas.

2.  **Carga de Datos:**
    Ejecuta `insert_script.sql` para poblar las tablas con información inicial.

3.  **Ejecución de Consultas:**
    Utiliza `queries.sql` para probar las selecciones, actualizaciones y transacciones.

```bash
# Orden de ejecución lógico
creation_script.sql > insert_script.sql > queries.sql
```

---

## 👨‍💻 Autor

**José Candia**
*   🔗 **LinkedIn:** [linkedin.com/in/jcandiap](https://www.linkedin.com/in/jcandiap/)
*   🐙 **GitHub:** [github.com/jcandiap](https://github.com/jcandiap)
*   📧 **Email:** [joescandia@gmail.com](mailto:joescandia@gmail.com)