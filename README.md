# Mekanik Game (Godot 4.7.1)

Kumpulan prototipe dan eksperimen mekanik *game* yang dikembangkan menggunakan **Godot Engine 4.7.1**. Repositori ini berfungsi sebagai arsip pembelajaran dan referensi teknis untuk berbagai sistem *gameplay*. Feel free to use

---

## Daftar Mekanik

- [1. Mekanik Balon (Balloon Physics)](#1-mekanik-balon-balloon-physics)
<!-- Tambahkan daftar mekanik baru di sini -->

---

## 1. Mekanik Balon (Balloon Physics)

Eksplorasi fisika gaya angkat (*buoyancy*/gaya apung udara) dan interaksi antar-objek menggunakan sistem *physics body* 2D di Godot.

### Struktur Scene

<img width="140" height="141" alt="Struktur Scene Balloon" src="https://github.com/user-attachments/assets/8ec004a6-3a7d-4f17-bd8c-74664d510548" />

| Node | Tipe Node | Fungsi |
| :--- | :--- | :--- |
| **`Balloon`** | `RigidBody2D` | Objek utama balon yang terpengaruh gaya fisika dan bergerak naik ke atas. |
| **`Payload`** | `StaticBody2D` | Beban atau objek dasar yang terhubung/berinteraksi dengan sistem balon. |
| **`UpperWall`** | `StaticBody2D` | *(Opsional)* Pembatas batas atas layar agar balon tidak melayang keluar area permainan terlalu tinggi. |

---

## Cara Menjalankan Proyek

1. *Clone* repositori ini ke komputer lokal Anda:
   ```bash
   git clone [https://github.com/Ioyswa/Mekanik.git](https://github.com/Ioyswa/Mekanik.git)
