-- ============================================================
-- EduTrack v2 — Auditoría de datos (tablas relacionadas)
-- ============================================================
-- Reglas: cada consulta usa al menos un JOIN.
--         No subconsultas. Solo unión directa de tablas.
--
-- Esquema:
--   students(id, name, email, signup_date)
--   courses(id, title, category, instructor_name, monthly_fee)
--   enrollments(id, student_id, course_id, enrollment_date,
--               completion_percentage, passed, monthly_fee_paid)
-- ============================================================


-- ------------------------------------------------------------
-- CONSULTAS — INNER JOIN
-- ------------------------------------------------------------

-- 1. Todas las inscripciones: nombre completo del estudiante,
--    título del curso y porcentaje de completado

	
SELECT students.name, courses.title, enrollments.completion_percentage
FROM enrollments
JOIN students ON enrollments.student_id = students.id
JOIN courses  ON enrollments.course_id  = courses.id;

-- 2. Estudiantes que han aprobado al menos un curso:
--    nombre, email y título del curso aprobado

SELECT students.name, students.email, courses.title
FROM    enrollments
JOIN    students  ON  enrollments.student_id  =  students.id
JOIN    courses  ON  enrollments.course_id   =  courses.id
WHERE   passed;

-- 3. Porcentaje de completado medio por instructor,
--    ordenado de mayor a menor

SELECT courses.instructor_name, AVG(enrollments.completion_percentage)
FROM    enrollments
JOIN    courses  ON  enrollments.course_id   =  courses.id
GROUP BY courses.instructor_name
ORDER BY AVG(enrollments.completion_percentage)desc;

-- ------------------------------------------------------------
-- CONSULTAS — LEFT JOIN (datos faltantes)
-- ------------------------------------------------------------

-- 4. Estudiantes sin ninguna inscripción (registrados pero
--    nunca se apuntaron a un curso)

SELECT students.name
FROM students
LEFT JOIN enrollments ON students.id = enrollments.student_id
WHERE enrollments.student_id IS NULL;


-- 5. Cursos sin ninguna inscripción (en el catálogo pero
--    nadie se ha apuntado)

SELECT courses.title
FROM courses
LEFT JOIN enrollments ON courses.id = enrollments.course_id
WHERE enrollments.student_id IS NULL;

-- ------------------------------------------------------------
-- CONSULTAS — AGREGACIÓN ENTRE TABLAS
-- ------------------------------------------------------------

-- 6. Cuántos cursos tiene inscrito cada estudiante;
--    SOLO los inscritos en más de un curso (GROUP BY + HAVING)

SELECT students.name, COUNT(*) AS total_cursos
FROM enrollments
JOIN students ON enrollments.student_id = students.id
GROUP BY students.name
HAVING COUNT(*) > 1;

-- 7. Ingresos totales por categoría usando courses.monthly_fee
--    (NO usar enrollments.monthly_fee_paid)

SELECT courses.category, SUM(courses.monthly_fee) AS ingresos_totales
FROM enrollments
JOIN courses ON enrollments.course_id = courses.id
GROUP BY courses.category;

-- 8. Cada instructor con el número de estudiantes inscrito
--    actualmente en sus cursos

SELECT courses.instructor_name, COUNT(DISTINCT enrollments.student_id) AS total_estudiantes
FROM enrollments
JOIN courses ON enrollments.course_id = courses.id
GROUP BY courses.instructor_name;
-- ------------------------------------------------------------
-- CONSULTAS — INTEGRIDAD DE DATOS
-- ------------------------------------------------------------

-- 9. Inscripciones cuyo student_id no corresponde a ningún
--    estudiante existente (huérfanos)
SELECT enrollments.id, enrollments.student_id
FROM enrollments
LEFT JOIN students ON enrollments.student_id = students.id
WHERE students.id IS NULL;

-- 10. Inscripciones cuyo course_id no corresponde a ningún
--     curso existente (huérfanos)
SELECT enrollments.id, enrollments.course_id
FROM enrollments
LEFT JOIN courses ON enrollments.course_id = courses.id
WHERE courses.id IS NULL;
