-- Títulos Rut, Jonás, Abdías y Nahúm (redacción propia). Ejecutar en Neon; se puede repetir.
INSERT INTO pericopas (libro_id, capitulo, versiculo, titulo)
SELECT l.id, d.cap, d.ver, d.titulo
FROM libros l
JOIN (VALUES
  (1, 1, 'Elimelec y su familia en Moab'),
  (1, 6, 'Noemí decide volver a Belén'),
  (1, 14, 'Rut se queda con Noemí'),
  (1, 19, 'Llegada a Belén'),
  (2, 1, 'Rut recoge espigas en el campo de Booz'),
  (3, 1, 'El plan de Noemí'),
  (3, 6, 'Rut y Booz en la era'),
  (4, 1, 'Booz redime a Rut'),
  (4, 13, 'Nace Obed'),
  (4, 18, 'La genealogía de David')
) AS d(cap, ver, titulo) ON TRUE
WHERE l.nombre = 'Rut'
ON CONFLICT (libro_id, capitulo, versiculo) DO UPDATE SET titulo = EXCLUDED.titulo;

INSERT INTO pericopas (libro_id, capitulo, versiculo, titulo)
SELECT l.id, d.cap, d.ver, d.titulo
FROM libros l
JOIN (VALUES
  (1, 1, 'Jonás huye de Dios'),
  (1, 4, 'La tempestad en el mar'),
  (2, 1, 'La oración de Jonás'),
  (3, 1, 'Jonás predica en Nínive'),
  (3, 5, 'Nínive se arrepiente'),
  (4, 1, 'El enojo de Jonás'),
  (4, 6, 'La calabacera y el gusano')
) AS d(cap, ver, titulo) ON TRUE
WHERE l.nombre = 'Jonás'
ON CONFLICT (libro_id, capitulo, versiculo) DO UPDATE SET titulo = EXCLUDED.titulo;

INSERT INTO pericopas (libro_id, capitulo, versiculo, titulo)
SELECT l.id, d.cap, d.ver, d.titulo
FROM libros l
JOIN (VALUES
  (1, 1, 'Juicio contra Edom'),
  (1, 10, 'La causa del juicio'),
  (1, 15, 'El día de Jehová'),
  (1, 17, 'Restauración de Israel')
) AS d(cap, ver, titulo) ON TRUE
WHERE l.nombre = 'Abdías'
ON CONFLICT (libro_id, capitulo, versiculo) DO UPDATE SET titulo = EXCLUDED.titulo;

INSERT INTO pericopas (libro_id, capitulo, versiculo, titulo)
SELECT l.id, d.cap, d.ver, d.titulo
FROM libros l
JOIN (VALUES
  (1, 1, 'La ira de Dios contra Nínive'),
  (2, 1, 'El asedio y la caída de Nínive'),
  (3, 1, 'Ay de la ciudad sanguinaria')
) AS d(cap, ver, titulo) ON TRUE
WHERE l.nombre = 'Nahúm'
ON CONFLICT (libro_id, capitulo, versiculo) DO UPDATE SET titulo = EXCLUDED.titulo;

SELECT n.nombre, COUNT(p.id) AS filas
FROM (VALUES ('Rut'), ('Jonás'), ('Abdías'), ('Nahúm')) AS n(nombre)
LEFT JOIN libros l ON l.nombre = n.nombre
LEFT JOIN pericopas p ON p.libro_id = l.id
GROUP BY n.nombre ORDER BY n.nombre;
