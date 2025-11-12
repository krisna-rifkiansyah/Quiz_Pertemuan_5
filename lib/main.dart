import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Model Data (Tidak berubah)
class Product {
  final String name;
  final String price;
  final IconData icon;

  Product({required this.name, required this.price, required this.icon});
}

// Daftar Data Dummy (Tidak berubah)
final List<Product> productList = [
  Product(name: "Laptop Pro", price: "Rp 25.000.000", icon: Icons.laptop_mac),
  Product(name: "Smartphone", price: "Rp 12.000.000", icon: Icons.phone_android),
  Product(name: "Headphone", price: "Rp 2.500.000", icon: Icons.headphones),
  Product(name: "Kamera DSLR", price: "Rp 18.000.000", icon: Icons.camera_alt_outlined),
  Product(name: "Smartwatch", price: "Rp 4.000.000", icon: Icons.watch),
  Product(name: "Mouse Gaming", price: "Rp 800.000", icon: Icons.mouse_outlined),
  Product(name: "Keyboard", price: "Rp 1.200.000", icon: Icons.keyboard_outlined),
  Product(name: "Monitor 4K", price: "Rp 6.000.000", icon: Icons.monitor),
];

// --- PERUBAHAN STYLE DIMULAI DARI SINI ---

// 3. Aplikasi Utama
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Product GridView Styled',
      theme: ThemeData(
        // Menggunakan Material 3 untuk style yang lebih modern
        useMaterial3: true,
        // Menentukan 'seed color', Flutter akan otomatis menghasilkan
        // palet warna (terang & gelap) yang harmonis dari warna ini.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const ProductGridScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// 4. Halaman Utama (Scaffold)
class ProductGridScreen extends StatelessWidget {
  const ProductGridScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Produk"),
        // [STYLE-WARNA] Menggunakan warna dari Tema (bukan hardcode)
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
      ),
      body: ProductGridView(products: productList),
      // [STYLE-WARNA] Latar belakang body yang sedikit berbeda dari Card
      backgroundColor: Theme.of(context).colorScheme.surfaceVariant,
    );
  }
}

// 5. Widget GridView (Tidak berubah, sudah memenuhi kriteria)
class ProductGridView extends StatelessWidget {
  const ProductGridView({super.key, required this.products});

  final List<Product> products;

  @override
  Widget build(BuildContext context) {
    // [KRITERIA 1: TATA LETAK KONSISTEN]
    // Tetap menggunakan GridView.builder dan childAspectRatio
    // untuk grid yang rata dan proporsional.
    return GridView.builder(
      padding: const EdgeInsets.all(12.0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12.0,
        mainAxisSpacing: 12.0,
        childAspectRatio: 0.8, // Menjaga proporsi tetap rapi
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return ProductCard(product: product);
      },
    );
  }
}

// 6. Widget Item Card (Perubahan Besar pada Style)
class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    // [KRITERIA 4: INTERAKSI (SHADOW)]
    // Card memberikan efek bayangan (elevation)
    return Card(
      elevation: 4.0, // Bayangan halus
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      // [STYLE-WARNA] Warna Card diambil dari Tema
      color: Theme.of(context).colorScheme.surface,
      
      // [KRITERIA 4: INTERAKSI (TAP & HOVER)]
      // InkWell ditambahkan untuk memberikan 'ripple effect'
      // saat disentuh dan 'hover effect' di desktop.
      child: InkWell(
        borderRadius: BorderRadius.circular(12.0), // Samakan radiusnya
        onTap: () {
          // Aksi saat di-tap
          print("Tapped on ${product.name}");
        },
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          // [KRITERIA 2: HIERARKI VISUAL]
          // Struktur Column tetap dipertahankan
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // 1. Ikon (Elemen Paling Menonjol)
              Icon(
                product.icon,
                size: 50.0,
                // [STYLE-WARNA] Menggunakan warna 'primary' dari Tema
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 12.0),

              // 2. Nama Produk (Info Primer)
              Text(
                product.name,
                style: TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.bold,
                  // [STYLE-WARNA] Warna teks standar di atas 'surface'
                  color: Theme.of(context).colorScheme.onSurface,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 6.0),

              // 3. Harga (Info Sekunder)
              Text(
                product.price,
                style: TextStyle(
                  fontSize: 14.0,
                  fontWeight: FontWeight.w500,
                  // [KRITERIA 3: WARNA & KONTRAS (PERBAIKAN)]
                  // Menggunakan 'onSurfaceVariant'
                  // Ini adalah warna sekunder yang didesain
                  // memiliki kontras baik namun tetap 'subtle'.
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}