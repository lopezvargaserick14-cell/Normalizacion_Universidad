USE universidad;

CREATE TABLE departamentos (
    departamento_id INT AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    CONSTRAINT PK_departamentos PRIMARY KEY (departamento_id),
    CONSTRAINT UQ_departamentos_nombre UNIQUE (nombre)
);

CREATE TABLE profesores (
    profesor_id INT AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    departamento_id INT NOT NULL,
    CONSTRAINT PK_profesores PRIMARY KEY (profesor_id),
    CONSTRAINT FK_profesores_departamentos FOREIGN KEY (departamento_id)
        REFERENCES departamentos(departamento_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE cursos (
    curso_id INT AUTO_INCREMENT,
    nombre_curso VARCHAR(100) NOT NULL,
    CONSTRAINT PK_cursos PRIMARY KEY (curso_id)
);

CREATE TABLE curso_profesor (
    curso_id INT NOT NULL,
    profesor_id INT NOT NULL,
    CONSTRAINT PK_curso_profesor PRIMARY KEY (curso_id, profesor_id),
    CONSTRAINT FK_curso_profesor_cursos FOREIGN KEY (curso_id)
        REFERENCES cursos(curso_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT FK_curso_profesor_profesores FOREIGN KEY (profesor_id)
        REFERENCES profesores(profesor_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE estudiantes (
    estudiante_id INT AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    CONSTRAINT PK_estudiantes PRIMARY KEY (estudiante_id)
);

CREATE TABLE inscripciones (
    estudiante_id INT NOT NULL,
    curso_id INT NOT NULL,
    CONSTRAINT PK_inscripciones PRIMARY KEY (estudiante_id, curso_id),
    CONSTRAINT FK_inscripciones_estudiantes FOREIGN KEY (estudiante_id)
        REFERENCES estudiantes(estudiante_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT FK_inscripciones_cursos FOREIGN KEY (curso_id)
        REFERENCES cursos(curso_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);
