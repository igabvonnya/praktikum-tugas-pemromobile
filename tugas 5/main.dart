
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StokBarangPage(),
    );
  }
}

class StokBarangPage extends StatefulWidget {
  const StokBarangPage({super.key});

  @override
  State<StokBarangPage> createState() => _StokBarangPageState();
}

class _StokBarangPageState extends State<StokBarangPage> {
  final formKey = GlobalKey<FormState>();

  final namaController = TextEditingController();
  final masukController = TextEditingController();
  final keluarController = TextEditingController();
  final kodeController = TextEditingController();
  final stokController = TextEditingController();

  bool loading = false;

  // Validasi kode barang
  String? validasiKode(String? value) {
    if (value == null || value.isEmpty) {
      return 'Kode barang wajib diisi';
    }

    if (!RegExp(r'^\d{6,}$').hasMatch(value)) {
      return 'Kode harus minimal 6 angka';
    }

    if (!value.endsWith('269')) {
      return 'Kode harus diakhiri 269';
    }

    return null;
  }

  // Validasi jumlah stok
  String? validasiStok(String? value) {
    if (value == null || value.isEmpty) {
      return 'Jumlah stok wajib diisi';
    }

    final jumlah = int.tryParse(value);

    if (jumlah == null) {
      return 'Stok harus berupa angka bulat';
    }

    if (jumlah < 0) {
      return 'Stok tidak boleh negatif';
    }

    return null;
  }

  // Menyimpan barang ke Firebase
  Future<void> simpanBarang() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      loading = true;
    });

    try {
      await FirebaseFirestore.instance
          .collection('stok_barang')
          .add({
        'nama_barang': namaController.text.trim(),
        'tanggal_masuk': masukController.text.trim(),
        'tanggal_keluar': keluarController.text.trim(),
        'kode_barang': int.parse(kodeController.text),
        'jumlah_stok': int.parse(stokController.text),
        'waktu': FieldValue.serverTimestamp(),
      });

      namaController.clear();
      masukController.clear();
      keluarController.clear();
      kodeController.clear();
      stokController.clear();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Barang berhasil disimpan!'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal menyimpan barang: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          loading = false;
        });
      }
    }
  }

  Widget buatField({
    required String label,
    required TextEditingController controller,
    TextInputType keyboard = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboard,
        validator: validator ??
                (value) {
              if (value == null || value.trim().isEmpty) {
                return '$label wajib diisi';
              }
              return null;
            },
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  @override
  void dispose() {
    namaController.dispose();
    masukController.dispose();
    keluarController.dispose();
    kodeController.dispose();
    stokController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pencatatan Stok Barang'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              buatField(
                label: 'Nama Barang (Inisial Nama Depan)',
                controller: namaController,
              ),
              buatField(
                label: 'Tanggal Masuk Barang',
                controller: masukController,
              ),
              buatField(
                label: 'Tanggal Keluar Barang',
                controller: keluarController,
              ),
              buatField(
                label: 'Kode Barang (minimal 6 angka, akhiran 269)',
                controller: kodeController,
                keyboard: TextInputType.number,
                validator: validasiKode,
              ),
              buatField(
                label: 'Jumlah Stok',
                controller: stokController,
                keyboard: TextInputType.number,
                validator: validasiStok,
              ),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: loading ? null : simpanBarang,
                  child: loading
                      ? const CircularProgressIndicator()
                      : const Text('Simpan Barang'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}