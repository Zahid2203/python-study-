# Inisialisasi list untuk menyimpan data pesawat
data_plane = []

def tambah_plane():
    print("\n--- TAMBAH DATA PESAWAT ---")
    id_plane = input("Masukkan ID Pesawat    : ")
    
    # Cek apakah ID sudah ada
    for plane in data_plane:
        if plane['id'] == id_plane:
            print("❌ ID Pesawat sudah terdaftar! Gunakan ID lain.")
            return

    nama = input("Masukkan Nama Pesawat  : ")
    tipe = input("Masukkan Tipe Pesawat  : ")
    kapasitas = input("Masukkan Kapasitas     : ")

    plane_baru = {
        'id': id_plane,
        'nama': nama,
        'tipe': tipe,
        'kapasitas': kapasitas
    }
    
    data_plane.append(plane_baru)
    print("✅ Data pesawat berhasil ditambahkan!")

def tampilkan_plane():
    print("\n--- DAFTAR PESAWAT ---")
    if not data_plane:
        print("📭 Belum ada data pesawat.")
        return

    print(f"{'ID':<10} | {'Nama Pesawat':<20} | {'Tipe':<15} | {'Kapasitas':<10}")
    print("-" * 65)
    for plane in data_plane:
        print(f"{plane['id']:<10} | {plane['nama']:<20} | {plane['tipe']:<15} | {plane['kapasitas']:<10}")

def ubah_plane():
    print("\n--- UBAH DATA PESAWAT ---")
    if not data_plane:
        print("📭 Belum ada data pesawat untuk diubah.")
        return

    id_plane = input("Masukkan ID Pesawat yang ingin diubah: ")
    for plane in data_plane:
        if plane['id'] == id_plane:
            print(f"Data ditemukan. Kosongkan input jika tidak ingin mengubah data.")
            nama_baru = input(f"Nama Baru [{plane['nama']}]: ") or plane['nama']
            tipe_baru = input(f"Tipe Baru [{plane['tipe']}]: ") or plane['tipe']
            kapasitas_baru = input(f"Kapasitas Baru [{plane['kapasitas']}]: ") or plane['kapasitas']

            plane['nama'] = nama_baru
            plane['tipe'] = tipe_baru
            plane['kapasitas'] = kapasitas_baru
            
            print("✅ Data pesawat berhasil diperbarui!")
            return
            
    print("❌ ID Pesawat tidak ditemukan.")

def hapus_plane():
    print("\n--- HAPUS DATA PESAWAT ---")
    if not data_plane:
        print("📭 Belum ada data pesawat untuk dihapus.")
        return

    id_plane = input("Masukkan ID Pesawat yang ingin dihapus: ")
    for i, plane in enumerate(data_plane):
        if plane['id'] == id_plane:
            del data_plane[i]
            print("✅ Data pesawat berhasil dihapus!")
            return

    print("❌ ID Pesawat tidak ditemukan.")

def main_menu():
    while True:
        print("\n==============================")
        print("   SYSTEM MANAJEMEN PESAWAT   ")
        print("==============================")
        print("1. Tampilkan Data Pesawat")
        print("2. Tambah Data Pesawat")
        print("3. Ubah Data Pesawat")
        print("4. Hapus Data Pesawat")
        print("5. Keluar")
        print("==============================")
        
        pilihan = input("Pilih menu (1-5): ")

        if pilihan == '1':
            tampilkan_plane()
        elif pilihan == '2':
            tambah_plane()
        elif pilihan == '3':
            ubah_plane()
        elif pilihan == '4':
            hapus_plane()
        elif pilihan == '5':
            print("\nTerima kasih telah menggunakan sistem ini!")
            break
        else:
            print("❌ Pilihan tidak valid. Silakan pilih menu 1-5.")

# Memulai program
if __name__ == "__main__":
    main_menu()
