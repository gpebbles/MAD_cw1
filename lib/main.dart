import 'package:flutter/material.dart';

void main() {
  runApp(const RunMyApp());
}

/// Root widget that holds light/dark ThemeMode state.
class RunMyApp extends StatefulWidget {
  const RunMyApp({super.key});

  @override
  State<RunMyApp> createState() => _RunMyAppState();
}

class _RunMyAppState extends State<RunMyApp> {
  ThemeMode _themeMode = ThemeMode.light; // default to Light

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  ThemeData get _lightTheme => ThemeData(
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        textTheme: const TextTheme(
          headlineMedium: TextStyle(fontSize: 32, fontWeight: FontWeight.w600),
          bodyLarge: TextStyle(fontSize: 18),
        ),
      );

  ThemeData get _darkTheme => ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        textTheme: const TextTheme(
          headlineMedium: TextStyle(fontSize: 32, fontWeight: FontWeight.w600),
          bodyLarge: TextStyle(fontSize: 18),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Counter + Image Toggle',
      debugShowCheckedModeBanner: false,
      theme: _lightTheme,
      darkTheme: _darkTheme,
      themeMode: _themeMode,
      home: HomeScreen(onToggleTheme: _toggleTheme),
    );
  }
}

/// Main screen that implements:
/// - Task 1: Counter + Increment
/// - Task 2: Image Toggle with FadeTransition animation + Theme toggle button
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.onToggleTheme});
  final VoidCallback onToggleTheme;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  // Task 1: Counter state
  int _counter = 0;

  void _incrementCounter() {
    setState(() => _counter += 1);
  }

  void _resetCounter() {
    setState(() => _counter = 0);
  }

  // Task 2: Image Toggle state + animation
  bool _showFirstImage = true;

  // Animation fields
  late final AnimationController _controller;
  late final Animation<double> _fade;

  void _toggleImage() {
    _controller.forward(from: 0.0);
    setState(() {
      _showFirstImage = !_showFirstImage;
    });
  }

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );

    _fade = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );

    _controller.value = 1.0;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildImage() {
    final imageUrlA =
        'https://picsum.photos/seed/flutter_a/600/400'; // image 1
    final imageUrlB =
        'https://picsum.photos/seed/flutter_b/600/400'; // image 2

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Image.network(
        _showFirstImage ? imageUrlA : imageUrlB,
        key: ValueKey<bool>(_showFirstImage),
        width: double.infinity,
        height: 220,
        fit: BoxFit.cover,
        semanticLabel: _showFirstImage ? 'First image' : 'Second image',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter + Image Toggle'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
            children: [
              // Counter Section Task 1
              Text('Counter', style: text.headlineMedium),
              const SizedBox(height: 8),
              Text('Value: $_counter', style: text.bodyLarge),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                runSpacing: 8,
                children: [
                  ElevatedButton(
                    onPressed: _incrementCounter,
                    child: const Text('Increment'),
                  ),
                  OutlinedButton(
                    onPressed: _resetCounter,
                    child: const Text('Reset'),
                  ),
                ],
              ),

              const SizedBox(height: 28),
              const Divider(),

              // Image Toggle Section Task 2
              const SizedBox(height: 16),
              Text('Image Toggle', style: text.headlineMedium),
              const SizedBox(height: 8),

              FadeTransition(
                opacity: _fade,
                child: _buildImage(),
              ),

              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                runSpacing: 8,
                children: [
                  ElevatedButton(
                    onPressed: _toggleImage,
                    child: const Text('Toggle Image'),
                  ),
                  OutlinedButton(
                    onPressed: widget.onToggleTheme,
                    child: const Text('Toggle Light/Dark'),
                  ),
                ],
              ),

              const SizedBox(height: 24),
              _HintCard(),
            ],
          ),
        ),
      ),
    );
  }
}

class _HintCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          'Tips:\n'
          '• Press "Increment" to increase the counter.\n'
          '• Press "Reset" (grad requirement) to set the counter back to 0.\n'
          '• Press "Toggle Image" to switch images with a smooth fade.\n'
          '• Press "Toggle Light/Dark" to switch themes.\n\n'
          'Current theme: ${isDark ? 'Dark' : 'Light'}',
        ),
      ),
    );
  }
}
