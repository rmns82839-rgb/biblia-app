INSERT INTO pericopas (libro_id, capitulo, versiculo, titulo)
SELECT l.id, d.cap, d.ver, d.titulo
FROM libros l
JOIN (VALUES
  (1, 1, 'Ana ora por un hijo'),
  (1, 19, 'Nace Samuel'),
  (2, 1, 'El cántico de Ana'),
  (2, 12, 'Los hijos de Elí'),
  (2, 27, 'Profecía contra la casa de Elí'),
  (3, 1, 'Dios llama a Samuel'),
  (4, 1, 'El arca es capturada'),
  (5, 1, 'El arca entre los filisteos'),
  (6, 1, 'El arca regresa a Israel'),
  (7, 1, 'Samuel juzga a Israel'),
  (8, 1, 'Israel pide un rey'),
  (9, 1, 'Saúl busca las asnas'),
  (10, 1, 'Samuel unge a Saúl'),
  (10, 17, 'Saúl es proclamado rey'),
  (11, 1, 'Saúl vence a los amonitas'),
  (12, 1, 'El discurso de despedida de Samuel'),
  (13, 1, 'Saúl desobedece en Gilgal'),
  (14, 1, 'Jonatán ataca a los filisteos'),
  (14, 24, 'El juramento de Saúl'),
  (15, 1, 'Saúl desobedece contra Amalec'),
  (16, 1, 'David es ungido rey'),
  (16, 14, 'David sirve a Saúl'),
  (17, 1, 'David y Goliat'),
  (18, 1, 'Saúl teme a David'),
  (19, 1, 'Saúl intenta matar a David'),
  (20, 1, 'David y Jonatán'),
  (21, 1, 'David huye a Nob'),
  (22, 1, 'David en la cueva de Adulam'),
  (23, 1, 'David libra a Keila'),
  (24, 1, 'David perdona la vida a Saúl'),
  (25, 1, 'Nabal y Abigail'),
  (26, 1, 'David perdona otra vez a Saúl'),
  (27, 1, 'David entre los filisteos'),
  (28, 1, 'Saúl y la adivina de Endor'),
  (29, 1, 'Los filisteos rechazan a David'),
  (30, 1, 'David derrota a los amalecitas'),
  (31, 1, 'Muerte de Saúl')
) AS d(cap, ver, titulo) ON TRUE
WHERE l.orden = 9
ON CONFLICT (libro_id, capitulo, versiculo) DO UPDATE SET titulo = EXCLUDED.titulo;

INSERT INTO pericopas (libro_id, capitulo, versiculo, titulo)
SELECT l.id, d.cap, d.ver, d.titulo
FROM libros l
JOIN (VALUES
  (1, 1, 'David llora a Saúl y a Jonatán'),
  (2, 1, 'David es hecho rey de Judá'),
  (3, 1, 'Abner pasa al bando de David'),
  (4, 1, 'Muerte de Is-boset'),
  (5, 1, 'David rey de todo Israel'),
  (6, 1, 'El arca llega a Jerusalén'),
  (7, 1, 'El pacto de Dios con David'),
  (8, 1, 'Las victorias de David'),
  (9, 1, 'David y Mefi-boset'),
  (10, 1, 'La guerra contra los amonitas'),
  (11, 1, 'David y Betsabé'),
  (12, 1, 'Natán reprende a David'),
  (12, 26, 'La conquista de Rabá'),
  (13, 1, 'Amnón y Tamar'),
  (13, 23, 'Absalón mata a Amnón'),
  (14, 1, 'Absalón vuelve a Jerusalén'),
  (15, 1, 'La conspiración de Absalón'),
  (15, 13, 'David huye de Jerusalén'),
  (16, 1, 'Siba y Simei'),
  (16, 15, 'Absalón entra en Jerusalén'),
  (17, 1, 'El consejo de Husai'),
  (18, 1, 'Muerte de Absalón'),
  (19, 1, 'David vuelve a Jerusalén'),
  (20, 1, 'La rebelión de Seba'),
  (21, 1, 'La venganza de los gabaonitas'),
  (21, 15, 'Guerras contra los filisteos'),
  (22, 1, 'El cántico de David'),
  (23, 1, 'Las últimas palabras de David'),
  (23, 8, 'Los valientes de David'),
  (24, 1, 'El censo y la plaga')
) AS d(cap, ver, titulo) ON TRUE
WHERE l.orden = 10
ON CONFLICT (libro_id, capitulo, versiculo) DO UPDATE SET titulo = EXCLUDED.titulo;

INSERT INTO pericopas (libro_id, capitulo, versiculo, titulo)
SELECT l.id, d.cap, d.ver, d.titulo
FROM libros l
JOIN (VALUES
  (1, 1, 'Adonías se proclama rey'),
  (1, 28, 'Salomón es ungido rey'),
  (2, 1, 'Las últimas instrucciones de David'),
  (2, 13, 'Salomón consolida el reino'),
  (3, 1, 'Salomón pide sabiduría'),
  (3, 16, 'El juicio de Salomón'),
  (4, 1, 'Los oficiales de Salomón'),
  (5, 1, 'Preparativos para el templo'),
  (6, 1, 'Salomón construye el templo'),
  (7, 1, 'El palacio de Salomón'),
  (7, 13, 'Los utensilios del templo'),
  (8, 1, 'La dedicación del templo'),
  (9, 1, 'Dios se aparece a Salomón'),
  (9, 10, 'Otras obras de Salomón'),
  (10, 1, 'La reina de Sabá'),
  (11, 1, 'Salomón se aparta de Dios'),
  (11, 14, 'Los adversarios de Salomón'),
  (11, 26, 'Jeroboam y el profeta Ahías'),
  (12, 1, 'El reino se divide'),
  (12, 25, 'Los becerros de oro'),
  (13, 1, 'El profeta de Judá'),
  (14, 1, 'Profecía contra Jeroboam'),
  (14, 21, 'Roboam rey de Judá'),
  (15, 1, 'Abiam y Asa reinan en Judá'),
  (15, 25, 'Nadab y Baasa reinan en Israel'),
  (16, 1, 'Profecía contra Baasa'),
  (16, 29, 'Acab rey de Israel'),
  (17, 1, 'Elías anuncia la sequía'),
  (17, 8, 'Elías y la viuda de Sarepta'),
  (18, 1, 'Elías en el monte Carmelo'),
  (19, 1, 'Elías huye a Horeb'),
  (19, 19, 'Llamamiento de Eliseo'),
  (20, 1, 'Acab vence a Ben-adad'),
  (21, 1, 'La viña de Nabot'),
  (22, 1, 'Micaías profetiza contra Acab'),
  (22, 41, 'Josafat y Ocozías')
) AS d(cap, ver, titulo) ON TRUE
WHERE l.orden = 11
ON CONFLICT (libro_id, capitulo, versiculo) DO UPDATE SET titulo = EXCLUDED.titulo;

INSERT INTO pericopas (libro_id, capitulo, versiculo, titulo)
SELECT l.id, d.cap, d.ver, d.titulo
FROM libros l
JOIN (VALUES
  (1, 1, 'Elías y Ocozías'),
  (2, 1, 'Elías es llevado al cielo'),
  (2, 19, 'Eliseo sana las aguas'),
  (3, 1, 'Joram y la guerra contra Moab'),
  (4, 1, 'El aceite de la viuda'),
  (4, 8, 'El hijo de la sunamita'),
  (4, 38, 'La olla de la muerte'),
  (5, 1, 'Naamán el leproso'),
  (6, 1, 'El hacha que flotó'),
  (6, 8, 'Eliseo y los sirios'),
  (6, 24, 'El sitio de Samaria'),
  (7, 1, 'El fin del sitio'),
  (8, 1, 'La sunamita recupera sus tierras'),
  (8, 16, 'Joram y Ocozías reinan en Judá'),
  (9, 1, 'Jehú es ungido rey'),
  (9, 30, 'Muerte de Jezabel'),
  (10, 1, 'Jehú destruye la casa de Acab'),
  (11, 1, 'Atalía y el joven Joás'),
  (12, 1, 'Joás repara el templo'),
  (13, 1, 'Joacaz y Joás reinan en Israel'),
  (13, 14, 'Muerte de Eliseo'),
  (14, 1, 'Amasías rey de Judá'),
  (14, 23, 'Jeroboam II rey de Israel'),
  (15, 1, 'Azarías y los últimos reyes de Israel'),
  (16, 1, 'Acaz rey de Judá'),
  (17, 1, 'Caída de Samaria'),
  (17, 24, 'Los colonos extranjeros'),
  (18, 1, 'Ezequías rey de Judá'),
  (18, 13, 'Senaquerib invade Judá'),
  (19, 1, 'Isaías anima a Ezequías'),
  (20, 1, 'La enfermedad de Ezequías'),
  (20, 12, 'Los mensajeros de Babilonia'),
  (21, 1, 'Manasés rey de Judá'),
  (21, 19, 'Amón rey de Judá'),
  (22, 1, 'Josías halla el libro de la ley'),
  (23, 1, 'Josías renueva el pacto'),
  (23, 31, 'Los últimos reyes de Judá'),
  (24, 1, 'Nabucodonosor domina a Judá'),
  (25, 1, 'Caída de Jerusalén'),
  (25, 27, 'Joaquín es liberado')
) AS d(cap, ver, titulo) ON TRUE
WHERE l.orden = 12
ON CONFLICT (libro_id, capitulo, versiculo) DO UPDATE SET titulo = EXCLUDED.titulo;

INSERT INTO pericopas (libro_id, capitulo, versiculo, titulo)
SELECT l.id, d.cap, d.ver, d.titulo
FROM libros l
JOIN (VALUES
  (1, 1, 'De Adán a Abraham'),
  (1, 28, 'Los descendientes de Abraham'),
  (2, 1, 'Los hijos de Israel'),
  (3, 1, 'Los hijos de David'),
  (4, 1, 'Más descendientes de Judá'),
  (5, 1, 'Rubén, Gad y Manasés'),
  (6, 1, 'Los hijos de Leví'),
  (7, 1, 'Isacar, Benjamín y otras tribus'),
  (8, 1, 'Los descendientes de Benjamín'),
  (9, 1, 'Los habitantes de Jerusalén'),
  (10, 1, 'Muerte de Saúl'),
  (11, 1, 'David es proclamado rey'),
  (11, 10, 'Los valientes de David'),
  (12, 1, 'Los que se unieron a David'),
  (13, 1, 'Se intenta traer el arca'),
  (14, 1, 'David se establece en Jerusalén'),
  (15, 1, 'El arca llega a Jerusalén'),
  (16, 1, 'El cántico de acción de gracias'),
  (17, 1, 'El pacto con David'),
  (18, 1, 'Las victorias de David'),
  (19, 1, 'La guerra contra Amón'),
  (20, 1, 'La conquista de Rabá'),
  (21, 1, 'El censo de David'),
  (22, 1, 'Preparativos para el templo'),
  (23, 1, 'Los levitas'),
  (24, 1, 'Las clases de los sacerdotes'),
  (25, 1, 'Los cantores del templo'),
  (26, 1, 'Porteros y tesoreros'),
  (27, 1, 'La organización del reino'),
  (28, 1, 'David instruye a Salomón'),
  (29, 1, 'Las ofrendas para el templo'),
  (29, 10, 'La oración de David'),
  (29, 26, 'Muerte de David')
) AS d(cap, ver, titulo) ON TRUE
WHERE l.orden = 13
ON CONFLICT (libro_id, capitulo, versiculo) DO UPDATE SET titulo = EXCLUDED.titulo;

INSERT INTO pericopas (libro_id, capitulo, versiculo, titulo)
SELECT l.id, d.cap, d.ver, d.titulo
FROM libros l
JOIN (VALUES
  (1, 1, 'Salomón pide sabiduría'),
  (2, 1, 'Preparativos para el templo'),
  (3, 1, 'La construcción del templo'),
  (5, 1, 'El arca entra en el templo'),
  (6, 1, 'La oración de dedicación'),
  (7, 1, 'Dios acepta el templo'),
  (8, 1, 'Otras obras de Salomón'),
  (9, 1, 'La reina de Sabá visita a Salomón'),
  (9, 29, 'Muerte de Salomón'),
  (10, 1, 'El reino se divide'),
  (11, 1, 'Roboam fortifica Judá'),
  (12, 1, 'Sisac invade Judá'),
  (13, 1, 'Abías vence a Jeroboam'),
  (14, 1, 'Asa reforma Judá'),
  (16, 1, 'Asa y Baasa'),
  (17, 1, 'Josafat reina en Judá'),
  (18, 1, 'Micaías profetiza contra Acab'),
  (19, 1, 'Josafat nombra jueces'),
  (20, 1, 'Victoria sobre Moab y Amón'),
  (21, 1, 'Joram rey de Judá'),
  (22, 1, 'Ocozías y Atalía'),
  (23, 1, 'Joiada corona a Joás'),
  (24, 1, 'Joás repara el templo'),
  (25, 1, 'Amasías rey de Judá'),
  (26, 1, 'Uzías rey de Judá'),
  (27, 1, 'Jotam rey de Judá'),
  (28, 1, 'Acaz rey de Judá'),
  (29, 1, 'Ezequías purifica el templo'),
  (30, 1, 'La Pascua de Ezequías'),
  (31, 1, 'Las reformas de Ezequías'),
  (32, 1, 'Senaquerib invade Judá'),
  (33, 1, 'Manasés rey de Judá'),
  (33, 21, 'Amón rey de Judá'),
  (34, 1, 'Josías reforma el país'),
  (34, 14, 'Se halla el libro de la ley'),
  (35, 1, 'La Pascua de Josías'),
  (36, 1, 'Los últimos reyes de Judá'),
  (36, 17, 'Caída de Jerusalén'),
  (36, 22, 'El decreto de Ciro')
) AS d(cap, ver, titulo) ON TRUE
WHERE l.orden = 14
ON CONFLICT (libro_id, capitulo, versiculo) DO UPDATE SET titulo = EXCLUDED.titulo;

INSERT INTO pericopas (libro_id, capitulo, versiculo, titulo)
SELECT l.id, d.cap, d.ver, d.titulo
FROM libros l
JOIN (VALUES
  (1, 1, 'La amada y el amado'),
  (2, 8, 'La voz del amado'),
  (3, 1, 'La búsqueda del amado'),
  (3, 6, 'La boda de Salomón'),
  (4, 1, 'La belleza de la amada'),
  (5, 2, 'El sueño de la amada'),
  (6, 1, 'El amado y la amada'),
  (7, 1, 'La alabanza de la amada'),
  (8, 5, 'El poder del amor')
) AS d(cap, ver, titulo) ON TRUE
WHERE l.orden = 22
ON CONFLICT (libro_id, capitulo, versiculo) DO UPDATE SET titulo = EXCLUDED.titulo;

INSERT INTO pericopas (libro_id, capitulo, versiculo, titulo)
SELECT l.id, d.cap, d.ver, d.titulo
FROM libros l
JOIN (VALUES
  (1, 1, 'Jerusalén desolada'),
  (2, 1, 'La ira del Señor'),
  (3, 1, 'El lamento y la esperanza'),
  (3, 22, 'Grandes son sus misericordias'),
  (4, 1, 'El sitio y la caída'),
  (5, 1, 'Oración por la restauración')
) AS d(cap, ver, titulo) ON TRUE
WHERE l.orden = 25
ON CONFLICT (libro_id, capitulo, versiculo) DO UPDATE SET titulo = EXCLUDED.titulo;

INSERT INTO pericopas (libro_id, capitulo, versiculo, titulo)
SELECT l.id, d.cap, d.ver, d.titulo
FROM libros l
JOIN (VALUES
  (1, 1, 'Daniel en Babilonia'),
  (2, 1, 'El sueño de Nabucodonosor'),
  (3, 1, 'La estatua de oro y el horno de fuego'),
  (4, 1, 'El sueño del gran árbol'),
  (5, 1, 'El banquete de Belsasar'),
  (6, 1, 'Daniel en el foso de los leones'),
  (7, 1, 'Las cuatro bestias'),
  (8, 1, 'El carnero y el macho cabrío'),
  (9, 1, 'La oración de Daniel'),
  (9, 20, 'Las setenta semanas'),
  (10, 1, 'La visión junto al Tigris'),
  (11, 1, 'Los reyes del norte y del sur'),
  (12, 1, 'El tiempo del fin')
) AS d(cap, ver, titulo) ON TRUE
WHERE l.orden = 27
ON CONFLICT (libro_id, capitulo, versiculo) DO UPDATE SET titulo = EXCLUDED.titulo;

SELECT l.orden, l.nombre, COUNT(p.id) AS filas
FROM libros l
LEFT JOIN pericopas p ON p.libro_id = l.id
WHERE l.orden IN (9,10,11,12,13,14,22,25,27)
GROUP BY l.orden, l.nombre ORDER BY l.orden;
