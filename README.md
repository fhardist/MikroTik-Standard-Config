# 🚀 MikroTik Standard Config (Auto-Deployment)

Koleksi script MikroTik (.rsc) yang dirancang untuk konfigurasi cepat, aman, dan terstandarisasi untuk jaringan skala kecil hingga menengah (Outlet F&B, Retail, atau Kantor Cabang).

## 📊 Topologi Jaringan
Untuk memahami bagaimana script ini bekerja, berikut adalah visualisasi alur jaringannya:



- **WAN (ether1):** Terhubung ke ISP (Modem).
- **LAN (bridge1):** Menangani seluruh trafik lokal (POS Kasir, Office PC, CCTV).
- **Management:** Bandwidth dipisah antara mesin Kasir (Prioritas) dan trafik umum.

---

## 🛠️ Fitur Utama
1.  **Hardened Security:** Menonaktifkan servis yang tidak perlu dan proteksi Brute Force SSH.
2.  **DNS & DHCP Optimized:** Menggunakan DNS tercepat (Google & Cloudflare) serta distribusi IP otomatis.
3.  **Smart Bandwidth Management:** Memastikan aplikasi kasir (POS) tidak lag saat ada user lain download.
4.  **Modular Script:** Kode dipisah per bagian agar mudah dimodifikasi sesuai kebutuhan outlet.

---

## 📂 Struktur Modul
| Nama File | Deskripsi |
| :--- | :--- |
| `01-Basic-System.rsc` | Setting Identity, NTP (Waktu), dan User Management. |
| `02-Network-Setup.rsc` | Konfigurasi IP LAN, DNS Server, dan DHCP Server. |
| `03-Firewall-Security.rsc` | NAT Masquerade dan aturan keamanan Filter Rules. |
| `04-Mangle-Queues.rsc` | Pengaturan limitasi kecepatan internet (Quality of Service). |
| `AUTORUN.rsc` | **(Master File)** Menjalankan semua modul di atas dalam satu perintah. |

---

## ⚡ Cara Penggunaan (Admin Mode)

Script ini mendukung fitur **"One-Click Configuration"** menggunakan file `AUTORUN.rsc`.

### Langkah-Langkah:
1.  **Upload:** Masukkan semua file `.rsc` dari folder ini ke dalam menu **Files** di Winbox.
2.  **Terminal:** Buka **New Terminal** di Winbox.
3.  **Eksekusi:** Cukup ketik perintah berikut:
    ```bash
    /import AUTORUN.rsc
    ```
4.  **Selesai:** Router akan mengeksekusi semua modul secara berurutan. Anda tinggal memantau log di terminal.

---

## 💡 Penjelasan Master File (AUTORUN.rsc)
Kenapa harus pakai `AUTORUN.rsc`? Sebagai Admin/IT Support, efisiensi adalah kunci. File ini bertindak sebagai **Manager** yang memanggil script lain. Isinya sangat simpel:

```rsc
/import 01-Basic-System.rsc
/import 02-Network-Setup.rsc
/import 03-Firewall-Security.rsc
/import 04-Mangle-Queues.rsc
