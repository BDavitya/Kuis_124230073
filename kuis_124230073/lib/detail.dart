import 'package:flutter/material.dart';
import 'food.dart';
import 'menu.dart';

class details extends StatelessWidget {
  final String username;
  final FoodMenu food;
  const details({super.key, required this.food, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Detail Menu",
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(
              food.imageUrls[0],
              fit: BoxFit.cover,
              width: double.infinity,
              height: 200,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.image_not_supported, size: 100),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    food.name,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  miniInfo(context),
                  const SizedBox(height: 15),
                  Text(
                    food.price,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 26,
                      color: Colors.orange,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    "Deskripsi:",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
                  ),
                  Text(food.description),
                  const SizedBox(height: 10),
                  Text(
                    "Bahan-Bahan:",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
                  ),
                  Text(food.ingredients),
                  const SizedBox(height: 20),
                  pesanSekarang(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget miniInfo(BuildContext context) {
    return Container(
      child: Row(
        children: [
          Icon(Icons.category),
          const SizedBox(width: 5),
          Text(
            food.category,
            style: const TextStyle(fontSize: 18, color: Colors.grey),
          ),
          const SizedBox(width: 10),
          Icon(Icons.timer_sharp),
          const SizedBox(width: 5),
          Text(
            food.cookingTime,
            style: const TextStyle(fontSize: 18, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget pesanSekarang(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      width: MediaQuery.of(context).size.width,
      child: ElevatedButton(
        onPressed: () {
          Navigator.pop(
            context,
            MaterialPageRoute(
              builder: (context) => Home(
                username: username,
                pesan: "Berhasil memesan: ${food.name}",
              ),
            ),
          );
          SnackBar snackBar = SnackBar(
            content: Text("Berhasil memesan: ${food.name}"),
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        },

        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.orange,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Row(
          children: [
            Icon(Icons.shopping_cart),
            const SizedBox(width: 5),
            Text(
              "Pesan Sekarang",
              style: const TextStyle(
                fontSize: 22,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // void pesan(BuildContext context) {
  //   Navigator.pop(
  //     context,
  //     MaterialPageRoute(builder: (context) => const Home(username: username)),
  //   );
  // }
}
