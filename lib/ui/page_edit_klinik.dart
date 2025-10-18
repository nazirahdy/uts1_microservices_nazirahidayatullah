import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/model_edit_klinik.dart';
import '../models/model_klinik.dart'; // untuk ambil data Datum dari list

class PageEditKlinik extends StatefulWidget {
  final Datum klinik; // Data dari item yang dipilih

  const PageEditKlinik({super.key, required this.klinik});

  @override
  State<PageEditKlinik> createState() => _PageEditKlinikState();
}

class _PageEditKlinikState extends State<PageEditKlinik> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _roleController;
  late TextEditingController _phoneController;
  late TextEditingController _emailController;
  late TextEditingController _departmentController;

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.klinik.name);
    _roleController = TextEditingController(text: widget.klinik.role);
    _phoneController = TextEditingController(text: widget.klinik.phone);
    _emailController = TextEditingController(text: widget.klinik.email);
    _departmentController = TextEditingController(text: widget.klinik.department);
  }

  Future<void> _updateKlinik() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final response = await http.post(
        Uri.parse("http://192.168.6.1:8000/editKlinik.php"),
        body: {
          "id": widget.klinik.id,
          "name": _nameController.text,
          "role": _roleController.text,
          "phone": _phoneController.text,
          "email": _emailController.text,
          "department": _departmentController.text,
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final result = ModelEditKlinik.fromJson(data);

        if (result.isSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("✅ ${result.message}"),
              backgroundColor: Colors.green,
            ),
          );
          Navigator.pop(context, true); // kembali dan refresh list
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("❌ ${result.message}"),
              backgroundColor: Colors.red,
            ),
          );
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Terjadi kesalahan pada server."),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("⚠️ Kesalahan jaringan: $e"),
          backgroundColor: Colors.orange,
        ),
      );
    }

    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[50],
      appBar: AppBar(
        title: const Text(
          "Edit Klinik",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _buildTextField(_nameController, "Nama Klinik", Icons.local_hospital),
              _buildTextField(_roleController, "Role", Icons.person_outline),
              _buildTextField(_phoneController, "No. Telepon", Icons.phone, type: TextInputType.phone),
              _buildTextField(_emailController, "Email", Icons.email_outlined, type: TextInputType.emailAddress),
              _buildTextField(_departmentController, "Departemen", Icons.apartment),

              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: _isLoading ? null : _updateKlinik,
                icon: _isLoading
                    ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                )
                    : const Icon(Icons.save),
                label: Text(_isLoading ? "Menyimpan..." : "Simpan Perubahan"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close, color: Colors.blueAccent),
                label: const Text(
                  "Batal",
                  style: TextStyle(color: Colors.blueAccent),
                ),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  side: const BorderSide(color: Colors.blueAccent),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
      TextEditingController controller,
      String label,
      IconData icon, {
        TextInputType type = TextInputType.text,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        keyboardType: type,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: Colors.blueAccent),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          filled: true,
          fillColor: Colors.white,
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "Kolom $label wajib diisi";
          }
          return null;
        },
      ),
    );
  }
}
