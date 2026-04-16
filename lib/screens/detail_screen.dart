import 'package:flutter/material.dart';
import '../models/comic.dart';

class DetailScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final comic = ModalRoute.of(context)!.settings.arguments as Comic;

    return Scaffold(
      appBar: AppBar(title: Text(comic.title)),
      body: SingleChildScrollView( 
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              comic.image,
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, progress) {
                if (progress == null) return child;
                return Container(
                  height: 250,
                  alignment: Alignment.center,
                  child: CircularProgressIndicator(),
                );
              },
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 250,
                  alignment: Alignment.center,
                  child: Icon(Icons.broken_image, size: 50),
                );
              },
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Tiêu đề
                  Text(
                    comic.title,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 10),             
                  Text(
                    "Truyện tranh hấp dẫn với nhiều tình tiết ly kỳ và hình ảnh đẹp mắt. Hãy khám phá ngay!",
                    style: TextStyle(color: Colors.grey[700]),
                  ),

                  SizedBox(height: 20),

                  // Nút đọc truyện
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 15),
                      ),
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          '/reader',
                          arguments: comic,
                        );
                      },
                      child: Text(
                        "Đọc truyện",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}