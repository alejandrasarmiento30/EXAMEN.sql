# MediSistema — Base de Datos para Gestión de Centro de Salud

## 1. Descripción del Proyecto
**MediSistema** es una base de datos relacional desarrollada en **MySQL 8.0** para organizar y centralizar la información operativa de un centro de salud. El sistema permite administrar el personal médico (titulares, interinos y sustitutos), sus horarios semanales de consulta, los períodos de sustitución, el personal no médico (ATS, auxiliares de enfermería, celadores y administrativos), la asignación de pacientes y el control de vacaciones planificadas y disfrutadas.

---

## 2. Procedimiento y Decisiones de Diseño
El desarrollo del proyecto se realizó siguiendo las etapas de modelado lógico y físico:

1. **Identificación de entidades y normalización (hasta 3FN):** Se separaron los datos para evitar redundancia y mantener la integridad referencial en **9 tablas principales**.
2. **Catálogos independientes (`TIPO_MEDICO` y `ESPECIALIDAD`):** En lugar de repetir textos en cada registro de médico, se crearon tablas catálogo para clasificar el tipo de vinculación (`TITULAR`, `INTERINO`, `SUSTITUTO`) y la especialidad médica, facilitando las consultas agrupadas y evitando errores de escritura.
3. **Resolución de relación Muchos a Muchos (`MEDICO_EMPLEADO`):** Dado que un empleado puede apoyar o supervisar a varios médicos y un médico puede trabajar con distintos empleados en diferentes fechas o roles, se implementó la tabla intermedia `MEDICO_EMPLEADO` para conectar ambas entidades de forma limpia.
4. **Tabla única de vacaciones (`VACACION`):** Se unificó el control vacacional en una sola tabla con claves foráneas opcionales (`id_medico` e `id_empleado`) y el campo `estado_vacacion` (`PLANIFICADA`, `DISFRUTADA`, `CANCELADA`), permitiendo consultar tanto por grupo como de forma combinada entre médicos y empleados.
5. **Control de sustituciones y horarios (`SUSTITUCION` y `HORARIO_CONSULTA`):** Se modelaron las franjas diarias por médico con validación de horas (`hora_fin > hora_inicio`) y una autorrelación doble hacia `MEDICO` en `SUSTITUCION` para distinguir claramente al médico sustituido del médico sustituto, manejando `fecha_fin` en `NULL` cuando la sustitución sigue vigente.

---

## 3. Explicación del Diagrama Entidad-Relación (ER)
El diagrama representa visualmente la arquitectura relacional de **MediSistema**:
* **Núcleo médico:** La tabla `MEDICO` actúa como entidad central conectada mediante relaciones uno a muchos (`1:N`) con `TIPO_MEDICO`, `ESPECIALIDAD`, `HORARIO_CONSULTA` y `PACIENTE`.
* **Doble relación en sustituciones:** `SUSTITUCION` mantiene dos líneas hacia `MEDICO` porque cada registro involucra dos roles distintos dentro de la misma tabla (quien se ausenta y quien lo reemplaza).
* **Relación N:M con empleados:** `MEDICO` y `EMPLEADO` se vinculan a través de `MEDICO_EMPLEADO`, desglosando la cardinalidad muchos a muchos en dos relaciones `1:N`.
* **Exclusividad en vacaciones:** La tabla `VACACION` recibe relaciones desde `MEDICO` y `EMPLEADO` bajo una regla excluyente (`XOR`), donde cada período vacacional pertenece a un médico o a un empleado, nunca a ambos a la vez.

---

## 4. Estructura de la Base de Datos (9 Tablas)
* **`TIPO_MEDICO`**: Almacena las categorías de contratación del personal médico (`TITULAR`, `INTERINO`, `SUSTITUTO`) y su descripción.
* **`ESPECIALIDAD`**: Catálogo de áreas médicas del centro de salud (Medicina General, Pediatría, Cardiología, Dermatología).
* **`EMPLEADO`**: Registra al personal asistencial y administrativo no médico (`ATS`, `AUXILIAR_ENFERMERIA`, `CELADOR`, `ADMINISTRATIVO`), su turno y estado activo.
* **`MEDICO`**: Contiene los datos del personal médico, número de colegiado, fecha de alta y sus llaves foráneas hacia `TIPO_MEDICO` y `ESPECIALIDAD`.
* **`MEDICO_EMPLEADO`**: Tabla intermedia que gestiona la asignación, supervisión y apoyo operativo entre médicos y empleados.
* **`HORARIO_CONSULTA`**: Define los días de la semana (`LUNES` a `SABADO`) y franjas horarias (`hora_inicio` y `hora_fin`) de atención de cada médico.
* **`SUSTITUCION`**: Registra el historial y estado actual de los reemplazos médicos con fechas de inicio, fin y motivo.
* **`PACIENTE`**: Almacena la información básica de los pacientes, su número de seguridad social y el médico asignado (`id_medico_asignado`).
* **`VACACION`**: Centraliza las solicitudes de vacaciones de médicos y empleados, indicando fechas, cantidad de días y su estado (`PLANIFICADA`, `DISFRUTADA` o `CANCELADA`).

---

## 5. Contenido de los Documentos del Repositorio
Para mantener el proyecto ordenado, los scripts y entregables se dividieron según su función:

* **Script de Estructura (DDL):** Contiene la creación de la base de datos `MediSistema` y las 9 tablas con sus llaves primarias (`PRIMARY KEY`), llaves foráneas (`FOREIGN KEY`), restricciones de unicidad (`UNIQUE`) y validaciones (`CHECK`).
* **Script de Datos (DML):** Contiene las sentencias `INSERT` organizadas respetando el orden de dependencia referencial: primero tablas independientes (`TIPO_MEDICO`, `ESPECIALIDAD`, `EMPLEADO`), luego `MEDICO`, y finalmente las tablas dependientes (`MEDICO_EMPLEADO`, `HORARIO_CONSULTA`, `SUSTITUCION`, `PACIENTE`, `VACACION`). Los registros incluyen datos representativos de empleados, médicos y pacientes para validar todos los escenarios de consulta (médicos con más de 5 pacientes, sustituciones activas y vacaciones mayores a 20 días).
* **Script de Consultas (20 requerimientos):** Reúne las 20 consultas SQL solicitadas, organizadas en cuatro bloques funcionales:
  * *Gestión de pacientes:* Conteo por médico, médico con mayor carga, total por tipo de médico y desglose por especialidad.
  * *Horarios y carga laboral:* Cálculo de horas semanales, horas totales y promedio por médico y día de la semana, y cobertura horaria por especialidad.
  * *Sustituciones:* Sustituciones realizadas por médicos sustitutos, conteo y listado de sustituciones activas en la fecha actual (`CURDATE()`), sustituciones por tipo de médico y pacientes cubiertos en sustitución.
  * *Vacaciones y supervisión:* Días planificados y disfrutados por empleado y por categoría, filtros con `HAVING` para empleados con más de 10 días disfrutados, unión (`UNION ALL`) de médicos y empleados con más de 20 días planificados, y conteo de pacientes atendidos por médicos bajo la supervisión de cada empleado.
* **Diagrama Entidad-Relación:** Evidencia gráfica del modelo relacional con sus entidades, atributos, claves y cardinalidades.

---

## 6. Cómo Ejecutar el Proyecto en MySQL
1. Abrir **MySQL Workbench** y conectarse a la instancia local de MySQL Server.
2. Ejecutar primero el **archivo de creación de estructura (DDL)** para generar la base de datos `MediSistema` y sus 9 tablas.
3. Ejecutar en segundo lugar el **archivo de inserción de datos (DML)** para poblar las tablas con los registros de prueba sin conflictos de llaves foráneas.
4. Ejecutar el **archivo de consultas** (de forma completa o seleccionando cada consulta individualmente) para visualizar los reportes solicitados en la pestaña de resultados.
