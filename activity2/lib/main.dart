import 'package:flutter/material.dart';

void main() {
  runApp(const ExerciseTwoApp());
}

class ExerciseTwoApp extends StatelessWidget {
  const ExerciseTwoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Passing Data',
      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
      ),
      home: const ProductListScreen(),
    );
  }
}

// -----------------------------------------
// 1. شاشة قائمة المنتجات (Product List Screen)
// -----------------------------------------
class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  // قائمة أسماء المنتجات
  final List<String> products = const [
    'ساعة ذكية Pro',
    'سماعات لاسلكية',
    'كيبورد ميكانيكي',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('قائمة المنتجات'),
        backgroundColor: Colors.blueGrey[900],
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final productName = products[index];
          return Card(
            margin: const EdgeInsets.all(8.0),
            child: ListTile(
              leading: const Icon(Icons.devices, color: Colors.blueGrey),
              title: Text(productName, style: const TextStyle(fontSize: 18)),
              trailing: const Icon(Icons.arrow_forward_ios),
              
              // 🔴 الخطوة أ: إرسال البيانات وانتظار الرد
              onTap: () async {
                // نستخدم await لأننا سننتظر النتيجة من الشاشة الثانية
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    // نمرر اسم المنتج إلى الشاشة الثانية هنا
                    builder: (context) => ProductDetailsScreen(productName: productName),
                  ),
                );

                // 🔴 الخطوة ج: عرض النتيجة في SnackBar
                // نتأكد أن المستخدم لم يضغط زر الرجوع في الهاتف بدون الضغط على الزر الخاص بنا
                if (result != null && context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(result.toString()),
                      backgroundColor: Colors.green,
                      duration: const Duration(seconds: 3),
                    ),
                  );
                }
              },
            ),
          );
        },
      ),
    );
  }
}

// -----------------------------------------
// 2. شاشة تفاصيل المنتج (Product Details Screen)
// -----------------------------------------
class ProductDetailsScreen extends StatelessWidget {
  // متغير لاستقبال اسم المنتج
  final String productName;

  // Constructor يجبرنا على تمرير اسم المنتج
  const ProductDetailsScreen({super.key, required this.productName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تفاصيل المنتج'),
        backgroundColor: Colors.blueGrey[900],
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.inventory_2, size: 100, color: Colors.blueGrey),
            const SizedBox(height: 20),
            
            // عرض اسم المنتج الذي تم تمريره
            Text(
              productName,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),
            
            // 🔴 الخطوة ب: إرجاع النتيجة
            ElevatedButton.icon(
              onPressed: () {
                // نستخدم pop ولكن هذه المرة نمرر رسالة معها
                Navigator.pop(context, 'تمت إضافة "$productName" إلى المفضلة! ❤️');
              },
              icon: const Icon(Icons.favorite),
              label: const Text('إضافة للمفضلة'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              ),
            ),
          ],
        ),
      ),
    );
  }
}