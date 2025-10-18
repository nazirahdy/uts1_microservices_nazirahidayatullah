import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../models/model_klinik.dart';
import '../models/model_delete_klinik.dart';
import 'page_add_klinik.dart';
import 'page_edit_klinik.dart';

class ListKlinikPage extends StatefulWidget {
  const ListKlinikPage({super.key});

  @override
  State<ListKlinikPage> createState() => _ListKlinikPageState();
}

class _ListKlinikPageState extends State<ListKlinikPage> {
  late Future<ModelListKlinik> futureKlinik;

  @override
  void initState() {
    super.initState();
    futureKlinik = fetchKlinikList();
  }

  // 🔹 Ambil data klinik dari API
  Future<ModelListKlinik> fetchKlinikList() async {
    final response =
    await http.get(Uri.parse("http://192.168.6.1:8000/list_klinik.php"));
    if (response.statusCode == 200) {
      return modelListKlinikFromJson(response.body);
    } else {
      throw Exception("Gagal memuat data klinik");
    }
  }

  // 🔹 Fungsi hapus klinik (tanpa header JSON)
  Future<void> deleteKlinik(String id) async {
    try {
      final response = await http.post(
        Uri.parse("http://192.168.6.1:8000/deleteKlinik.php"),
        body: {'id': id}, // kirim biasa seperti form data
      );

      if (response.statusCode == 200) {
        final result = modelDeleteKlinikFromJson(response.body);

        if (result.isSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("✅ ${result.message}"),
              backgroundColor: Colors.green,
            ),
          );
          setState(() {
            futureKlinik = fetchKlinikList();
          });
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("❌ ${result.message}"),
              backgroundColor: Colors.red,
            ),
          );
        }
      } else {
        throw Exception("Gagal menghapus data");
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Terjadi kesalahan: $e")),
      );
    }
  }

  // 🔹 Dialog konfirmasi hapus
  void confirmDelete(String id, String name) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Konfirmasi Hapus"),
        content: Text("Apakah Anda yakin ingin menghapus klinik '$name'?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              deleteKlinik(id);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text("Hapus"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[50],
      appBar: AppBar(
        title: const Text(
          "Daftar Klinik",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),
      body: FutureBuilder<ModelListKlinik>(
        future: futureKlinik,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.blueAccent),
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Text(
                "❌ Terjadi kesalahan:\n${snapshot.error}",
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.red),
              ),
            );
          } else if (!snapshot.hasData ||
              snapshot.data == null ||
              snapshot.data!.data.isEmpty) {
            return const Center(
              child: Text(
                "Belum ada data klinik",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            );
          } else {
            final klinikList = snapshot.data!.data;

            return RefreshIndicator(
              onRefresh: () async {
                setState(() {
                  futureKlinik = fetchKlinikList();
                });
              },
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: klinikList.length,
                itemBuilder: (context, index) {
                  final klinik = klinikList[index];
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 4,
                    margin: const EdgeInsets.only(bottom: 16),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                backgroundColor: Colors.blueAccent,
                                child: Text(
                                  klinik.name.isNotEmpty
                                      ? klinik.name[0].toUpperCase()
                                      : "?",
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  klinik.name,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text("Role: ${klinik.role}",
                              style: const TextStyle(color: Colors.black54)),
                          Text("Telp: ${klinik.phone}",
                              style: const TextStyle(color: Colors.black54)),
                          Text("Email: ${klinik.email}",
                              style: const TextStyle(color: Colors.black54)),
                          const SizedBox(height: 12),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              ElevatedButton.icon(
                                icon: const Icon(Icons.edit, size: 18),
                                label: const Text("Edit"),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blueAccent,
                                ),
                                onPressed: () async {
                                  final result = await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          PageEditKlinik(klinik: klinik),
                                    ),
                                  );
                                  if (result == true) {
                                    setState(() {
                                      futureKlinik = fetchKlinikList();
                                    });
                                  }
                                },
                              ),
                              const SizedBox(width: 8),
                              ElevatedButton.icon(
                                icon: const Icon(Icons.delete, size: 18),
                                label: const Text("Hapus"),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.red,
                                ),
                                onPressed: () {
                                  confirmDelete(klinik.id, klinik.name);
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            );
          }
        },
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const PageAddKlinik()),
          );
          if (result == true) {
            setState(() {
              futureKlinik = fetchKlinikList();
            });
          }
        },
        label: const Text(
          "Tambah Klinik",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        icon: const Icon(Icons.add),
        backgroundColor: Colors.blueAccent,
      ),
    );
  }
}
