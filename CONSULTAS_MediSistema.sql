USE centro_salud;

-- 1. **Número de pacientes atendidos por cada médico**
SELECT
m.id_medico,
m.num_colegiado,
m.nombre,
m.apellidos,
m.tipo_medico,
esp.nombre AS especialidad,
CONCAT(e.nombre, ' ', e.apellidos) AS supervisor
FROM medicos m
INNER JOIN especialidades esp ON m.id_especialidad = esp.id_especialidad
LEFT JOIN empleados e ON m.id_supervisor = e.id_empleado
WHERE m.activo = TRUE
ORDER BY m.apellidos, m.nombre;

-- 2. **Total de días de vacaciones planificadas y disfrutadas por cada empleado**
SELECT
id_empleado,
dni,
nombre,
apellidos,
tipo_empleado,
telefono,
fecha_alta
FROM empleados
WHERE activo = TRUE
ORDER BY tipo_empleado, apellidos, nombre;

-- 3. **Médicos con mayor cantidad de horas de consulta en la semana**
SELECT
p.id_paciente,
p.num_seguridad_social,
CONCAT(p.nombre, ' ', p.apellidos) AS paciente,
p.telefono AS telefono_paciente,
CONCAT(m.nombre, ' ', m.apellidos) AS medico_asignado,
m.tipo_medico,
esp.nombre AS especialidad
FROM pacientes p
INNER JOIN medicos m ON p.id_medico_asignado = m.id_medico
INNER JOIN especialidades esp ON m.id_especialidad = esp.id_especialidad
ORDER BY m.apellidos, p.apellidos;

-- 4. Médicos que se encuentran actualmente de vacaciones (disfrutando período vacacional hoy)
SELECT
m.id_medico,
m.nombre,
m.apellidos,
m.tipo_medico,
vm.fecha_inicio,
vm.fecha_fin,
DATEDIFF(vm.fecha_fin, vm.fecha_inicio) + 1 AS dias_totales
FROM medicos m
INNER JOIN vacaciones_medicos vm ON m.id_medico = vm.id_medico
WHERE CURDATE() BETWEEN vm.fecha_inicio AND vm.fecha_fin;


-- 5.  **Número de médicos que están actualmente en sustitución**
SELECT
e.id_empleado,
e.nombre,
e.apellidos,
e.tipo_empleado,
ve.fecha_inicio,
ve.fecha_fin,
DATEDIFF(ve.fecha_fin, ve.fecha_inicio) + 1 AS dias_totales
FROM empleados e
INNER JOIN vacaciones_empleados ve ON e.id_empleado = ve.id_empleado
WHERE CURDATE() BETWEEN ve.fecha_inicio AND ve.fecha_fin;

-- 6. Sustituciones activas en la fecha actual (médico sustituto y médico sustituido)
SELECT
s.id_sustitucion,
CONCAT(ms.nombre, ' ', ms.apellidos) AS medico_sustituto,
CONCAT(mt.nombre, ' ', mt.apellidos) AS medico_sustituido,
esp.nombre AS especialidad,
s.fecha_inicio,
s.fecha_fin,
s.motivo
FROM sustituciones s
INNER JOIN medicos ms ON s.id_medico_sustituto = ms.id_medico
INNER JOIN medicos mt ON s.id_medico_sustituido = mt.id_medico
INNER JOIN especialidades esp ON mt.id_especialidad = esp.id_especialidad
WHERE CURDATE() BETWEEN s.fecha_inicio AND s.fecha_fin;

-- 7.  **Médico con mayor cantidad de pacientes asignados**​
SELECT
m.id_medico,
CONCAT(m.nombre, ' ', m.apellidos) AS medico,
esp.nombre AS especialidad,
h.dia_semana,
h.hora_inicio,
h.hora_fin,
h.consultorio
FROM medicos m
INNER JOIN especialidades esp ON m.id_especialidad = esp.id_especialidad
INNER JOIN horarios_consulta h ON m.id_medico = h.id_medico
ORDER BY m.apellidos, FIELD(h.dia_semana, 'Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes', 'Sábado', 'Domingo'), h.hora_inicio;

-- 8 **Empleados con más de 10 días de vacaciones disfrutadas**
SELECT
m.id_medico,
m.nombre,
m.apellidos,
m.tipo_medico,
COALESCE(SUM(CASE WHEN vm.estado = 'Planificada' THEN DATEDIFF(vm.fecha_fin, vm.fecha_inicio) + 1 ELSE 0 END), 0) AS dias_planificados,
COALESCE(SUM(CASE WHEN vm.estado = 'Disfrutada' THEN DATEDIFF(vm.fecha_fin, vm.fecha_inicio) + 1 ELSE 0 END), 0) AS dias_disfrutados
FROM medicos m
LEFT JOIN vacaciones_medicos vm ON m.id_medico = vm.id_medico
GROUP BY m.id_medico, m.nombre, m.apellidos, m.tipo_medico
ORDER BY m.apellidos;

-- 