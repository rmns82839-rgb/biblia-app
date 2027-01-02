-- Títulos de sección (perícopas) de BibleApp — redacción propia.
-- Ejecutar completo en el editor SQL de Neon. Se puede correr varias veces sin duplicar.

CREATE TABLE IF NOT EXISTS pericopas (
  id        SERIAL PRIMARY KEY,
  libro_id  INTEGER NOT NULL,
  capitulo  INTEGER NOT NULL,
  versiculo INTEGER NOT NULL,
  titulo    TEXT    NOT NULL,
  UNIQUE (libro_id, capitulo, versiculo)
);

INSERT INTO pericopas (libro_id, capitulo, versiculo, titulo)
SELECT l.id, d.cap, d.ver, d.titulo
FROM libros l
JOIN (VALUES
  (1, 1,  'Dios crea los cielos y la tierra'),
  (1, 3,  'Primer día: la luz'),
  (1, 6,  'Segundo día: el firmamento'),
  (1, 9,  'Tercer día: la tierra y la vegetación'),
  (1, 14, 'Cuarto día: el sol, la luna y las estrellas'),
  (1, 20, 'Quinto día: las aves y los peces'),
  (1, 24, 'Sexto día: los animales y el ser humano'),
  (2, 1,  'El día de reposo'),
  (2, 4,  'El huerto del Edén'),
  (2, 18, 'La mujer, ayuda idónea para el hombre'),
  (3, 1,  'La serpiente engaña a la mujer'),
  (3, 8,  'Adán y Eva se esconden de Dios'),
  (3, 14, 'Las consecuencias del pecado'),
  (3, 22, 'Expulsión del huerto'),
  (4, 1,  'Caín y Abel'),
  (4, 17, 'Los descendientes de Caín'),
  (4, 25, 'Set y Enós'),
  (5, 1,  'De Adán a Noé'),
  (6, 1,  'La maldad de los seres humanos'),
  (6, 9,  'Noé y el arca'),
  (7, 1,  'El diluvio'),
  (8, 1,  'Las aguas disminuyen'),
  (8, 20, 'El altar de Noé'),
  (9, 1,  'El pacto de Dios con Noé'),
  (9, 18, 'Noé y sus hijos'),
  (10, 1, 'Las naciones descendientes de Noé'),
  (11, 1, 'La torre de Babel'),
  (11, 10,'De Sem a Abram'),
  (12, 1, 'El llamado de Abram'),
  (12, 10,'Abram en Egipto')
) AS d(cap, ver, titulo) ON TRUE
WHERE l.nombre = 'Génesis'
ON CONFLICT (libro_id, capitulo, versiculo) DO UPDATE SET titulo = EXCLUDED.titulo;

-- Comprobación: debe mostrar 30 filas
SELECT COUNT(*) AS filas FROM pericopas p JOIN libros l ON l.id = p.libro_id WHERE l.nombre = 'Génesis';
