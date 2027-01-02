-- Títulos de sección Josué y Jueces (redacción propia). Ejecutar en Neon; se puede repetir.
INSERT INTO pericopas (libro_id, capitulo, versiculo, titulo)
SELECT l.id, d.cap, d.ver, d.titulo
FROM libros l
JOIN (VALUES
  (1, 1, 'Dios encarga a Josué'),
  (1, 10, 'Preparativos para cruzar el Jordán'),
  (2, 1, 'Rahab y los espías'),
  (3, 1, 'Israel cruza el Jordán'),
  (4, 1, 'Las doce piedras conmemorativas'),
  (5, 1, 'La circuncisión en Gilgal'),
  (5, 10, 'La Pascua y el fin del maná'),
  (5, 13, 'El jefe del ejército de Jehová'),
  (6, 1, 'La caída de Jericó'),
  (7, 1, 'El pecado de Acán'),
  (7, 16, 'Acán es descubierto y castigado'),
  (8, 1, 'La conquista de Hai'),
  (8, 30, 'El altar y la lectura de la ley en Ebal'),
  (9, 1, 'Los gabaonitas engañan a Israel'),
  (10, 1, 'El sol se detiene'),
  (10, 16, 'Los cinco reyes en la cueva'),
  (10, 28, 'La conquista del sur'),
  (11, 1, 'La conquista del norte'),
  (12, 1, 'Los reyes derrotados'),
  (13, 1, 'La tierra que falta por conquistar'),
  (13, 8, 'La herencia al oriente del Jordán'),
  (14, 1, 'El reparto al occidente del Jordán'),
  (14, 6, 'Caleb pide Hebrón'),
  (15, 1, 'La herencia de Judá'),
  (16, 1, 'La herencia de Efraín'),
  (17, 1, 'La herencia de Manasés'),
  (17, 14, 'Petición de los hijos de José'),
  (18, 1, 'El reparto de la tierra en Silo'),
  (19, 1, 'La herencia de Simeón'),
  (19, 49, 'La herencia de Josué'),
  (20, 1, 'Las ciudades de refugio'),
  (21, 1, 'Las ciudades de los levitas'),
  (22, 1, 'Las tribus del oriente regresan a casa'),
  (22, 10, 'El altar junto al Jordán'),
  (23, 1, 'Las últimas palabras de Josué'),
  (24, 1, 'Renovación del pacto en Siquem'),
  (24, 29, 'Muerte de Josué')
) AS d(cap, ver, titulo) ON TRUE
WHERE l.nombre = 'Josué'
ON CONFLICT (libro_id, capitulo, versiculo) DO UPDATE SET titulo = EXCLUDED.titulo;

INSERT INTO pericopas (libro_id, capitulo, versiculo, titulo)
SELECT l.id, d.cap, d.ver, d.titulo
FROM libros l
JOIN (VALUES
  (1, 1, 'Judá y Simeón conquistan su territorio'),
  (1, 27, 'Tribus que no expulsaron a los cananeos'),
  (2, 1, 'El ángel de Jehová en Boquim'),
  (2, 6, 'Muerte de Josué y apostasía de Israel'),
  (2, 16, 'Dios levanta jueces'),
  (3, 1, 'Las naciones que quedaron'),
  (3, 7, 'Otoniel'),
  (3, 12, 'Aod'),
  (3, 31, 'Samgar'),
  (4, 1, 'Débora y Barac'),
  (5, 1, 'El cántico de Débora'),
  (6, 1, 'Israel oprimido por Madián'),
  (6, 11, 'Dios llama a Gedeón'),
  (6, 36, 'La señal del vellón'),
  (7, 1, 'Gedeón y los trescientos hombres'),
  (8, 1, 'Gedeón persigue a los reyes de Madián'),
  (8, 22, 'Gedeón rechaza ser rey'),
  (8, 33, 'Israel vuelve a la idolatría'),
  (9, 1, 'Abimelec, rey en Siquem'),
  (10, 1, 'Tola y Jair'),
  (10, 6, 'Israel oprimido por amonitas y filisteos'),
  (11, 1, 'Jefté'),
  (11, 29, 'El voto de Jefté'),
  (12, 1, 'Jefté y los de Efraín'),
  (12, 8, 'Ibzán, Elón y Abdón'),
  (13, 1, 'Nace Sansón'),
  (14, 1, 'Sansón se casa con una filistea'),
  (15, 1, 'Sansón vence a los filisteos'),
  (16, 1, 'Sansón en Gaza'),
  (16, 4, 'Sansón y Dalila'),
  (16, 23, 'Muerte de Sansón'),
  (17, 1, 'Micaía y sus ídolos'),
  (18, 1, 'Los danitas buscan tierra'),
  (19, 1, 'El levita y su concubina'),
  (20, 1, 'Guerra contra la tribu de Benjamín'),
  (21, 1, 'Esposas para los benjamitas')
) AS d(cap, ver, titulo) ON TRUE
WHERE l.nombre = 'Jueces'
ON CONFLICT (libro_id, capitulo, versiculo) DO UPDATE SET titulo = EXCLUDED.titulo;

SELECT l.nombre, COUNT(*) AS filas
FROM pericopas p JOIN libros l ON l.id = p.libro_id
WHERE l.nombre IN ('Josué','Jueces')
GROUP BY l.nombre ORDER BY l.nombre;
