CREATE TABLE siswa (
    id SERIAL PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    umur INT,
    jurusan VARCHAR(50)
);

CREATE TABLE nilai (
    id SERIAL PRIMARY KEY,
    siswa_id INT REFERENCES siswa(id) ON DELETE CASCADE,
    mata_pelajaran VARCHAR(100),
    nilai INT
);

INSERT INTO siswa (nama, umur, jurusan) VALUES
('Andi', 16, 'IPA'),
('Budi', 17, 'IPS'),
('Citra', 16, 'IPA'),
('Dewi', 17, 'Bahasa'),
('Eko', 16, 'IPS');

INSERT INTO nilai (siswa_id, mata_pelajaran, nilai) VALUES
(1, 'Matematika', 85),
(1, 'Bahasa Inggris', 90),
(2, 'Matematika', 75),
(2, 'Ekonomi', 88),
(3, 'Fisika', 95),
(3, 'Kimia', 90),
(4, 'Bahasa Indonesia', 92),
(5, 'Sosiologi', 80);

SELECT * FROM siswa;
SELECT * FROM nilai;

SELECT nama
FROM siswa
WHERE jurusan = 'IPA';

-- Query SELECT, UPDATE, DELETE
SELECT s.nama, AVG(n.nilai) AS rata_nilai
FROM siswa s
JOIN nilai n ON s.id = n.siswa_id
GROUP BY s.nama
ORDER BY s.nama;

UPDATE siswa
SET jurusan = 'IPS'
WHERE nama = 'Andi';
SELECT * FROM siswa WHERE nama = 'Andi';

DELETE FROM nilai
WHERE id = 1;
SELECT * FROM nilai;

--update query


