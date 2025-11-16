import 'package:flutter/material.dart';
import 'package:week2_if5a/model/recipe.dart'; 

class RecipeDetailPage extends StatelessWidget {
  final Recipe recipe; 

  const RecipeDetailPage({Key? key, required this.recipe}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Resep"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch, 
          children: [
            Text(
              recipe.name,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 15),

            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                recipe.urlPhoto,
                height: 250,
                fit: BoxFit.cover,
                // Tambahkan placeholder jika gambar gagal dimuat
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 250,
                    color: Colors.grey[300],
                    alignment: Alignment.center,
                    child: const Text('Gagal memuat gambar', style: TextStyle(color: Colors.black54)),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),

            Text(
              "Deskripsi:",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).primaryColor,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              recipe.description,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black54,
                height: 1.5,
              ),
              textAlign: TextAlign.justify, 
            ),
          ],
        ),
      ),
    );
  }
}