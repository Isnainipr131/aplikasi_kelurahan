class RiwayatSurat {
  final String nama;
  final String jenis;
  final String alamat;
  final String keperluan;
  final String tanggal;

  RiwayatSurat({
    required this.nama,
    required this.jenis,
    required this.alamat,
    required this.keperluan,
    required this.tanggal,
  });
}

// LIST GLOBAL
List<RiwayatSurat> listRiwayat = [];