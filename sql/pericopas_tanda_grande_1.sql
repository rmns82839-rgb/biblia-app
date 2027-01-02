-- Ester
INSERT INTO pericopas (libro_id, capitulo, versiculo, titulo)
SELECT l.id, d.cap, d.ver, d.titulo
FROM libros l
JOIN (VALUES
  (1, 1, 'El banquete del rey Asuero'),
  (1, 10, 'La reina Vasti desobedece'),
  (2, 1, 'La búsqueda de una nueva reina'),
  (2, 21, 'Mardoqueo descubre una conspiración'),
  (3, 1, 'El complot de Amán'),
  (4, 1, 'Mardoqueo pide ayuda a Ester'),
  (5, 1, 'Ester ante el rey'),
  (6, 1, 'Mardoqueo es honrado'),
  (7, 1, 'La caída de Amán'),
  (8, 1, 'El decreto a favor de los judíos'),
  (9, 1, 'La victoria de los judíos'),
  (9, 20, 'La fiesta de Purim'),
  (10, 1, 'La grandeza de Mardoqueo')
) AS d(cap, ver, titulo) ON TRUE
WHERE l.orden = 17
ON CONFLICT (libro_id, capitulo, versiculo) DO UPDATE SET titulo = EXCLUDED.titulo;

-- Eclesiastés
INSERT INTO pericopas (libro_id, capitulo, versiculo, titulo)
SELECT l.id, d.cap, d.ver, d.titulo
FROM libros l
JOIN (VALUES
  (1, 1, 'Todo es vanidad'),
  (1, 12, 'La vanidad de la sabiduría'),
  (2, 1, 'La vanidad de los placeres'),
  (2, 12, 'La sabiduría y la necedad'),
  (2, 24, 'Disfrutar del trabajo'),
  (3, 1, 'Todo tiene su tiempo'),
  (3, 16, 'La injusticia bajo el sol'),
  (4, 1, 'Opresión y soledad'),
  (4, 9, 'Mejores son dos que uno'),
  (5, 1, 'Cuidado al acercarse a Dios'),
  (5, 10, 'La vanidad de las riquezas'),
  (6, 1, 'La futilidad de la riqueza sin gozo'),
  (7, 1, 'Sabiduría práctica'),
  (8, 1, 'Sabiduría ante la autoridad'),
  (9, 1, 'El mismo destino para todos'),
  (9, 7, 'Disfruta la vida'),
  (10, 1, 'Sabiduría y necedad'),
  (11, 1, 'Echa tu pan sobre las aguas'),
  (12, 1, 'Acuérdate de tu Creador'),
  (12, 13, 'El fin del asunto')
) AS d(cap, ver, titulo) ON TRUE
WHERE l.orden = 21
ON CONFLICT (libro_id, capitulo, versiculo) DO UPDATE SET titulo = EXCLUDED.titulo;

-- Oseas
INSERT INTO pericopas (libro_id, capitulo, versiculo, titulo)
SELECT l.id, d.cap, d.ver, d.titulo
FROM libros l
JOIN (VALUES
  (1, 1, 'El matrimonio de Oseas'),
  (1, 10, 'Promesa de restauración'),
  (2, 2, 'Dios acusa a Israel'),
  (2, 14, 'Dios atraerá a Israel'),
  (3, 1, 'Oseas redime a su esposa'),
  (4, 1, 'Acusación contra Israel'),
  (5, 1, 'Juicio contra sacerdotes y reyes'),
  (6, 1, 'Un arrepentimiento superficial'),
  (7, 1, 'La maldad de Efraín'),
  (8, 1, 'Siembran viento'),
  (9, 1, 'El castigo de Israel'),
  (10, 1, 'Israel, vid frondosa'),
  (11, 1, 'El amor de Dios por Israel'),
  (12, 1, 'La infidelidad de Israel'),
  (13, 1, 'La idolatría de Efraín'),
  (14, 1, 'Llamado al arrepentimiento')
) AS d(cap, ver, titulo) ON TRUE
WHERE l.orden = 28
ON CONFLICT (libro_id, capitulo, versiculo) DO UPDATE SET titulo = EXCLUDED.titulo;

-- Zacarías
INSERT INTO pericopas (libro_id, capitulo, versiculo, titulo)
SELECT l.id, d.cap, d.ver, d.titulo
FROM libros l
JOIN (VALUES
  (1, 1, 'Llamado al arrepentimiento'),
  (1, 7, 'La visión de los jinetes'),
  (1, 18, 'Los cuernos y los herreros'),
  (2, 1, 'El hombre con el cordel'),
  (3, 1, 'El sumo sacerdote Josué'),
  (4, 1, 'El candelero y los olivos'),
  (5, 1, 'El rollo volante'),
  (5, 5, 'La mujer en el efa'),
  (6, 1, 'Los cuatro carros'),
  (6, 9, 'La corona para Josué'),
  (7, 1, 'La pregunta sobre el ayuno'),
  (8, 1, 'Promesas de restauración'),
  (9, 1, 'Juicio contra las naciones vecinas'),
  (9, 9, 'El rey que viene humilde'),
  (10, 1, 'Jehová cuidará de su pueblo'),
  (11, 1, 'Los pastores'),
  (12, 1, 'Jerusalén será salvada'),
  (13, 1, 'Una fuente para el pecado'),
  (14, 1, 'El día de Jehová')
) AS d(cap, ver, titulo) ON TRUE
WHERE l.orden = 38
ON CONFLICT (libro_id, capitulo, versiculo) DO UPDATE SET titulo = EXCLUDED.titulo;

-- Romanos
INSERT INTO pericopas (libro_id, capitulo, versiculo, titulo)
SELECT l.id, d.cap, d.ver, d.titulo
FROM libros l
JOIN (VALUES
  (1, 1, 'Saludo'),
  (1, 8, 'Pablo desea visitar Roma'),
  (1, 16, 'El poder del evangelio'),
  (1, 18, 'La ira de Dios contra la impiedad'),
  (2, 1, 'El justo juicio de Dios'),
  (2, 17, 'Los judíos y la ley'),
  (3, 1, 'La fidelidad de Dios'),
  (3, 9, 'Todos han pecado'),
  (3, 21, 'La justificación por la fe'),
  (4, 1, 'El ejemplo de Abraham'),
  (5, 1, 'Paz con Dios'),
  (5, 12, 'Adán y Cristo'),
  (6, 1, 'Muertos al pecado, vivos para Dios'),
  (6, 15, 'Siervos de la justicia'),
  (7, 1, 'Libres de la ley'),
  (7, 7, 'La ley y el pecado'),
  (7, 14, 'El conflicto interior'),
  (8, 1, 'La vida en el Espíritu'),
  (8, 18, 'La gloria venidera'),
  (8, 31, 'Más que vencedores'),
  (9, 1, 'La tristeza de Pablo por Israel'),
  (9, 6, 'La elección soberana de Dios'),
  (10, 1, 'La justicia por la fe'),
  (10, 14, 'Predicar el evangelio'),
  (11, 1, 'El remanente de Israel'),
  (11, 11, 'Los injertos'),
  (11, 33, 'Alabanza a la sabiduría de Dios'),
  (12, 1, 'Un sacrificio vivo'),
  (12, 9, 'El amor sincero'),
  (13, 1, 'Sumisión a las autoridades'),
  (13, 8, 'Amar al prójimo'),
  (13, 11, 'Es hora de despertar'),
  (14, 1, 'No juzgar al hermano débil'),
  (15, 1, 'Agradar al prójimo'),
  (15, 14, 'El ministerio de Pablo a los gentiles'),
  (15, 22, 'Planes de viaje'),
  (16, 1, 'Recomendación de Febe'),
  (16, 3, 'Saludos a los colaboradores'),
  (16, 25, 'Alabanza final')
) AS d(cap, ver, titulo) ON TRUE
WHERE l.orden = 45
ON CONFLICT (libro_id, capitulo, versiculo) DO UPDATE SET titulo = EXCLUDED.titulo;

-- 1 Corintios
INSERT INTO pericopas (libro_id, capitulo, versiculo, titulo)
SELECT l.id, d.cap, d.ver, d.titulo
FROM libros l
JOIN (VALUES
  (1, 1, 'Saludo'),
  (1, 10, 'Divisiones en la iglesia'),
  (1, 18, 'La sabiduría de Dios y la del mundo'),
  (2, 1, 'Predicar a Cristo crucificado'),
  (2, 6, 'La sabiduría del Espíritu'),
  (3, 1, 'Siervos de Dios'),
  (3, 10, 'El fundamento de la iglesia'),
  (4, 1, 'Administradores de Dios'),
  (5, 1, 'La inmoralidad en la iglesia'),
  (6, 1, 'Pleitos entre hermanos'),
  (6, 12, 'El cuerpo, templo del Espíritu'),
  (7, 1, 'Instrucciones sobre el matrimonio'),
  (7, 25, 'Acerca de las vírgenes'),
  (8, 1, 'La comida ofrecida a los ídolos'),
  (9, 1, 'Los derechos del apóstol'),
  (9, 24, 'Correr para ganar'),
  (10, 1, 'Lecciones de la historia de Israel'),
  (10, 23, 'Hacerlo todo para la gloria de Dios'),
  (11, 2, 'Orden en el culto'),
  (11, 17, 'La Cena del Señor'),
  (12, 1, 'Los dones espirituales'),
  (12, 12, 'Un cuerpo, muchos miembros'),
  (13, 1, 'El amor, el camino más excelente'),
  (14, 1, 'Profecía y lenguas'),
  (14, 26, 'Orden en las reuniones'),
  (15, 1, 'La resurrección de Cristo'),
  (15, 12, 'La resurrección de los muertos'),
  (15, 35, 'El cuerpo resucitado'),
  (16, 1, 'La ofrenda para los santos'),
  (16, 5, 'Planes de viaje'),
  (16, 19, 'Saludos finales')
) AS d(cap, ver, titulo) ON TRUE
WHERE l.orden = 46
ON CONFLICT (libro_id, capitulo, versiculo) DO UPDATE SET titulo = EXCLUDED.titulo;

-- Hebreos
INSERT INTO pericopas (libro_id, capitulo, versiculo, titulo)
SELECT l.id, d.cap, d.ver, d.titulo
FROM libros l
JOIN (VALUES
  (1, 1, 'Dios nos ha hablado por el Hijo'),
  (1, 5, 'El Hijo, superior a los ángeles'),
  (2, 1, 'No descuidar la salvación'),
  (2, 5, 'Jesús, semejante a sus hermanos'),
  (3, 1, 'Jesús, superior a Moisés'),
  (3, 7, 'No endurecer el corazón'),
  (4, 1, 'El reposo del pueblo de Dios'),
  (4, 14, 'Jesús, el gran sumo sacerdote'),
  (5, 1, 'El sacerdocio de Cristo'),
  (5, 11, 'Advertencia contra la inmadurez'),
  (6, 1, 'Avanzar a la madurez'),
  (6, 13, 'La certeza de la promesa de Dios'),
  (7, 1, 'Melquisedec'),
  (7, 11, 'Otro sacerdote según Melquisedec'),
  (8, 1, 'El sumo sacerdote del nuevo pacto'),
  (9, 1, 'El santuario terrenal'),
  (9, 11, 'La sangre de Cristo'),
  (10, 1, 'El sacrificio único de Cristo'),
  (10, 19, 'Acerquémonos con fe'),
  (10, 32, 'Perseverar en la fe'),
  (11, 1, 'La fe'),
  (11, 4, 'Los héroes de la fe'),
  (11, 32, 'Más héroes de la fe'),
  (12, 1, 'Corramos con paciencia'),
  (12, 4, 'La disciplina de Dios'),
  (12, 18, 'No rechacéis al que habla'),
  (13, 1, 'Exhortaciones finales'),
  (13, 20, 'Bendición final')
) AS d(cap, ver, titulo) ON TRUE
WHERE l.orden = 58
ON CONFLICT (libro_id, capitulo, versiculo) DO UPDATE SET titulo = EXCLUDED.titulo;

-- Apocalipsis
INSERT INTO pericopas (libro_id, capitulo, versiculo, titulo)
SELECT l.id, d.cap, d.ver, d.titulo
FROM libros l
JOIN (VALUES
  (1, 1, 'Introducción y saludo'),
  (1, 9, 'Visión de Cristo glorificado'),
  (2, 1, 'Carta a la iglesia de Éfeso'),
  (2, 8, 'Carta a la iglesia de Esmirna'),
  (2, 12, 'Carta a la iglesia de Pérgamo'),
  (2, 18, 'Carta a la iglesia de Tiatira'),
  (3, 1, 'Carta a la iglesia de Sardis'),
  (3, 7, 'Carta a la iglesia de Filadelfia'),
  (3, 14, 'Carta a la iglesia de Laodicea'),
  (4, 1, 'El trono en el cielo'),
  (5, 1, 'El libro sellado y el Cordero'),
  (6, 1, 'Los seis primeros sellos'),
  (7, 1, 'Los sellados de Israel'),
  (7, 9, 'La multitud vestida de blanco'),
  (8, 1, 'El séptimo sello y las primeras trompetas'),
  (9, 1, 'La quinta y la sexta trompeta'),
  (10, 1, 'El ángel y el librito'),
  (11, 1, 'Los dos testigos'),
  (11, 15, 'La séptima trompeta'),
  (12, 1, 'La mujer y el dragón'),
  (13, 1, 'La bestia que sube del mar'),
  (13, 11, 'La bestia que sube de la tierra'),
  (14, 1, 'El Cordero y los ciento cuarenta y cuatro mil'),
  (14, 6, 'Los tres ángeles'),
  (14, 14, 'La siega de la tierra'),
  (15, 1, 'Los siete ángeles con las plagas'),
  (16, 1, 'Las siete copas de la ira'),
  (17, 1, 'La gran ramera'),
  (18, 1, 'La caída de Babilonia'),
  (19, 1, 'Alabanza en el cielo'),
  (19, 11, 'El jinete del caballo blanco'),
  (20, 1, 'Los mil años'),
  (20, 11, 'El juicio ante el gran trono blanco'),
  (21, 1, 'Cielo nuevo y tierra nueva'),
  (21, 9, 'La nueva Jerusalén'),
  (22, 1, 'El río de agua de vida'),
  (22, 6, 'Palabras finales')
) AS d(cap, ver, titulo) ON TRUE
WHERE l.orden = 66
ON CONFLICT (libro_id, capitulo, versiculo) DO UPDATE SET titulo = EXCLUDED.titulo;

SELECT l.orden, l.nombre, COUNT(p.id) AS filas
FROM libros l
LEFT JOIN pericopas p ON p.libro_id = l.id
WHERE l.orden IN (17, 21, 28, 38, 45, 46, 58, 66)
GROUP BY l.orden, l.nombre ORDER BY l.orden;
