-- =========================================================================
-- RELATIONAL DATABASE SCHEMA: OTAKAR ŠEVČÍK CATALOG
-- =========================================================================

-- 1. Table: work_categories
-- Defines the primary classification type ('School', 'Studies', 'Variations', 'Piece', etc.)
CREATE TABLE work_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(50) UNIQUE NOT NULL
);

-- 2. Table: opuses
-- Stores primary opus-level metadata
CREATE TABLE opuses (
    opus_id VARCHAR(10) PRIMARY KEY,          -- e.g., 'Op.1', 'Op.2', 'Op.10a'
    title VARCHAR(255) NOT NULL,              -- e.g., 'School of Violin Technique'
    category_id INT REFERENCES work_categories(category_id),
    publication_status VARCHAR(50),           -- 'Published', 'Manuscript'
    publication_year_start INT,               -- e.g., 1881
    publication_year_end INT,                 -- e.g., 1894
    original_publisher VARCHAR(100),          -- e.g., 'Bosworth & Co.'
    notes TEXT
);

-- 3. Table: books
-- Stores books, parts, or sections under each opus
CREATE TABLE books (
    book_id SERIAL PRIMARY KEY,
    opus_id VARCHAR(10) REFERENCES opuses(opus_id) ON DELETE CASCADE,
    book_number INT,                          -- Book or part number
    title VARCHAR(255),                       -- Subtitle or description
    publication_year INT,
    publisher VARCHAR(100)
);

-- 4. Table: opus_parts
-- Captures higher-level subdivisions within an opus (e.g., the 6 parts of Op. 2)
CREATE TABLE opus_parts (
    part_id SERIAL PRIMARY KEY,
    opus_id VARCHAR(10) REFERENCES opuses(opus_id) ON DELETE CASCADE,
    part_number INT,
    part_title VARCHAR(255) NOT NULL,
    description TEXT
);

-- 5. Table: exercise_ranges
-- Maps specific exercise numbers or ranges to their respective parts
CREATE TABLE exercise_ranges (
    range_id SERIAL PRIMARY KEY,
    part_id INT REFERENCES opus_parts(part_id) ON DELETE CASCADE,
    start_exercise_no INT,
    end_exercise_no INT,
    focus_area VARCHAR(255)
);

-- 6. Table: opus_subsections
-- Captures detailed hierarchical breakdowns below books/parts (e.g., Op. 11 Part 3)
CREATE TABLE opus_subsections (
    subsection_id SERIAL PRIMARY KEY,
    part_id INT REFERENCES opus_parts(part_id) ON DELETE CASCADE,
    subsection_code VARCHAR(50),
    title VARCHAR(255) NOT NULL,
    description TEXT
);

-- 7. Table: technical_elements
-- Maps specific technical focus areas (finger patterns, open strings)
CREATE TABLE technical_elements (
    element_id SERIAL PRIMARY KEY,
    subsection_id INT REFERENCES opus_subsections(subsection_id) ON DELETE CASCADE,
    exercise_number INT,
    finger_pattern VARCHAR(100),
    auxiliary_feature VARCHAR(255)
);

-- 8. Table: chord_variations
-- Stocke les structures d'accords et variations enharmoniques (Op. 11 Part 4)
CREATE TABLE chord_variations (
    variation_id SERIAL PRIMARY KEY,
    subsection_id INT REFERENCES opus_subsections(subsection_id) ON DELETE CASCADE,
    exercise_code VARCHAR(50),
    item_label VARCHAR(20),
    chord_type VARCHAR(100),
    harmonic_motion VARCHAR(255),
    enharmonic_shift BOOLEAN
);

-- 9. Table: volume_sections
-- Permet de diviser un volume en sections thématiques (Op. 6)
CREATE TABLE volume_sections (
    section_id SERIAL PRIMARY KEY,
    book_id INT REFERENCES books(book_id) ON DELETE CASCADE,
    section_title VARCHAR(255) NOT NULL,
    start_item_no INT,
    end_item_no INT
);

-- 10. Table: volume_exercises
-- Enregistre chaque exercice individuel d'un volume
CREATE TABLE volume_exercises (
    exercise_id SERIAL PRIMARY KEY,
    section_id INT REFERENCES volume_sections(section_id) ON DELETE CASCADE,
    exercise_number VARCHAR(20) NOT NULL,
    exercise_name VARCHAR(255),
    description TEXT
);

-- 11. Table: position_exercises
-- Classe les exercices par position de main gauche (Op. 7 & Op. 6 Vol 7)
CREATE TABLE position_exercises (
    exercise_id SERIAL PRIMARY KEY,
    book_id INT REFERENCES books(book_id) ON DELETE CASCADE,
    position_number INT,
    exercise_number INT,
    exercise_title VARCHAR(255),
    technical_focus VARCHAR(255)
);

-- 12. Table: items_and_studies
-- Stores individual pieces, exercises, variations, or analytical study items
CREATE TABLE items_and_studies (
    item_id SERIAL PRIMARY KEY,
    opus_id VARCHAR(10) REFERENCES opuses(opus_id) ON DELETE CASCADE,
    book_id INT REFERENCES books(book_id) ON DELETE SET NULL,
    item_number INT,
    name VARCHAR(255) NOT NULL,
    technical_focus VARCHAR(255),
    dedication VARCHAR(100)
);

-- 13. Table: transcriptions_and_arrangements
-- Handles secondary arrangements across instruments (cello, piano)
CREATE TABLE transcriptions_and_arrangements (
    transcription_id SERIAL PRIMARY KEY,
    opus_id VARCHAR(10) REFERENCES opuses(opus_id) ON DELETE CASCADE,
    instrument VARCHAR(50) NOT NULL,
    arranger VARCHAR(100) NOT NULL,
    publication_year INT,
    publisher VARCHAR(100)
);


-- =========================================================================
-- SQL INSERTS FOR THE 8 DISCUSSED OPUSES
-- =========================================================================

-- Insert Categories
INSERT INTO work_categories (category_name) VALUES ('School'), ('Studies'), ('Variations'), ('Piece'), ('Analytical Study');


-- -------------------------------------------------------------------------
-- OPUS 1: School of Violin Technique
-- -------------------------------------------------------------------------
INSERT INTO opuses (opus_id, title, category_id, publication_status, publication_year_start, original_publisher) 
VALUES ('Op.1', 'School of Violin Technique', 1, 'Published', 1881, 'Bosworth & Co.');

INSERT INTO books (opus_id, book_number, title, publication_year) VALUES 
('Op.1', 1, 'Exercises in 1st Position', 1881),
('Op.1', 2, 'Exercises in the 2nd, 3rd, 4th, 5th, 6th, and 7th positions', 1881),
('Op.1', 3, 'Exercises on the shift combining various positions', 1881),
('Op.1', 4, 'Exercises in double, triple, and quadruple stoppings, pizzicato, and harmonics', 1881);


-- -------------------------------------------------------------------------
-- OPUS 2: School of Bowing Technique (with Cello Transcription)
-- -------------------------------------------------------------------------
INSERT INTO opuses (opus_id, title, category_id, publication_status, publication_year_start, original_publisher, notes) 
VALUES ('Op.2', 'School of Bowing Technique (Schule der Bogentechnik)', 1, 'Published', 1894, 'Hug (Prague branch)', 'Includes alternative German and French titles.');

INSERT INTO opus_parts (opus_id, part_number, part_title, description) VALUES 
('Op.2', 1, 'Part I', 'Exercises for the right arm'),
('Op.2', 2, 'Part II', 'Preparatory exercises. Rhythmic exercises & dividing of the bow-length. Detached & hopping styles of bowing. Exercise in sustained tones and in economising the bow-length'),
('Op.2', 3, 'Part III', 'Exercises for the wrist'),
('Op.2', 4, 'Part IV', 'Exercises for developing suppleness of the wrist'),
('Op.2', 5, 'Part V', 'Wrist exercise'),
('Op.2', 6, 'Part VI', 'Exercises for developing the power of the wrist');

INSERT INTO exercise_ranges (part_id, start_exercise_no, end_exercise_no, focus_area) VALUES 
((SELECT part_id FROM opus_parts WHERE opus_id='Op.2' AND part_number=1), 1, 12, 'Exercises for the right arm'),
((SELECT part_id FROM opus_parts WHERE opus_id='Op.2' AND part_number=2), 13, 28, 'Rhythmic exercises, bow-length division, detached & hopping bowing'),
((SELECT part_id FROM opus_parts WHERE opus_id='Op.2' AND part_number=3), 29, 30, 'Exercises for the wrist'),
((SELECT part_id FROM opus_parts WHERE opus_id='Op.2' AND part_number=4), 31, 36, 'Developing suppleness of the wrist'),
((SELECT part_id FROM opus_parts WHERE opus_id='Op.2' AND part_number=5), 37, 37, 'Single exercise'),
((SELECT part_id FROM opus_parts WHERE opus_id='Op.2' AND part_number=6), 38, 38, 'Developing the power of the wrist');

INSERT INTO transcriptions_and_arrangements (opus_id, instrument, arranger, publication_year, publisher) 
VALUES ('Op.2', 'Violoncello', 'L. R. Feuillard', 1904, 'Bosworth');


-- -------------------------------------------------------------------------
-- OPUS 4: Expansion of the Fingers
-- -------------------------------------------------------------------------
INSERT INTO opuses (opus_id, title, category_id, publication_status, publication_year_start, original_publisher, notes) 
VALUES ('Op.4', 'Expansion of the Fingers', 1, 'Manuscript', 1999, 'ARCO IRIS', 'Compiled and introduced by Prof. J. Foltýn');


-- -------------------------------------------------------------------------
-- OPUS 6: Violin School for Beginners (Volumes 4 and 7)
-- -------------------------------------------------------------------------
INSERT INTO opuses (opus_id, title, category_id, publication_status, publication_year_start, original_publisher) 
VALUES ('Op.6', 'Violin School for Beginners (Halbtonsystem)', 1, 'Published', 1904, 'Bosworth & Co.');

-- Vol 4
INSERT INTO books (opus_id, book_number, title, publication_year) 
VALUES ('Op.6', 4, 'Violin School for Beginners - Volume 4 (Halbtonsystem)', 1904);

INSERT INTO volume_sections (book_id, section_title, start_item_no, end_item_no) VALUES 
((SELECT book_id FROM books WHERE opus_id = 'Op.6' AND book_number = 4), 'Scale Studies', 1, 57),
((SELECT book_id FROM books WHERE opus_id = 'Op.6' AND book_number = 4), 'Studies in Various Keys', 58, 58);

INSERT INTO volume_exercises (section_id, exercise_number, exercise_name, description) VALUES 
((SELECT section_id FROM volume_sections WHERE section_title = 'Scale Studies' LIMIT 1), '1', 'Scale Study No. 1', 'Première étude de gamme'),
((SELECT section_id FROM volume_sections WHERE section_title = 'Scale Studies' LIMIT 1), '57', 'Scale Study No. 57', 'Dernière étude de gamme'),
((SELECT section_id FROM volume_sections WHERE section_title = 'Studies in Various Keys' LIMIT 1), '58', 'Study in Various Keys No. 58', 'Étude de synthèse en différentes tonalités');

-- Vol 7 (Part VII: Combining Positions)
INSERT INTO books (opus_id, book_number, title, publication_year) 
VALUES ('Op.6', 7, 'Violin School for Beginners - Volume 7: 5th position, combining the various positions', 1904);

INSERT INTO position_exercises (book_id, position_number, exercise_number, exercise_title, technical_focus) VALUES 
((SELECT book_id FROM books WHERE opus_id = 'Op.6' AND book_number = 7), 1, 1, 'Exercise 1 (1st and 2nd positions combined)', 'Transition et liaisons entre la 1re et la 2e position');


-- -------------------------------------------------------------------------
-- OPUS 7: Preparation for Trill Exercises (Part 2)
-- -------------------------------------------------------------------------
INSERT INTO opuses (opus_id, title, category_id, publication_status, publication_year_start, original_publisher) 
VALUES ('Op.7', 'Preparation for Trill Exercises and Development in Double Stopping', 2, 'Published', 1898, 'Bosworth');

INSERT INTO books (opus_id, book_number, title, publication_year) 
VALUES ('Op.7', 2, 'Preparation for Trill Exercises and Double Stopping - Part 2', 1898);

INSERT INTO position_exercises (book_id, position_number, exercise_number, exercise_title, technical_focus) VALUES 
((SELECT book_id FROM books WHERE opus_id = 'Op.7' AND book_number = 2), 2, 1, 'Exercise 1 in 2nd Position', 'Préparation au trille et doubles cordes'),
((SELECT book_id FROM books WHERE opus_id = 'Op.7' AND book_number = 2), 2, 2, 'Exercise 2 in 2nd Position', 'Développement en double stop'),
((SELECT book_id FROM books WHERE opus_id = 'Op.7' AND book_number = 2), 3, 3, 'Exercise 3 in 3rd Position', 'Transition et pose de doigts'),
((SELECT book_id FROM books WHERE opus_id = 'Op.7' AND book_number = 2), 3, 4, 'Exercise 4 in 3rd Position', 'Exercices de tierces et sixtes');


-- -------------------------------------------------------------------------
-- OPUS 10: 6 Czech Dances and Airs
-- -------------------------------------------------------------------------
INSERT INTO opuses (opus_id, title, category_id, publication_status, publication_year_start, publication_year_end, original_publisher) 
VALUES ('Op.10', '6 Czech Dances and Airs for violin and piano', 4, 'Published', 1898, 1903, 'Bosworth');

INSERT INTO items_and_studies (opus_id, item_number, name, dedication) VALUES 
('Op.10', 1, 'The girl with blue eyes (Holka modrooka)', 'J. Kubelík'),
('Op.10', 2, 'When I used to come to you', 'J. Kubelík'),
('Op.10', 6, 'Furiant', 'J. Kubelík');


-- -------------------------------------------------------------------------
-- OPUS 11: School of Intonation on an Harmonic Basis (Parts 3 & 4)
-- -------------------------------------------------------------------------
INSERT INTO opuses (opus_id, title, category_id, publication_status, publication_year_start, original_publisher) 
VALUES ('Op.11', 'School of Intonation on an Harmonic Basis', 1, 'Published', 1922, 'Harms, New York');

-- Part 3: Chromatic Shifting
INSERT INTO opus_parts (opus_id, part_number, part_title, description) 
VALUES ('Op.11', 3, 'Book 1, Part 3: Chromatic Shifting', 'Focuses on chromatic shifts using consecutive fingers and open string resonance.');

INSERT INTO opus_subsections (part_id, subsection_code, title, description) 
VALUES (
    (SELECT part_id FROM opus_parts WHERE opus_id = 'Op.11' AND part_number = 3),
    'Op.11_Book_1_Part_3_Chromatic_Shifting',
    'Chromatic Shifting (1st, 2nd, and 3rd fingers)',
    'Exercises utilizing chromatic glissando/shifts across fingers with open string accompaniment.'
);

INSERT INTO technical_elements (subsection_id, exercise_number, finger_pattern, auxiliary_feature) 
VALUES (
    (SELECT subsection_id FROM opus_subsections WHERE subsection_code = 'Op.11_Book_1_Part_3_Chromatic_Shifting'),
    1,
    '1st, 2nd, and 3rd fingers',
    'Chromatic sound combined with upper open string (corde à vide supérieure)'
);

-- Part 4: Dissonant Chords
INSERT INTO opus_parts (opus_id, part_number, part_title, description) 
VALUES ('Op.11', 4, 'Book 1, Part 4: Dissonant Chords', 'Étude des accords dissonants, des triades et des intervalles altérés.');

INSERT INTO opus_subsections (part_id, subsection_code, title, description) 
VALUES (
    (SELECT part_id FROM opus_parts WHERE opus_id = 'Op.11' AND part_number = 4),
    'Op.11_Book_1_Part_4_Disonant_Chord',
    'Partie IV: Accords dissonants et résolutions enharmoniques',
    'Accords de trois sons alternant avec la quinte diminuée et modifications enharmoniques.'
);

INSERT INTO chord_variations (subsection_id, exercise_code, item_label, chord_type, harmonic_motion, enharmonic_shift) VALUES 
((SELECT subsection_id FROM opus_subsections WHERE subsection_code = 'Op.11_Book_1_Part_4_Disonant_Chord'), 'Op.11_B1_P4_1', '1', 'Accord de trois sons', 'Alternance avec la quinte diminuée', FALSE),
((SELECT subsection_id FROM opus_subsections WHERE subsection_code = 'Op.11_Book_1_Part_4_Disonant_Chord'), 'Op.11_B1_P4_1a', '1a', 'Accord de trois sons', 'Variante avec changement enharmonique', TRUE),
((SELECT subsection_id FROM opus_subsections WHERE subsection_code = 'Op.11_Book_1_Part_4_Disonant_Chord'), 'Op.11_B1_P4_1b', '1b', 'Accord de trois sons', 'Variante rythmique et mélodique', TRUE),
((SELECT subsection_id FROM opus_subsections WHERE subsection_code = 'Op.11_Book_1_Part_4_Disonant_Chord'), 'Op.11_B1_P4_1c', '1c', 'Accord de trois sons', 'Extension de la résolution enharmonique', TRUE),
((SELECT subsection_id FROM opus_subsections WHERE subsection_code = 'Op.11_Book_1_Part_4_D_Chord_2'), 'Op.11_B1_P4_2', '2', 'Quinte diminuée / Accord dissonant', 'Développement harmonique suivant', FALSE);


-- -------------------------------------------------------------------------
-- OPUS 16: School of Interpretation for the Violin
-- -------------------------------------------------------------------------
INSERT INTO opuses (opus_id, title, category_id, publication_status, publication_year_start, publication_year_end, original_publisher) 
VALUES ('Op.16', 'School of Interpretation for the Violin', 1, 'Published', 1929, 1932, 'Oldřich Pazdírek');

INSERT INTO books (opus_id, book_number, title) VALUES 
('Op.16', 1, 'Part 1: Introduction to Solo Playing (1-30)'),
('Op.16', 2, 'Part 2: Introduction to Virtuoso Playing (31-45)');

INSERT INTO items_and_studies (opus_id, book_id, item_number, name, technical_focus) VALUES 
('Op.16', (SELECT book_id FROM books WHERE opus_id='Op.16' AND book_number=1), 1, 'Rode: Melody, Concerto No.6, 1st Movement', 'Styles of bowings on eighths'),
('Op.16', (SELECT book_id FROM books WHERE opus_id='Op.16' AND book_number=1), 3, 'Fiorillo: Andante, Etude No.13', 'Shifting of position in various forms'),
('Op.16', (SELECT book_id FROM books WHERE opus_id='Op.16' AND book_number=2), 40, 'Wieniawski: Scherzo-Tarantelle', 'Virtuoso bowing and coordination');
