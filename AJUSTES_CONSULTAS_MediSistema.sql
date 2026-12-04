USE MediSistema;

-- 1. Número de pacientes atendidos por cada médico
SELECT 
    m.id_medico,
    m.nombre,
    m.apellidos,
    COUNT(p.id_paciente) AS total_pacientes
FROM MEDICO m
LEFT JOIN PACIENTE p ON m.id_medico = p.id_medico_asignado
GROUP BY m.id_medico, m.nombre, m.apellidos
ORDER BY total_pacientes DESC;

-- 2. Total de días de vacaciones planificadas y disfrutadas por cada empleado

SELECT 
    e.id_empleado,
    e.nombre,
    e.apellidos,
    e.categoria_empleado,
    COALESCE(SUM(CASE WHEN v.estado_vacacion = 'PLANIFICADA' THEN v.dias_solicitados ELSE 0 END), 0) AS dias_planificados,
    COALESCE(SUM(CASE WHEN v.estado_vacacion = 'DISFRUTADA' THEN v.dias_solicitados ELSE 0 END), 0) AS dias_disfrutados
FROM EMPLEADO e
LEFT JOIN VACACION v ON e.id_empleado = v.id_empleado
GROUP BY e.id_empleado, e.nombre, e.apellidos, e.categoria_empleado
ORDER BY e.apellidos;

-- 3. Médicos con mayor cantidad de horas de consulta en la semana
SELECT 
    m.id_medico,
    m.nombre,
    m.apellidos,
    ROUND(COALESCE(SUM(TIMESTAMPDIFF(MINUTE, h.hora_inicio, h.hora_fin)) / 60.0, 0), 2) AS total_horas_semana
FROM MEDICO m
LEFT JOIN HORARIO_CONSULTA h ON m.id_medico = h.id_medico
GROUP BY m.id_medico, m.nombre, m.apellidos
ORDER BY total_horas_semana DESC;

-- 4. Número de sustituciones realizadas por cada médico sustituto
SELECT 
    m.id_medico,
    m.nombre,
    m.apellidos,
    COUNT(s.id_sustitucion) AS total_sustituciones
FROM MEDICO m
INNER JOIN TIPO_MEDICO tm ON m.id_tipo_medico = tm.id_tipo_medico
LEFT JOIN SUSTITUCION s ON m.id_medico = s.id_medico_sustituto
WHERE tm.nombre = 'SUSTITUTO'
GROUP BY m.id_medico, m.nombre, m.apellidos
ORDER BY total_sustituciones DESC;

-- 5. Número de médicos que están actualmente en sustitución
SELECT 
    COUNT(DISTINCT id_medico_sustituido) AS medicos_actualmente_sustituidos
FROM SUSTITUCION
WHERE fecha_inicio <= CURDATE()
  AND (fecha_fin IS NULL OR fecha_fin >= CURDATE());

-- 6. Horas totales de consulta por médico por día de la semana
SELECT 
    m.id_medico,
    m.nombre,
    m.apellidos,
    h.dia_semana,
    ROUND(SUM(TIMESTAMPDIFF(MINUTE, h.hora_inicio, h.hora_fin)) / 60.0, 2) AS horas_totales
FROM MEDICO m
INNER JOIN HORARIO_CONSULTA h ON m.id_medico = h.id_medico
GROUP BY m.id_medico, m.nombre, m.apellidos, h.dia_semana
ORDER BY m.apellidos, FIELD(h.dia_semana, 'LUNES', 'MARTES', 'MIERCOLES', 'JUEVES', 'VIERNES', 'SABADO');

-- 7. Médico con mayor cantidad de pacientes asignados
SELECT 
    m.id_medico,
    m.nombre,
    m.apellidos,
    COUNT(p.id_paciente) AS total_pacientes
FROM MEDICO m
INNER JOIN PACIENTE p ON m.id_medico = p.id_medico_asignado
GROUP BY m.id_medico, m.nombre, m.apellidos
ORDER BY total_pacientes DESC
LIMIT 1;

-- 8. Empleados con más de 10 días de vacaciones disfrutadas
SELECT 
    e.id_empleado,
    e.nombre,
    e.apellidos,
    e.categoria_empleado,
    SUM(v.dias_solicitados) AS total_dias_disfrutados
FROM EMPLEADO e
INNER JOIN VACACION v ON e.id_empleado = v.id_empleado
WHERE v.estado_vacacion = 'DISFRUTADA'
GROUP BY e.id_empleado, e.nombre, e.apellidos, e.categoria_empleado
HAVING SUM(v.dias_solicitados) > 10
ORDER BY total_dias_disfrutados DESC;

-- 9. Médicos que actualmente están realizando una sustitución
SELECT DISTINCT
    m.id_medico,
    m.num_colegiado,
    m.nombre,
    m.apellidos,
    s.fecha_inicio,
    s.fecha_fin
FROM MEDICO m
INNER JOIN SUSTITUCION s ON m.id_medico = s.id_medico_sustituto
WHERE s.fecha_inicio <= CURDATE()
  AND (s.fecha_fin IS NULL OR s.fecha_fin >= CURDATE());


-- 10. Promedio de horas de consulta por médico por día de la semana
SELECT 
    m.id_medico,
    m.nombre,
    m.apellidos,
    h.dia_semana,
    ROUND(AVG(TIMESTAMPDIFF(MINUTE, h.hora_inicio, h.hora_fin)) / 60.0, 2) AS promedio_horas
FROM MEDICO m
INNER JOIN HORARIO_CONSULTA h ON m.id_medico = h.id_medico
GROUP BY m.id_medico, m.nombre, m.apellidos, h.dia_semana
ORDER BY m.apellidos, FIELD(h.dia_semana, 'LUNES', 'MARTES', 'MIERCOLES', 'JUEVES', 'VIERNES', 'SABADO');

-- 11. Empleados con mayor número de pacientes atendidos por los médicos bajo su supervisión
SELECT 
    e.id_empleado,
    e.nombre,
    e.apellidos,
    e.categoria_empleado,
    COUNT(DISTINCT p.id_paciente) AS total_pacientes_supervisados
FROM EMPLEADO e
INNER JOIN MEDICO_EMPLEADO me ON e.id_empleado = me.id_empleado
INNER JOIN MEDICO m ON me.id_medico = m.id_medico
INNER JOIN PACIENTE p ON m.id_medico = p.id_medico_asignado
GROUP BY e.id_empleado, e.nombre, e.apellidos, e.categoria_empleado
ORDER BY total_pacientes_supervisados DESC;

-- 12. Médicos con más de 5 pacientes y total de horas de consulta en la semana
SELECT 
    m.id_medico,
    m.nombre,
    m.apellidos,
    COUNT(DISTINCT p.id_paciente) AS total_pacientes,
    COALESCE((
        SELECT ROUND(SUM(TIMESTAMPDIFF(MINUTE, h.hora_inicio, h.hora_fin)) / 60.0, 2)
        FROM HORARIO_CONSULTA h
        WHERE h.id_medico = m.id_medico
    ), 0) AS total_horas_semana
FROM MEDICO m
INNER JOIN PACIENTE p ON m.id_medico = p.id_medico_asignado
GROUP BY m.id_medico, m.nombre, m.apellidos
HAVING COUNT(DISTINCT p.id_paciente) > 5
ORDER BY total_pacientes DESC;


-- 13. Total de días de vacaciones planificadas y disfrutadas por cada tipo de empleado
SELECT 
    e.categoria_empleado,
    COALESCE(SUM(CASE WHEN v.estado_vacacion = 'PLANIFICADA' THEN v.dias_solicitados ELSE 0 END), 0) AS dias_planificados,
    COALESCE(SUM(CASE WHEN v.estado_vacacion = 'DISFRUTADA' THEN v.dias_solicitados ELSE 0 END), 0) AS dias_disfrutados
FROM EMPLEADO e
LEFT JOIN VACACION v ON e.id_empleado = v.id_empleado
GROUP BY e.categoria_empleado
ORDER BY e.categoria_empleado;

-- 14. Total de pacientes por cada tipo de médico
SELECT 
    tm.nombre AS tipo_medico,
    COUNT(p.id_paciente) AS total_pacientes
FROM TIPO_MEDICO tm
LEFT JOIN MEDICO m ON tm.id_tipo_medico = m.id_tipo_medico
LEFT JOIN PACIENTE p ON m.id_medico = p.id_medico_asignado
GROUP BY tm.id_tipo_medico, tm.nombre
ORDER BY total_pacientes DESC;

-- 15. Total de horas de consulta por médico y día de la semana
SELECT 
    m.id_medico,
    m.nombre,
    m.apellidos,
    h.dia_semana,
    ROUND(SUM(TIMESTAMPDIFF(MINUTE, h.hora_inicio, h.hora_fin)) / 60.0, 2) AS total_horas
FROM MEDICO m
INNER JOIN HORARIO_CONSULTA h ON m.id_medico = h.id_medico
GROUP BY m.id_medico, m.nombre, m.apellidos, h.dia_semana
ORDER BY m.apellidos, FIELD(h.dia_semana, 'LUNES', 'MARTES', 'MIERCOLES', 'JUEVES', 'VIERNES', 'SABADO');

-- 16. Número de sustituciones por tipo de médico
SELECT 
    tm.nombre AS tipo_medico,
    COUNT(DISTINCT s_recibida.id_sustitucion) AS sustituciones_recibidas,
    COUNT(DISTINCT s_realizada.id_sustitucion) AS sustituciones_realizadas
FROM TIPO_MEDICO tm
LEFT JOIN MEDICO m ON tm.id_tipo_medico = m.id_tipo_medico
LEFT JOIN SUSTITUCION s_recibida ON m.id_medico = s_recibida.id_medico_sustituido
LEFT JOIN SUSTITUCION s_realizada ON m.id_medico = s_realizada.id_medico_sustituto
GROUP BY tm.id_tipo_medico, tm.nombre
ORDER BY tm.nombre;

-- 17. Total de pacientes por médico y por especialidad
SELECT 
    esp.nombre AS especialidad,
    m.id_medico,
    m.nombre,
    m.apellidos,
    COUNT(p.id_paciente) AS total_pacientes
FROM MEDICO m
INNER JOIN ESPECIALIDAD esp ON m.id_especialidad = esp.id_especialidad
LEFT JOIN PACIENTE p ON m.id_medico = p.id_medico_asignado
GROUP BY esp.id_especialidad, esp.nombre, m.id_medico, m.nombre, m.apellidos
ORDER BY esp.nombre, total_pacientes DESC;

-- 18. Empleados y médicos con más de 20 días de vacaciones planificadas
SELECT 
    'MEDICO' AS categoria,
    m.id_medico AS id_persona,
    m.nombre,
    m.apellidos,
    tm.nombre AS rol_o_tipo,
    SUM(v.dias_solicitados) AS total_dias_planificados
FROM MEDICO m
INNER JOIN TIPO_MEDICO tm ON m.id_tipo_medico = tm.id_tipo_medico
INNER JOIN VACACION v ON m.id_medico = v.id_medico
WHERE v.estado_vacacion = 'PLANIFICADA'
GROUP BY m.id_medico, m.nombre, m.apellidos, tm.nombre
HAVING SUM(v.dias_solicitados) > 20

UNION ALL

SELECT 
    'EMPLEADO' AS categoria,
    e.id_empleado AS id_persona,
    e.nombre,
    e.apellidos,
    e.categoria_empleado AS rol_o_tipo,
    SUM(v.dias_solicitados) AS total_dias_planificados
FROM EMPLEADO e
INNER JOIN VACACION v ON e.id_empleado = v.id_empleado
WHERE v.estado_vacacion = 'PLANIFICADA'
GROUP BY e.id_empleado, e.nombre, e.apellidos, e.categoria_empleado
HAVING SUM(v.dias_solicitados) > 20
ORDER BY total_dias_planificados DESC;

-- 19. Médicos con el mayor número de pacientes actualmente en sustitución
SELECT 
    ms.id_medico AS id_medico_sustituto,
    ms.nombre,
    ms.apellidos,
    COUNT(DISTINCT p.id_paciente) AS total_pacientes_en_sustitucion
FROM SUSTITUCION s
INNER JOIN MEDICO ms ON s.id_medico_sustituto = ms.id_medico
INNER JOIN PACIENTE p ON (p.id_medico_asignado = s.id_medico_sustituido OR p.id_medico_asignado = ms.id_medico)
WHERE s.fecha_inicio <= CURDATE()
  AND (s.fecha_fin IS NULL OR s.fecha_fin >= CURDATE())
GROUP BY ms.id_medico, ms.nombre, ms.apellidos
ORDER BY total_pacientes_en_sustitucion DESC;

-- 20. Total de horas de consulta por especialidad y día de la semana
SELECT 
    esp.nombre AS especialidad,
    h.dia_semana,
    ROUND(SUM(TIMESTAMPDIFF(MINUTE, h.hora_inicio, h.hora_fin)) / 60.0, 2) AS total_horas
FROM ESPECIALIDAD esp
INNER JOIN MEDICO m ON esp.id_especialidad = m.id_especialidad
INNER JOIN HORARIO_CONSULTA h ON m.id_medico = h.id_medico
GROUP BY esp.id_especialidad, esp.nombre, h.dia_semana
ORDER BY esp.nombre, FIELD(h.dia_semana, 'LUNES', 'MARTES', 'MIERCOLES', 'JUEVES', 'VIERNES', 'SABADO');