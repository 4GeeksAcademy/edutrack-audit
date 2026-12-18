# Auditoría de Datos en EduTrack — Informe de Análisis

**Esquema:** `students` · `courses` · `enrollments` (normalizado, EduTrack v2)
**Fecha:** *(completar)*

---

## 1. Inscripciones con nombre del estudiante, título del curso y % de completado (INNER JOIN)

**Consulta:** *(ver `queries.sql` — 1)*

**Resultado:**

16 filas — todas las inscripciones con nombre del estudiante,
título del curso y % de completado. Giulia Romano no aparece porque no tiene
ninguna inscripción (el INNER JOIN solo muestra coincidencias).

| name            | title                  | completion_percentage |
| --------------- | ---------------------- | --------------------- |
| Emily Watson    | Intro to Python        | 85                    |
| Emily Watson    | Web Design Basics      | 60                    |
| Klaus Weber     | Intro to Python        | 92                    |
| Klaus Weber     | Data Analysis with SQL | 78                    |
| Lucia Fernandes | Web Design Basics      | 5                     |
| Lucia Fernandes | Digital Marketing 101  | 3                     |
| Marco Rossi     | Advanced Python        | 95                    |
| Marco Rossi     | Intro to Python        | 88                    |
| Yuki Nakamura   | Data Analysis with SQL | 45                    |
| Yuki Nakamura   | UI/UX Fundamentals     | 0                     |
| Pierre Dubois   | UI/UX Fundamentals     | 0                     |
| Priya Sharma    | Digital Marketing 101  | 70                    |
| Priya Sharma    | Intro to Python        | 55                    |
| Pierre Dubois   | Data Analysis with SQL | 20                    |
| Emily Watson    | Advanced Python        | 40                    |
| Lucia Fernandes | Advanced Python        | 0                     |

---

## 2. Estudiantes que han aprobado al menos un curso (INNER JOIN)

**Consulta:** *(ver `queries.sql` — 2)*

**Resultado:**

6 filas — solo inscripciones con passed = TRUE. Cada fila
muestra el estudiante que aprobó y el curso que aprobó. Los estudiantes que
no aprobaron ningún curso no aparecen.

| name         | email                             | title                  |
| ------------ | --------------------------------- | ---------------------- |
| Emily Watson | emily.watson@student.edutrack.com | Intro to Python        |
| Klaus Weber  | klaus.weber@student.edutrack.com  | Intro to Python        |
| Klaus Weber  | klaus.weber@student.edutrack.com  | Data Analysis with SQL |
| Marco Rossi  | marco.rossi@student.edutrack.com  | Advanced Python        |
| Marco Rossi  | marco.rossi@student.edutrack.com  | Intro to Python        |
| Priya Sharma | priya.sharma@student.edutrack.com | Digital Marketing 101  |

---

## 3. Porcentaje de completado medio por instructor (INNER JOIN + GROUP BY)

**Consulta:** *(ver `queries.sql` — 3)*

**Resultado:**4 filas (uno por instructor), ordenado de mayor a menor:
Marta López 66.14, Carlos Vega 40.00, Lucia Prades 36.50,
Pending assignment 0.00 (el curso UI/UX tiene 2 inscripciones con 0% de avance).

| instructor_name    | avg                    |
| ------------------ | ---------------------- |
| Marta López        | 66.1428571428571429    |
| Carlos Vega        | 40.0000000000000000    |
| Lucia Prades       | 36.5000000000000000    |
| Pending assignment | 0.00000000000000000000 |

---

## 4. Estudiantes sin ninguna inscripción (LEFT JOIN)

**Consulta:** *(ver `queries.sql` — 4)*

**Resultado:** 1 fila, solo un estudiante se registró pero no hizo ninguna inscripción 

| name          |
| ------------- |
| Giulia Romano |

---

## 5. Cursos sin ninguna inscripción (LEFT JOIN)

**Consulta:** *(ver `queries.sql` — 5)*

**Resultado:1 fila, existe en el catálogo pero nadie se ha apuntado.

| title           |
| --------------- |
| Email Campaigns |

---

## 6. Estudiantes inscritos en más de un curso (GROUP BY + HAVING)

**Consulta:** *(ver `queries.sql` — 6)*

**Resultado:** 7 filas — todos los alumnos menos Giulia Romano. *Giulia no aparece porque no tiene ninguna inscripción.*

| name            | total_cursos |
| --------------- | ------------ |
| Pierre Dubois   | 2            |
| Marco Rossi     | 2            |
| Priya Sharma    | 2            |
| Yuki Nakamura   | 2            |
| Lucia Fernandes | 3            |
| Emily Watson    | 3            |
| Klaus Weber     | 2            |

## 7. Ingresos totales por categoría (precio actual `courses.monthly_fee`)

**Consulta:** *(ver `queries.sql` — 7)*

**Resultado:**Programming es la categoría más rentable

| category    | ingresos_totales |
| ----------- | ---------------- |
| Marketing   | 59.98            |
| Programming | 409.93           |
| Design      | 169.96           |
| Data        | 179.97           |

---

## 8. Estudiantes inscritos por instructor (GROUP BY)

**Consulta:** *(ver `queries.sql` — 8)*

**Resultado:**

| instructor_name    | total_estudiantes |
| ------------------ | ----------------- |
| Carlos Vega        | 3                 |
| Lucia Prades       | 2                 |
| Marta López        | 6                 |
| Pending assignment | 2                 |

## 9. Integridad: inscripciones sin estudiante existente (huérfanos)

**Consulta:** *(ver `queries.sql` — 9)*

**Resultado:**0 filas — no se encontraron registros huérfanos.
Todas las inscripciones apuntan a estudiantes que
existen en la base de datos (los datos se crearon limpios).

Success. No rows returned

---

## 10. Integridad: inscripciones sin curso existente (huérfanos)

**Consulta:** *(ver `queries.sql` — 10)*

**Resultado:**0 filas — no se encontraron registros huérfanos.
Todas las inscripciones apuntan a cursos que
existen en la base de datos (los datos se crearon limpios).

Success. No rows returned
