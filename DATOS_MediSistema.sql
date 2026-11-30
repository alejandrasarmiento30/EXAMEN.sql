USE centro_salud;

-- 1. Especialidades
INSERT INTO especialidad (nombre, descripcion) VALUES
('Medicina General', 'Atención primaria y seguimiento general'),
('Pediatría', 'Atención médica infantil y juvenil'),
('Cardiología', 'Diagnóstico y tratamiento del sistema cardiovascular'),
('Dermatología', 'Atención de enfermedades de la piel');

-- 2. Empleados
INSERT INTO empleado (nif, nombre, apellidos, direccion, telefono, poblacion, provincia, codigo_postal, numero_ss, tipo_empleado, fecha_alta) VALUES
('11111111A', 'Laura', 'Gómez Pérez', 'Calle Mayor 12', '600111222', 'Madrid', 'Madrid', '28001', 'SS-EMP-001', 'Administrativo', '2020-01-15'),
('22222222B', 'Carlos', 'Ruiz Sánchez', 'Av. Libertad 45', '600222333', 'Madrid', 'Madrid', '28002', 'SS-EMP-002', 'ATS', '2019-05-10'),
('33333333C', 'Elena', 'Martínez López', 'Calle Sol 8', '600333444', 'Getafe', 'Madrid', '28901', 'SS-EMP-003', 'Auxiliar de enfermería', '2021-03-20'),
('44444444D', 'Javier', 'Fernández Díaz', 'Paseo del Prado 20', '600444555', 'Madrid', 'Madrid', '28014', 'SS-EMP-004', 'Celador', '2022-07-01');
-- 3. Médicos
INSERT INTO medico (nif, nombre, apellidos, direccion, telefono, poblacion, provincia, codigo_postal, numero_ss, numero_colegiado, tipo_medico, id_especialidad, id_empleado_supervisor, fecha_alta) VALUES
('55555555E', 'Antonio', 'Morales Vega', 'Calle Alcalá 100', '610111111', 'Madrid', 'Madrid', '28009', 'SS-MED-001', 'COL-1001', 'Titular', 1, 1, '2018-02-01'),
('66666666F', 'Beatriz', 'Castro Ortiz', 'Calle Serrano 50', '610222222', 'Madrid', 'Madrid', '28001', 'SS-MED-002', 'COL-1002', 'Titular', 2, 1, '2019-06-15'),
('77777777G', 'David', 'Navarro Gil', 'Calle Goya 33', '610333333', 'Madrid', 'Madrid', '28001', 'SS-MED-003', 'COL-1003', 'Interino', 3, 2, '2022-01-10'),
('88888888H', 'Sofía', 'Romero Blanco', 'Calle Velázquez 18', '610444444', 'Madrid', 'Madrid', '28001', 'SS-MED-004', 'COL-1004', 'Sustituto', 1, 1, '2024-01-05'),
('99999999I', 'Miguel', 'Torres Cano', 'Calle Princesa 72', '610555555', 'Madrid', 'Madrid', '28008', 'SS-MED-005', 'COL-1005', 'Sustituto', 2, 2, '2024-03-01');

-- 4. Horarios de Consulta
INSERT INTO horario_consulta (id_medico, dia_semana, hora_inicio, hora_fin) VALUES
(1, 'Lunes', '08:00:00', '14:00:00'),
(1, 'Miércoles', '08:00:00', '14:00:00'),
(1, 'Viernes', '08:00:00', '13:00:00'),
(2, 'Martes', '09:00:00', '15:00:00'),
(2, 'Jueves', '09:00:00', '15:00:00'),
(3, 'Lunes', '14:00:00', '20:00:00'),
(3, 'Jueves', '14:00:00', '20:00:00'),
(4, 'Lunes', '08:00:00', '14:00:00'),
(5, 'Martes', '09:00:00', '15:00:00');
-- 5. Sustituciones
INSERT INTO sustitucion (id_medico_sustituto, id_medico_sustituido, fecha_alta, fecha_baja, motivo) VALUES
(4, 1, '2026-11-15', NULL, 'Vacaciones del médico titular'),
(5, 2, '2026-10-01', '2026-10-20', 'Baja médica temporal'),
(5, 2, '2026-11-20', NULL, 'Congreso médico');

-- 6. Pacientes
INSERT INTO paciente (nif, nombre, apellidos, direccion, telefono, poblacion, provincia, codigo_postal, numero_ss, id_medico_asignado) VALUES
('P0000001A', 'Juan', 'Pérez', 'Calle Atocha 10', '620000001', 'Bucaramanga', 'Bucaramanga', '28012', 'SS-PAC-001', 1),
('P0000002B', 'María', 'López', 'Calle Toledo 22', '620000002', 'Bucaramanga', 'Bucaramanga', '28005', 'SS-PAC-002', 1),
('P0000003C', 'Cristian', 'García', 'Calle Fuencarral 40', '620000003', 'Bucaramanga', 'Bucaramanga', '28004', 'SS-PAC-003', 1),
('P0000004D', 'Jazmin', 'Sánchez', 'Calle Hortaleza 15', '620000004', 'Bucaramanga', 'Bucaramanga', '28004', 'SS-PAC-004', 1),
('P0000005E', 'Luis', 'Ramírez', 'Calle Bravo Murillo 88', '620000005', 'Bucaramanga', 'Bucaramanga', '28003', 'SS-PAC-005', 1),
('P0000006F', 'Fernanda', 'Hernández', 'Calle Orense 30', '620000006', 'Bucaramanga', 'Bucaramanga', '28020', 'SS-PAC-006', 1),
('P0000007G', 'Diego', 'Moreno', 'Calle Castellana 120', '620000007', 'Bucaramanga', 'Bucaramanga', '28046', 'SS-PAC-007', 2),
('P0000008H', 'Carmen', 'Muñoz', 'Calle López de Hoyos 60', '620000008', 'Bucaramanga', 'Bucaramanga', '28002', 'SS-PAC-008', 2),
('P0000009I', 'Pablo', 'Alonso', 'Calle Arturo Soria 95', '620000009', 'Bucaramanga', 'Bucaramanga', '28027', 'SS-PAC-009', 3),
('P0000010J', 'Sara', 'Gutiérrez', 'Calle Cartagena 14', '620000010', 'Bucaramanga', 'Bucaramanga', '28028', 'SS-PAC-010', 4),
('P0000011K', 'Sofia', 'Jiménez', 'Calle Diego de León 25', '620000011', 'Bucaramanga', 'Bucaramanga', '28006', 'SS-PAC-011', 4),
('P0000012L', 'Marta', 'Vázquez', 'Calle Jorge Juan 48', '620000012', 'Bucaramanga', 'Bucaramanga', '28001', 'SS-PAC-012', 5);

-- 7. Vacaciones
INSERT INTO vacacion (id_medico, id_empleado, fecha_inicio, fecha_fin, estado) VALUES
(1, NULL, '2026-07-01', '2026-07-15', 'Disfrutada'),
(1, NULL, '2026-12-01', '2026-12-25', 'Planificada'),
(2, NULL, '2026-08-01', '2026-08-22', 'Planificada'),
(NULL, 1, '2026-06-01', '2026-06-15', 'Disfrutada'),
(NULL, 1, '2026-12-01', '2026-12-24', 'Planificada'),
(NULL, 2, '2026-09-01', '2026-09-10', 'Disfrutada'),
(NULL, 3, '2026-11-01', '2026-11-25', 'Planificada');

