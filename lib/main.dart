import 'package:flutter/material.dart';

void main() {
  runApp(const StaticResourcesApp());
}

class StaticResourcesApp extends StatelessWidget {
  const StaticResourcesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Static Resources App',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'CustomFont',
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        textTheme: const TextTheme(
          headlineMedium: TextStyle(
            fontFamily: 'CustomFont',
            fontSize: 28,
            fontWeight: FontWeight.w700,
          ),
          bodyLarge: TextStyle(
            fontFamily: 'CustomFont',
            fontSize: 16,
            height: 1.5,
          ),
          bodyMedium: TextStyle(
            fontFamily: 'CustomFont',
            fontSize: 14,
          ),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const List<_ImageCardData> items = [
    _ImageCardData(
      title: 'Первое изображение',
      assetPath: 'assets/images/image1.png',
      description: 'PNG-изображение, подключённое из папки assets/images.',
    ),
    _ImageCardData(
      title: 'Второе изображение',
      assetPath: 'assets/images/image2.png',
      description: 'Пример использования статических ресурсов во Flutter.',
    ),
    _ImageCardData(
      title: 'Третье изображение',
      assetPath: 'assets/images/image3.png',
      description: 'Экран использует кастомную тему и пользовательский шрифт.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Static Resources App'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Статические ресурсы во Flutter',
            style: theme.textTheme.headlineMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'На этом экране отображаются три локальных изображения и текст с подключённым пользовательским шрифтом.',
            style: theme.textTheme.bodyLarge,
          ),
          const SizedBox(height: 20),
          ...items.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Card(
                  elevation: 2,
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AspectRatio(
                        aspectRatio: 16 / 10,
                        child: Image.asset(
                          item.assetPath,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.title,
                              style: theme.textTheme.titleLarge?.copyWith(
                                fontFamily: 'CustomFont',
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              item.description,
                              style: theme.textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              )),
        ],
      ),
    );
  }
}

class _ImageCardData {
  final String title;
  final String assetPath;
  final String description;

  const _ImageCardData({
    required this.title,
    required this.assetPath,
    required this.description,
  });
}
