# Ejercicio 1 - Normalizacion Base de Datos Universidad

En este repositorio dejo el ejercicio de normalizacion de la tabla Universidad aplicando las 4 formas normales en MySQL para evitar datos repetidos y dejar la base de datos bien organizada.

## Tabla original

```sql
CREATE TABLE Universidad (
    EstudianteID int,
    NombreEstudiante varchar(100),
    CursoID int,
    NombreCurso varchar(100),
    ProfesorID int,
    NombreProfesor varchar(100),
    Departamento varchar(100)
);
```

El problema de tener todo en una sola tabla es que si un estudiante ve varias materias, se repite su nombre, el del profesor y el del departamento un monton de veces.

---

## Como aplique las formas normales

### Primera Forma Normal (1FN)
La 1FN pide que cada campo tenga un solo dato (atomico) y que la tabla tenga clave primaria.
- Separe `NombreEstudiante` y `NombreProfesor` en dos columnas: `nombre` y `apellido`.
- Defini una clave primaria compuesta con `(estudiante_id, curso_id)` para que no hayan filas repetidas.

### Segunda Forma Normal (2FN)
Aqui toca quitar las dependencias parciales, o sea, que ningun dato dependa solo de una parte de la clave primaria.
- Como el nombre y apellido del estudiante solo dependen de `estudiante_id` y no del curso, cree la tabla **`estudiantes`**.
- Los datos del curso solo dependen de `curso_id`, entonces cree la tabla **`cursos`**.
- Para unir estudiantes con cursos deje la tabla intermedia **`inscripciones`** con los dos IDs.

### Tercera Forma Normal (3FN)
En la 3FN se quitan las dependencias transitivas, que es cuando un campo depende de otro campo que no es clave.
- El nombre del profesor y el departamento dependian de `profesor_id` y no del curso como tal, asi que saque eso a la tabla **`profesores`**.
- Tambien cree la tabla **`departamentos`** para no estar escribiendo el nombre del departamento repetido en texto en cada profesor, y lo conecte con `departamento_id`.

### Cuarta Forma Normal (4FN)
La 4FN sirve para no mezclar en la misma tabla relaciones independientes de muchos a muchos (dependencias multivaluadas).
- Un curso tiene muchos estudiantes y aparte puede tener uno o varios profesores, pero los estudiantes no dependen del profesor directamente sino del curso.
- Por eso cree la tabla **`curso_profesor`** aparte de **`inscripciones`**, asi queda independiente que profesor dicta cada curso y que estudiante esta inscrito.

---

## Diagrama E-R

![Diagrama ER](diagrama_er.png)

## Archivos que subi

- `01_crear_bd.sql`: Crea la base de datos `universidad`.
- `02_crear_tablas.sql`: Crea las 6 tablas con sus llaves primarias y foraneas.
- `diagrama_er.png`: Captura del diagrama sacado con ingenieria inversa en MySQL Workbench.

## Como ejecutarlo

1. Abrir MySQL Workbench.
2. Correr primero `01_crear_bd.sql`.
3. Despues correr `02_crear_tablas.sql` para crear todas las tablas.
