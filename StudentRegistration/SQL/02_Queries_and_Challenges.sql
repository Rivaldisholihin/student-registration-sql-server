-- ============================================================
-- Kumpulan Query Pengujian, Challenge, & Mini Assignment Lab 1
-- ============================================================

USE StudentRegistrationDB;
GO

-- LAB 13: Melihat Data Programs
SELECT *
FROM Programs;
GO

-- LAB 17 & LAB 24 Challenge 1: Menampilkan Seluruh Mahasiswa
SELECT *
FROM Students;
GO

-- LAB 18: Menggabungkan Dua Tabel (INNER JOIN)
SELECT
    s.StudentId,
    s.NIM,
    s.Name,
    p.ProgramCode,
    p.ProgramName,
    s.BirthDate,
    s.PhoneNumber
FROM Students s
INNER JOIN Programs p
    ON s.ProgramId = p.ProgramId;
GO

-- LAB 24 Challenge 2: Tampilkan Mahasiswa Teknik Informatika
SELECT
    s.NIM,
    s.Name,
    p.ProgramName
FROM Students s
INNER JOIN Programs p
    ON s.ProgramId = p.ProgramId
WHERE p.ProgramCode = 'TI';
GO

-- LAB 24 Challenge 3: Hitung Jumlah Mahasiswa
SELECT COUNT(*) AS TotalMahasiswa
FROM Students;
GO

-- LAB 24 Challenge 4: Hitung Mahasiswa Berdasarkan Program Studi
SELECT
    p.ProgramName,
    COUNT(s.StudentId) AS JumlahMahasiswa
FROM Programs p
LEFT JOIN Students s
    ON p.ProgramId = s.ProgramId
GROUP BY
    p.ProgramId,
    p.ProgramName;
GO

-- Mini Assignment Lab 1: Query JOIN Diurutkan Berdasarkan Nama
SELECT
    s.NIM,
    s.Name,
    p.ProgramName,
    s.BirthDate,
    s.PhoneNumber
FROM Students s
INNER JOIN Programs p
    ON s.ProgramId = p.ProgramId
ORDER BY s.Name;
GO

-- ============================================================
-- PENGUJIAN CONSTRAINT (Uncomment untuk menguji error)
-- ============================================================

-- LAB 19: Pengujian Foreign Key (harus ditolak SQL Server)
/*
INSERT INTO Students (NIM, Name, ProgramId)
VALUES ('20231099', 'Test Student', 99);
*/

-- LAB 20: Pengujian UNIQUE NIM (harus ditolak SQL Server)
/*
INSERT INTO Students (NIM, Name, ProgramId)
VALUES ('20231001', 'Mahasiswa Duplikat', 1);
*/
