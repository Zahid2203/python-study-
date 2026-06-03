# ==========================================
# KRITERIA: LOGIKA & CONTOH KASUS RELEVAN
# Kasus: Sistem Pengiriman Notifikasi Aplikasi
# ==========================================

# --- 1. BAGIAN METHOD OVERRIDING ---

class NotificationChannel:
    """Parent Class sebagai cetakan dasar untuk saluran notifikasi."""
    def send(self, message):
        # Metode default jika tidak di-override oleh child class
        return f"Mengirim pesan umum: {message}"

class EmailNotification(NotificationChannel):
    """Child Class 1: Mengubah perilaku pengiriman khusus Email."""
    def send(self, message): # <--- METHOD OVERRIDING
        return f"[EMAIL] Mengirim ke Server SMTP: '{message}' (Koneksi SSL Aktif)"

class SMSNotification(NotificationChannel):
    """Child Class 2: Mengubah perilaku pengiriman khusus SMS."""
    def send(self, message): # <--- METHOD OVERRIDING
        return f"[SMS] Mengirim via Operator Seluler: '{message}' (Tarif Rp150/SMS)"


# --- 2. BAGIAN DUCK TYPING ---

class WebhookPush:
    """
    Kelas Eksternal (Bukan Child dari NotificationChannel).
    Kelas ini tidak memiliki hubungan warisan, tetapi memiliki METODE YANG SAMA, 
    yaitu 'send()'. Ini akan menguji kemampuan Duck Typing Python.
    """
    def send(self, message):
        return f"[WEBHOOK] Mengirim payload JSON ke URL API: {{\"text\": \"{message}\"}}"


# --- 3. FUNGSI POLIMORFISME (DUCK TYPING PROCESSOR) ---

def broadcast_alert(notification_system, message):
    """
    Fungsi ini dapat memproses objek APA SAJA (NotificationChannel maupun WebhookPush)
    selama objek tersebut memiliki metode '.send()'.
    """
    print(notification_system.send(message))


# --- 4. EKSEKUSI PROGRAM ---
if __name__ == "__main__":
    pesan_sistem = "Server mengalami overload pada pukul 12:00!"

    # List yang menampung objek dari kelas berbeda-beda (Polymorphism)
    daftar_saluran = [
        EmailNotification(),  # Child Class 1
        SMSNotification(),    # Child Class 2
        WebhookPush()         # Kelas Independen (Membuktikan Duck Typing)
    ]

    print("--- MEMULAI BROADCAST NOTIFIKASI ---")
    for saluran in daftar_saluran:
        # Memanggil fungsi yang mengeksploitasi Duck Typing
        broadcast_alert(saluran, pesan_sistem)
