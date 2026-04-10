import 'package:flutter/material.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../data/riwayat_surat.dart';

class HasilSuratPage extends StatelessWidget {
  final String nama;
  final String jenis;
  final String alamat;
  final String keperluan;

  const HasilSuratPage({
    super.key,
    required this.nama,
    required this.jenis,
    required this.alamat,
    required this.keperluan,
  });

  // ================= FORMAT TANGGAL =================
  String getTanggal() {
    final now = DateTime.now();

    const bulan = [
      "Januari","Februari","Maret","April","Mei","Juni",
      "Juli","Agustus","September","Oktober","November","Desember"
    ];

    return "${now.day} ${bulan[now.month - 1]} ${now.year}";
  }

  // ================= SIMPAN RIWAYAT (ANTI DUPLIKAT) =================
  void simpanRiwayat() {
    final dataBaru = RiwayatSurat(
      nama: nama,
      jenis: jenis,
      alamat: alamat,
      keperluan: keperluan,
      tanggal: getTanggal(),
    );

    // cek biar tidak dobel
    final sudahAda = listRiwayat.any((item) =>
        item.nama == nama &&
        item.jenis == jenis &&
        item.alamat == alamat &&
        item.keperluan == keperluan);

    if (!sudahAda) {
      listRiwayat.add(dataBaru);
    }
  }

  // ================= GENERATE PDF =================
  Future<void> generatePDF() async {
    final pdf = pw.Document();
    final tanggal = getTanggal();

    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Padding(
            padding: const pw.EdgeInsets.all(20),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Center(
                  child: pw.Column(
                    children: [
                      pw.Text("PEMERINTAH KELURAHAN",
                          style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold, fontSize: 14)),
                      pw.SizedBox(height: 5),
                      pw.Text("Kecamatan Contoh"),
                      pw.Divider(),
                    ],
                  ),
                ),

                pw.SizedBox(height: 20),

                pw.Center(
                  child: pw.Column(
                    children: [
                      pw.Text(jenis.toUpperCase(),
                          style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold, fontSize: 14)),
                      pw.Text("Nomor: 123/ABC/2026"),
                    ],
                  ),
                ),

                pw.SizedBox(height: 20),

                pw.Text("Yang bertanda tangan di bawah ini:"),
                pw.SizedBox(height: 10),
                pw.Text("Nama: Lurah Contoh"),
                pw.Text("Jabatan: Lurah"),

                pw.SizedBox(height: 20),

                pw.Text("Menerangkan bahwa:"),
                pw.SizedBox(height: 10),
                pw.Text("Nama : $nama"),
                pw.Text("Alamat : $alamat"),

                pw.SizedBox(height: 20),

                pw.Text(
                    "Adalah benar warga kami yang mengajukan permohonan untuk keperluan:"),
                pw.SizedBox(height: 10),
                pw.Text(keperluan),

                pw.SizedBox(height: 20),

                pw.Text(
                    "Demikian surat ini dibuat agar dapat dipergunakan sebagaimana mestinya."),

                pw.SizedBox(height: 30),

                pw.Align(
                  alignment: pw.Alignment.centerRight,
                  child: pw.Column(
                    children: [
                      pw.Text("Sukoharjo, $tanggal"),
                      pw.SizedBox(height: 40),
                      pw.Text("Lurah"),
                      pw.SizedBox(height: 40),
                      pw.Text("(.....................)"),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );

    await Printing.sharePdf(
      bytes: await pdf.save(),
      filename: 'surat_$nama.pdf',
    );
  }

  @override
  Widget build(BuildContext context) {
    final tanggal = getTanggal();

    // 🔥 simpan otomatis ke riwayat (sekali saja)
    simpanRiwayat();

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("Hasil Surat"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ================= SURAT =================
            Card(
              elevation: 6,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Center(
                      child: Column(
                        children: [
                          Text("PEMERINTAH KELURAHAN",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16)),
                          SizedBox(height: 5),
                          Text("Kecamatan Sukoharjo"),
                          Divider(thickness: 2),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    Center(
                      child: Column(
                        children: [
                          Text(jenis.toUpperCase(),
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16)),
                          const SizedBox(height: 5),
                          const Text("Nomor: 123/ABC/2026"),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text("Yang bertanda tangan di bawah ini:"),
                    const SizedBox(height: 10),

                    const Text("Nama: Bapak Joko"),
                    const Text("Jabatan: Lurah"),

                    const SizedBox(height: 20),

                    const Text("Menerangkan bahwa:"),
                    const SizedBox(height: 10),

                    Text("Nama : $nama"),
                    Text("Alamat : $alamat"),

                    const SizedBox(height: 20),

                    const Text(
                        "Adalah benar warga kami yang mengajukan permohonan untuk keperluan:"),
                    const SizedBox(height: 10),

                    Text(
                      keperluan,
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                        "Demikian surat ini dibuat agar dapat dipergunakan sebagaimana mestinya."),

                    const SizedBox(height: 30),

                    Align(
                      alignment: Alignment.centerRight,
                      child: Column(
                        children: [
                          Text("Sukoharjo, $tanggal"),
                          const SizedBox(height: 40),
                          const Text("Lurah",
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 40),
                          const Text("(.....................)"),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ================= BUTTON PDF =================
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: generatePDF,
                icon: const Icon(Icons.download),
                label: const Text("Download PDF"),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}