# Project Pertama — Profil Mahasiswa (Flutter)

Tugas **Pertemuan 14 - Dart Fundamental & Dasar Framework Flutter**
Mata Kuliah Pemrograman Mobile — Informatika

- **Nama:** Maulidia Diandzani
- **NIM:** 241080200149
- **Program Studi:** Informatika
- **Warna Tema (`seedColor`):** `#B8F500`

## Daftar Isi Tugas
1. **Latihan Dart (`latihan_dart.dart`):** Implementasi `class Mahasiswa` dengan null safety (`String? catatan`). Jalankan dengan:
   ```bash
   dart run latihan_dart.dart
   ```
2. **Modifikasi `project_pertama` (`lib/main.dart`):** Mengubah Nama, NIM, Prodi menjadi data diri dan mengganti `seedColor` menjadi `Color(0xFFB8F500)`.
3. **Uji Interaksi & Diagram Widget Tree:**
   - Tombol jempol (`FloatingActionButton`) menambah nilai `Jumlah suka` (nilai awal `_suka = 100`).
   - Tombol Reset (`Icons.refresh`) pada `AppBar` mengembalikan nilai ke `0`.

## Menjalankan Aplikasi
```bash
flutter run -d chrome
```

## Diagram Widget Tree (`ProfilPage`)

```mermaid
flowchart TD
    A["MaterialApp (MyApp)"] --> B["ProfilPage (StatefulWidget)"]
    B --> C["Scaffold"]

    C --> D["AppBar"]
    D --> D1["Text ('Profil Mahasiswa')"]
    D --> D2["IconButton (Icons.refresh - Reset)"]

    C --> E["Center (body)"]
    E --> E1["Column"]
    E1 --> F1["CircleAvatar"]
    F1 --> F1a["Icon (Icons.person)"]
    E1 --> F2["SizedBox"]
    E1 --> F3["Text ('Maulidia Diandzani')"]
    E1 --> F4["Text ('NIM: 241080200149')"]
    E1 --> F5["Text ('Prodi: Informatika')"]
    E1 --> F6["SizedBox"]
    E1 --> F7["Text ('Jumlah suka: _suka')"]

    C --> G["FloatingActionButton"]
    G --> G1["Icon (Icons.thumb_up)"]
```