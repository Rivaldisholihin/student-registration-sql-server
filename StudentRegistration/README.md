# StudentRegistration — Hands-On Lab 1 & 2 (WPF + C# + ADO.NET + SQL Server)

Project ini berisi kode lengkap dari **Hands-On Lab 1** (Database SQL Server) dan **Hands-On Lab 2** (Aplikasi WPF .NET 8 + ADO.NET), termasuk seluruh Mini Challenge (kolom `Alamat`, `Dibuat`, dan `Total Mahasiswa`).

## Struktur Folder

- `StudentRegistration.sln` — File solution untuk dibuka di Visual Studio.
- `StudentRegistration/` — Project WPF C# (.NET 8) dengan `Models`, `Repositories`, `MainWindow.xaml`, dan `MainWindow.xaml.cs`.
- `SQL/01_Setup_StudentRegistrationDB.sql` — Script lengkap pembuatan database `StudentRegistrationDB`, tabel `Programs` & `Students`, 5 data awal, serta 3 mahasiswa Mini Assignment.
- `SQL/02_Queries_and_Challenges.sql` — Kumpulan query SELECT, JOIN, COUNT, GROUP BY, Mini Assignment, dan uji constraint.

## Cara Menjalankan

1. **Siapkan Database di SSMS**:
   - Buka SQL Server Management Studio (SSMS) dan sambungkan ke instance SQL Server Anda (default panduan: `.\SQLEXPRESS` dengan Windows Authentication).
   - Buka dan jalankan `SQL/01_Setup_StudentRegistrationDB.sql` (tekan **F5**).
2. **Buka Project di Visual Studio**:
   - Ekstrak file ZIP ini, lalu buka `StudentRegistration.sln` di Visual Studio 2022 (dengan workload *.NET desktop development*).
   - Jika nama instance SQL Server Anda bukan `.\SQLEXPRESS`, ubah nilai `Server=...` pada `StudentRegistration/Repositories/StudentRepository.cs`.
   - Visual Studio akan otomatis me-restore paket NuGet `Microsoft.Data.SqlClient` saat build.
   - Tekan **F5** untuk menjalankan aplikasi.

<img width="1919" height="1079" alt="Screenshot 2026-12-13 123854" src="https://github.com/user-attachments/assets/41e7b01e-250b-4e03-affd-acf51d8770a4" />
