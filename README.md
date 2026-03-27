# Tutorial 6 Game Development

**Nama:** Muhammad Fawwaz Edsa Fatin S  
**NPM:** 2306275582

---

## Implementasi Menu, GUI, dan Latihan Mandiri

Pada tutorial ini, saya telah mengimplementasikan pembuatan *User Interface* (UI) dasar untuk game, termasuk Menu Utama (*Main Menu*), indikator nyawa (*Life Counter*), dan layar akhir permainan (*Game Over*). Selain itu, saya juga mengerjakan beberapa kriteria Latihan Mandiri serta melakukan *polishing* untuk meningkatkan *user experience* (UX).

Berikut adalah fitur dan elemen antarmuka yang telah saya kembangkan beserta penjelasan implementasinya:

### 1. Layar Menu Utama & In-Game GUI Dasar (Wajib)
Saya membuat layar menu awal untuk menyambut pemain dan GUI di dalam game untuk menampilkan status permainan secara *real-time*.
* **Proses Pengerjaan:** Layar menu dibangun menggunakan kombinasi node `MarginContainer`, `HBoxContainer`, dan `VBoxContainer` agar elemen antarmuka dapat tersusun rapi dan responsif terhadap ukuran layar. Untuk in-game GUI, saya menggunakan `CanvasLayer` pada *scene* Level agar elemen UI (seperti teks `Label` untuk nyawa) selalu berada di atas layer *gameplay* dan tidak ikut bergerak bersama kamera.

### 2. Sistem Nyawa Global (Life Counter)
Karakter kini memiliki batasan nyawa. Setiap kali pemain jatuh atau mati, nyawa akan berkurang, dan permainan akan berakhir jika nyawa habis.
* **Proses Pengerjaan:** Saya membuat *script* baru bernama `Global.gd` dan mendaftarkannya di menu **Project Settings -> Globals (Autoload)**. Hal ini memungkinkan variabel `lives` bersifat *persistent* dan tidak ter-reset ketika *scene* level dimuat ulang. Pada *script* area kematian (jurang/rintangan), saya menambahkan logika `Global.lives -= 1`. Jika `Global.lives <= 0`, fungsi `change_scene_to_file` akan memanggil *scene* Game Over.

### 3. Fitur Stage Select (Latihan Mandiri)
Saya menambahkan menu khusus yang memungkinkan pemain untuk melompat dan memilih level secara spesifik tanpa harus bermain dari awal.
* **Proses Pengerjaan:** Saya membuat *scene* baru `StageSelect.tscn` yang berisi beberapa node `Button` untuk masing-masing level. Melalui tab *Node -> Signals*, saya menyambungkan *signal* `pressed()` dari setiap tombol ke *script* pada *root node*. Di dalam *script* tersebut, masing-masing fungsi pemanggil akan mengeksekusi `get_tree().change_scene_to_file(...)` menuju rute level yang bersesuaian.

### 4. Navigasi Kembali ke Main Menu (Latihan Mandiri)
Pada layar Game Over, pemain kini tidak terjebak dan diberikan opsi untuk kembali ke menu utama untuk memulai ulang permainan.
* **Proses Pengerjaan:** Saya menambahkan `LinkButton` pada *scene* Game Over. Hal yang krusial pada implementasi ini adalah me-reset status permainan. Pada fungsi *event handler* tombol tersebut, sebelum mengeksekusi perpindahan *scene* ke `MainMenu.tscn`, saya menyisipkan baris kode `Global.lives = 3` agar nyawa pemain kembali penuh saat memulai game baru.

### 5. Polishing UI: Visual Feedback & Audio Latar
Untuk menghindari antarmuka yang kaku dan sepi, saya menambahkan efek visual interaktif pada tombol dan memasukkan *Background Music* (BGM).
* **Proses Pengerjaan:** Untuk *visual feedback*, saya memodifikasi properti di tab **Inspector -> ThemeOverrides -> Colors**. Saya mengatur *Font Hover Color* dan *Font Focus Color* pada seluruh node `LinkButton` dan `Button` sehingga warna teks akan berubah ketika disorot oleh *mouse*. Untuk audio, saya menggunakan node `AudioStreamPlayer`, memasukkan aset `.ogg`, dan mengaktifkan properti `Autoplay` agar musik langsung berputar otomatis saat *scene* dimuat.

---

## Referensi
* [Godot Engine Documentation: User Interface (UI)](https://docs.godotengine.org/en/stable/tutorials/ui/index.html)
* [Godot Engine Documentation: Singletons (Autoload)](https://docs.godotengine.org/en/stable/tutorials/scripting/singletons_autoload.html)
* [Godot Engine Documentation: Audio streams](https://docs.godotengine.org/en/stable/tutorials/audio/audio_streams.html)
