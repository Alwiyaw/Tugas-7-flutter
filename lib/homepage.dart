import 'package:flutter/material.dart';
import 'package:tugas7/themeprovider.dart';
import 'package:provider/provider.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    final providerTema = Provider.of<ThemeProvider>(context);
    final TextEditingController nameController = TextEditingController(text: providerTema.userName);
    
    return Scaffold(
      appBar: AppBar(
        title: Text('Pengaturan Tema'),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Dark Mode'),
            Switch(
              value: providerTema.isDarkMode, 
              onChanged: (value){
                final provider = Provider.of<ThemeProvider>(context, listen: false);
                provider.toggleTheme(value);
              }
              )
          ],
        ),
        
        const Divider(height: 30),
            
            // --- BAGIAN NAMA PENGGUNA (TANTANGAN) ---
            const Text(
              'Simpan Nama Pengguna', 
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)
            ),
            const SizedBox(height: 10),
            
            // Menampilkan Nama Pengguna Saat Ini
            Consumer<ThemeProvider>(
              builder: (context, provider, child) {
                return Text(
                  'Nama Tersimpan Saat Ini: ${provider.userName}',
                  style: const TextStyle(fontStyle: FontStyle.italic),
                );
              }
            ),
            const SizedBox(height: 10),
            
            // Input Field
            TextFormField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Masukkan Nama Anda',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            
            // Tombol Simpan
            ElevatedButton(
              onPressed: () {
                // Panggil fungsi saveUserName dari Provider
                Provider.of<ThemeProvider>(context, listen: false).saveUserName(nameController.text);
                
                // Tampilkan pesan konfirmasi (Opsional)
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Nama pengguna berhasil disimpan!')),
                );
              },
              child: const Text('Simpan Nama'),
            ),
          ],
        )
        
      ),
    );
  }
}