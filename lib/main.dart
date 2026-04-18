import 'package:flutter/material.dart';
import 'pages/home_screen.dart';

// Uygulamanın çalışmaya başladığı ana başlangıç noktası
void main() {
  // Uygulamanın kök widget'ını başlatır ve ekrana yansıtır
  runApp(const YemekTarifleriApp());
}

// Uygulamanın genel ayarlarını barındıran ana yapı (StatelessWidget: Durumu değişmeyen yapı)
class YemekTarifleriApp extends StatelessWidget {
  const YemekTarifleriApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp: Uygulamanın temasını, başlığını ve ana sayfasını belirleyen temel çerçevedir
    return MaterialApp(
      // Uygulamanın işletim sistemi düzeyindeki adı
      title: 'Yemek Tarifleri',
      
      // Uygulamanın renk ve tasarım standartlarını belirleyen bölüm
      theme: ThemeData(
        useMaterial3: true,
        // Belirlenen ana renge göre turuncu uyumlu bir renk paleti oluşturur
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orangeAccent),
      ),
      
      // Uygulama ilk açıldığında ekrana gelecek olan ilk sayfa
      home: const HomeScreen(),
    );
  }
}