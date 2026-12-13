-- ============================================================
-- HANDS-ON LAB 1: Membangun Database StudentRegistrationDB
-- Jalankan script ini di SQL Server Management Studio (SSMS)
-- ============================================================

-- LAB 09: Membuat Database
IF DB_ID('StudentRegistrationDB') IS NULL
BEGIN
    CREATE DATABASE StudentRegistrationDB;
END
GO

-- LAB 10: Menggunakan Database
USE StudentRegistrationDB;
GO

SELECT DB_NAME() AS CurrentDatabase;
GO

-- Hapus tabel jika sudah ada (agar script aman dijalankan ulang)
IF OBJECT_ID('dbo.Students', 'U') IS NOT NULL
    DROP TABLE dbo.Students;
GO

IF OBJECT_ID('dbo.Programs', 'U') IS NOT NULL
    DROP TABLE dbo.Programs;
GO

-- LAB 11: Membuat Tabel Programs
CREATE TABLE Programs
(
    ProgramId INT IDENTITY(1,1)
        CONSTRAINT PK_Programs PRIMARY KEY,

    ProgramCode VARCHAR(20) NOT NULL
        CONSTRAINT UQ_Programs_ProgramCode UNIQUE,

    ProgramName VARCHAR(100) NOT NULL,

    IsActive BIT NOT NULL
        CONSTRAINT DF_Programs_IsActive DEFAULT 1,

    CreatedAt DATETIME2 NOT NULL
        CONSTRAINT DF_Programs_CreatedAt DEFAULT SYSDATETIME()
);
GO

-- LAB 12: Memasukkan Data Program Studi
INSERT INTO Programs
(
    ProgramCode,
    ProgramName
)
VALUES
('TI', 'Teknik Informatika'),
('SI', 'Sistem Informasi'),
('MNJ', 'Manajemen'),
('TE', 'Teknik Elektro'),
('DKV', 'Desain Komunikasi Visual');
GO

-- LAB 14: Membuat Tabel Students
CREATE TABLE Students
(
    StudentId INT IDENTITY(1,1)
        CONSTRAINT PK_Students PRIMARY KEY,

    NIM VARCHAR(20) NOT NULL
        CONSTRAINT UQ_Students_NIM UNIQUE,

    Name VARCHAR(100) NOT NULL,

    ProgramId INT NOT NULL,

    BirthDate DATE NULL,

    Address VARCHAR(250) NULL,

    PhoneNumber VARCHAR(20) NULL,

    CreatedAt DATETIME2 NOT NULL
        CONSTRAINT DF_Students_CreatedAt DEFAULT SYSDATETIME(),

    UpdatedAt DATETIME2 NULL,

    CONSTRAINT FK_Students_Programs
        FOREIGN KEY (ProgramId)
        REFERENCES Programs(ProgramId)
);
GO

-- LAB 16: Memasukkan 5 Data Mahasiswa Awal
INSERT INTO Students
(
    NIM,
    Name,
    ProgramId,
    BirthDate,
    Address,
    PhoneNumber
)
VALUES
(
    '20231001',
    'Ahmad Rizki',
    1,
    '2003-03-12',
    'Jl. Merdeka No. 123, Surabaya',
    '081234567890'
),
(
    '20231002',
    'Siti Aisyah',
    2,
    '2004-07-21',
    'Jl. Diponegoro No. 45, Surabaya',
    '082233445566'
),
(
    '20231003',
    'Budi Santoso',
    1,
    '2003-11-05',
    'Jl. Ahmad Yani No. 10, Surabaya',
    '081355667788'
),
(
    '20231004',
    'Citra Lestari',
    3,
    '2004-01-18',
    'Jl. Darmo No. 20, Surabaya',
    '089900112233'
),
(
    '20231005',
    'Dimas Prayoga',
    4,
    '2003-09-27',
    'Jl. Raya ITS, Surabaya',
    '081288776655'
);
GO

-- Mini Assignment Lab 1: Tambah 3 Mahasiswa Baru (1 TI, 1 SI, 1 TE)
INSERT INTO Students
(
    NIM,
    Name,
    ProgramId,
    BirthDate,
    Address,
    PhoneNumber
)
VALUES
(
    '20231006',
    'Eka Pratama',
    1,
    '2003-05-14',
    'Jl. Basuki Rahmat No. 18, Surabaya',
    '081244556677'
),
(
    '20231007',
    'Fani Rahmawati',
    2,
    '2004-02-09',
    'Jl. Pemuda No. 32, Surabaya',
    '085611223344'
),
(
    '20231008',
    'Gilang Ramadhan',
    4,
    '2003-08-30',
    'Jl. Kertajaya No. 50, Surabaya',
    '087899001122'
);
GO

-- Verifikasi Data
SELECT * FROM Programs;
SELECT * FROM Students;
GO
