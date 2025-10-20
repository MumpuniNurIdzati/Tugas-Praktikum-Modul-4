class Mahasiswa {
  String nama;
  Mahasiswa(this.nama);
}

class Universitas {
  List<Mahasiswa> daftarMhs = []; // Agregasi
}

class Mesin {
  void nyalakan() {
    print("Mesin menyala...");
  }
}

class Mobil {
  final Mesin mesin = Mesin(); // Komposisi

  void nyalakanMobil() {
    mesin.nyalakan();
    print("Mobil siap jalan!");
  }
}

void main() {
  print("=== AGRIGASI ===");
  Universitas? u = Universitas();
  var m1 = Mahasiswa("Budi");
  var m2 = Mahasiswa("Andi");

  u.daftarMhs.addAll([m1, m2]);
  print("Mahasiswa: ${u.daftarMhs.map((m) => m.nama).toList()}");

  // Universitas dihapus
  u = null;
  print("Setelah Universitas dihapus, Mahasiswa tetap ada:");
  print("Nama Mahasiswa: ${m1.nama}, ${m2.nama}");

  print("\n=== KOMPOSISI ===");
  Mobil? mobil = Mobil();
  mobil.nyalakanMobil();

  // Mobil dihapus
  mobil = null;
  print("Jika Mobil dihapus, Mesin di dalamnya juga ikut dianggap tidak berguna.");
}
