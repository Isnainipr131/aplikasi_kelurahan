import 'package:flutter/material.dart';
import 'hasil_surat_page.dart';

class FormSuratPage extends StatefulWidget {
  final String jenis;
  final String nama;

  const FormSuratPage({
    super.key,
    required this.jenis,
    required this.nama,
  });

  @override
  State<FormSuratPage> createState() => _FormSuratPageState();
}

class _FormSuratPageState extends State<FormSuratPage> {
  final TextEditingController alamat = TextEditingController();
  final TextEditingController keperluan = TextEditingController();
  final TextEditingController nik = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text(widget.jenis),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // HEADER
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(25),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Form Pengajuan",
                    style: TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    widget.jenis,
                    style: const TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // FORM CARD
            Padding(
              padding: const EdgeInsets.all(16),
              child: Card(
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      // NAMA (AUTO)
                      TextField(
                        readOnly: true,
                        decoration: InputDecoration(
                          labelText: "Nama",
                          prefixIcon: const Icon(Icons.person),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        controller: TextEditingController(text: widget.nama),
                      ),

                      const SizedBox(height: 15),

                      // NIK
                      TextField(
                        controller: nik,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: "NIK",
                          prefixIcon: const Icon(Icons.credit_card),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      // ALAMAT
                      TextField(
                        controller: alamat,
                        maxLines: 2,
                        decoration: InputDecoration(
                          labelText: "Alamat",
                          prefixIcon: const Icon(Icons.location_on),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      // KEPERLUAN
                      TextField(
                        controller: keperluan,
                        maxLines: 2,
                        decoration: InputDecoration(
                          labelText: "Keperluan",
                          prefixIcon: const Icon(Icons.description),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),

                      const SizedBox(height: 25),

                      // BUTTON
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            backgroundColor: Colors.blue,
                          ),
                          onPressed: () {
                            if (nik.text.isEmpty ||
                                alamat.text.isEmpty ||
                                keperluan.text.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Semua data harus diisi"),
                                ),
                              );
                              return;
                            }

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => HasilSuratPage(
                                  nama: widget.nama,
                                  jenis: widget.jenis,
                                  alamat: alamat.text,
                                  keperluan: keperluan.text,
                                ),
                              ),
                            );
                          },
                          child: const Text(
                            "Buat Surat",
                            style: TextStyle(fontSize: 16),
                          ),
                        ),
                      )
                    ],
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