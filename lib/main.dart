import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const Chap4App());
}

class Chap4App extends StatelessWidget {
  const Chap4App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chapter 4',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(

        textTheme: GoogleFonts.poppinsTextTheme(),
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const Chap4Home(),
    );
  }
}

class Chap4Home extends StatelessWidget {
  const Chap4Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('บทที่ 4: รูปภาพ ไอคอน ปุ่ม ฟอนต์')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            _sectionTitle(context, '4.2.1 Image.network (มี Loading/Error)'),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                'https://picsum.photos/seed/flutter/900/300',
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, p) {
                  if (p == null) return child;
                  final v = p.expectedTotalBytes != null
                      ? p.cumulativeBytesLoaded / (p.expectedTotalBytes!)
                      : null;
                  return Container(
                    height: 180,
                    alignment: Alignment.center,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const CircularProgressIndicator(),
                        const SizedBox(height: 8),
                        Text(v == null ? 'Loading...' : '${(v * 100).toStringAsFixed(0)}%'),
                      ],
                    ),
                  );
                },
                errorBuilder: (_, __, ___) => Container(
                  height: 180,
                  color: Colors.black12,
                  alignment: Alignment.center,
                  child: const Icon(Icons.error, size: 48),
                ),
              ),
            ),

            const SizedBox(height: 24),

            _sectionTitle(context, '4.2.2 Image.asset'),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      Image.asset(
                        'assets/images/my_logo.png',
                        height: 80,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(height: 6),
                      const Text('my_logo.png'),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    children: [
                      Image.asset(
                        'assets/images/hero.jpg',
                        height: 80,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                      const SizedBox(height: 6),
                      const Text('hero.jpg'),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            _sectionTitle(context, '4.3 Icons'),
            const SizedBox(height: 8),
            const Wrap(
              spacing: 16,
              runSpacing: 12,
              children: [
                Icon(Icons.star, size: 36, color: Colors.amber, semanticLabel: 'Favorite'),
                Icon(Icons.settings, size: 36, color: Colors.blue, semanticLabel: 'Settings'),
                Icon(Icons.shopping_cart, size: 36, color: Colors.green, semanticLabel: 'Cart'),
                Icon(Icons.camera_alt, size: 36, color: Colors.purple, semanticLabel: 'Camera'),
              ],
            ),

            const SizedBox(height: 24),

            _sectionTitle(context, '4.4 Buttons'),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () => debugPrint('ElevatedButton pressed'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
              ),
              child: const Text('ElevatedButton'),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => debugPrint('TextButton pressed'),
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text('TextButton'),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: () => debugPrint('OutlinedButton pressed'),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.teal, width: 2),
              ),
              child: const Text('OutlinedButton'),
            ),
            const SizedBox(height: 8),
            FilledButton(
              onPressed: () => debugPrint('FilledButton pressed'),
              style: FilledButton.styleFrom(backgroundColor: Colors.orange),
              child: const Text('FilledButton'),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                IconButton(
                  tooltip: 'Settings',
                  onPressed: () => debugPrint('IconButton pressed'),
                  icon: const Icon(Icons.settings),
                ),
                const SizedBox(width: 8),
                const Text('(IconButton)'),
              ],
            ),

            const SizedBox(height: 24),


            _sectionTitle(context, '4.5 SizedBox'),
            const SizedBox(height: 8),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Item 1'),
                SizedBox(height: 10),
                Text('Item 2'),
                SizedBox(height: 20),
                Text('Item 3'),
              ],
            ),

            const SizedBox(height: 24),

            _sectionTitle(context, '4.6 / 4.7 Fonts (Montserrat & Google Fonts)'),
            const SizedBox(height: 8),
            Text('ข้อความนี้ใช้ Montserrat-Regular',
                style: GoogleFonts.montserrat(fontSize: 16)),
            Text('ข้อความนี้ใช้ Montserrat-Bold',
                style: GoogleFonts.montserrat(fontSize: 16, fontWeight: FontWeight.bold)),
            Text('ข้อความนี้ใช้ Montserrat-Italic',
                style: GoogleFonts.montserrat(fontSize: 16, fontStyle: FontStyle.italic)),
            const SizedBox(height: 8),
            Text('ข้อความนี้ใช้ GoogleFonts.prompt()',
                style: GoogleFonts.prompt(fontSize: 16, color: Colors.blue)),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(BuildContext context, String s) =>
      Text(s, style: Theme.of(context).textTheme.titleLarge);
}
