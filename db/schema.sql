PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS recommendations;
DROP TABLE IF EXISTS shape_frame_compatibility;
DROP TABLE IF EXISTS eyeglass_frames;
DROP TABLE IF EXISTS brands;
DROP TABLE IF EXISTS face_analyses;
DROP TABLE IF EXISTS user_photos;
DROP TABLE IF EXISTS face_shapes;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL DEFAULT 'client',
    created_at DATE NOT NULL
);

CREATE TABLE face_shapes (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    code VARCHAR(30) NOT NULL UNIQUE,
    name_kk VARCHAR(80) NOT NULL,
    description TEXT NOT NULL
);

CREATE TABLE user_photos (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL,
    file_path VARCHAR(255) NOT NULL,
    image_width INTEGER NOT NULL,
    image_height INTEGER NOT NULL,
    uploaded_at TIMESTAMP NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE face_analyses (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    photo_id INTEGER NOT NULL UNIQUE,
    face_shape_id INTEGER NOT NULL,
    confidence_score REAL NOT NULL,
    pupillary_distance_mm REAL NOT NULL,
    analyzed_at TIMESTAMP NOT NULL,
    FOREIGN KEY (photo_id) REFERENCES user_photos(id) ON DELETE CASCADE,
    FOREIGN KEY (face_shape_id) REFERENCES face_shapes(id)
);

CREATE TABLE brands (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE,
    country VARCHAR(60) NOT NULL,
    website VARCHAR(150)
);

CREATE TABLE eyeglass_frames (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    brand_id INTEGER NOT NULL,
    model_name VARCHAR(100) NOT NULL,
    frame_type VARCHAR(50) NOT NULL,
    material VARCHAR(50) NOT NULL,
    color VARCHAR(40) NOT NULL,
    lens_width_mm INTEGER NOT NULL,
    bridge_width_mm INTEGER NOT NULL,
    price REAL NOT NULL,
    image_url VARCHAR(255) NOT NULL,
    is_available INTEGER NOT NULL DEFAULT 1,
    FOREIGN KEY (brand_id) REFERENCES brands(id)
);

CREATE TABLE shape_frame_compatibility (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    face_shape_id INTEGER NOT NULL,
    frame_id INTEGER NOT NULL,
    compatibility_score INTEGER NOT NULL,
    stylist_note VARCHAR(255),
    FOREIGN KEY (face_shape_id) REFERENCES face_shapes(id),
    FOREIGN KEY (frame_id) REFERENCES eyeglass_frames(id),
    UNIQUE (face_shape_id, frame_id)
);

CREATE TABLE recommendations (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    analysis_id INTEGER NOT NULL,
    frame_id INTEGER NOT NULL,
    rank_order INTEGER NOT NULL,
    is_favorite INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMP NOT NULL,
    FOREIGN KEY (analysis_id) REFERENCES face_analyses(id) ON DELETE CASCADE,
    FOREIGN KEY (frame_id) REFERENCES eyeglass_frames(id)
);

INSERT INTO users (full_name, email, password_hash, role, created_at) VALUES
('Дузельбаев Динмухаммед', 'dimash@example.kz', 'hash_pw_01', 'admin', '2026-10-01'),
('Ахметова Айгерим', 'aigerim@example.kz', 'hash_pw_02', 'client', '2026-10-05'),
('Серікбай Нұрлан', 'nurlan@example.kz', 'hash_pw_03', 'client', '2026-10-12'),
('Қасымова Мәдина', 'madina@example.kz', 'hash_pw_04', 'client', '2026-11-02'),
('Оспанов Ержан', 'erzhan@example.kz', 'hash_pw_05', 'client', '2026-11-15');

INSERT INTO face_shapes (code, name_kk, description) VALUES
('oval', 'Сопақша бет (Овал)', 'Маңдай мен иек пропорциялары теңгерімді, көптеген жақтаулар үйлеседі'),
('round', 'Дөңгелек бет', 'Бет ені мен ұзындығы шамалас, бұрышты және тікбұрышты жақтаулар ұсынылады'),
('square', 'Төртбұрышты бет', 'Маңдай мен жақ сүйектері айқын, жұмсақ дөңгеленген жақтаулар жарасады'),
('heart', 'Жүрек тәрізді бет', 'Маңдайы кең, иегі сүйірлеу келген бет пішіні'),
('diamond', 'Ромб тәрізді бет', 'Бет сүйектері кең, маңдайы мен иегі тарлау пішін');

INSERT INTO user_photos (user_id, file_path, image_width, image_height, uploaded_at) VALUES
(2, 'uploads/user2_photo1.jpg', 1080, 1440, '2026-11-20 10:15:00'),
(3, 'uploads/user3_photo1.jpg', 1200, 1600, '2026-11-20 11:30:00'),
(4, 'uploads/user4_photo1.jpg', 960, 1280, '2026-11-21 14:10:00'),
(5, 'uploads/user5_photo1.jpg', 1080, 1080, '2026-11-22 16:45:00'),
(2, 'uploads/user2_photo2.jpg', 1080, 1440, '2026-11-23 09:20:00');

INSERT INTO face_analyses (photo_id, face_shape_id, confidence_score, pupillary_distance_mm, analyzed_at) VALUES
(1, 1, 0.94, 62.5, '2026-11-20 10:15:03'),
(2, 2, 0.89, 65.0, '2026-11-20 11:30:04'),
(3, 3, 0.92, 61.0, '2026-11-21 14:10:02'),
(4, 4, 0.87, 64.0, '2026-11-22 16:45:05'),
(5, 1, 0.96, 62.5, '2026-11-23 09:20:02');

INSERT INTO brands (name, country, website) VALUES
('Ray-Ban', 'Италия', 'https://www.ray-ban.com'),
('Oakley', 'АҚШ', 'https://www.oakley.com'),
('Polaroid', 'Нидерланд', 'https://www.polaroid.com'),
('Carrera', 'Италия', 'https://www.carreraworld.com'),
('Vogue Eyewear', 'Италия', 'https://www.vogue-eyewear.com');

INSERT INTO eyeglass_frames (brand_id, model_name, frame_type, material, color, lens_width_mm, bridge_width_mm, price, image_url, is_available) VALUES
(1, 'RB5154 Clubmaster', 'Browline', 'Ацетат/Металл', 'Қара-алтын', 51, 21, 68000, 'img/frames/rb5154.png', 1),
(2, 'OX8046 Airdrop', 'Тікбұрышты', 'Пластик (O-Matter)', 'Күңгірт қара', 53, 18, 59000, 'img/frames/ox8046.png', 1),
(3, 'PLD D385', 'Дөңгелек', 'Титан', 'Күміс', 49, 20, 42000, 'img/frames/pld385.png', 1),
(4, 'Carrera 1114', 'Авиатор', 'Металл', 'Қола', 55, 17, 54000, 'img/frames/car1114.png', 1),
(5, 'VO5356 Cat-Eye', 'Мысық көз (Cat-Eye)', 'Ацетат', 'Қою қызыл', 52, 16, 47000, 'img/frames/vo5356.png', 1);

INSERT INTO shape_frame_compatibility (face_shape_id, frame_id, compatibility_score, stylist_note) VALUES
(1, 1, 95, 'Сопақша беттің табиғи теңгерімін айқындайды'),
(2, 2, 93, 'Тікбұрышты сызықтар дөңгелек бетті визуалды түрде созады'),
(3, 3, 91, 'Дөңгелек пішін бет бұрыштарын жұмсартады'),
(4, 5, 90, 'Жоғарғы сызықты теңестіріп, көзге назар аудартады'),
(1, 4, 88, 'Классикалық әмбебап үйлесім');

INSERT INTO recommendations (analysis_id, frame_id, rank_order, is_favorite, created_at) VALUES
(1, 1, 1, 1, '2026-11-20 10:15:04'),
(1, 4, 2, 0, '2026-11-20 10:15:04'),
(2, 2, 1, 1, '2026-11-20 11:30:05'),
(3, 3, 1, 0, '2026-11-21 14:10:03'),
(4, 5, 1, 1, '2026-11-22 16:45:06');
