import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hello World',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 181, 155, 224),
        ),
      ),
      home: const MyHomePage(title: 'Hello World'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String _message = "¡Bienvenido a Hello World!";
  Color _iconColor = Colors.deepPurple;
  int _clicks = 0;
  final TextEditingController _controller = TextEditingController();
  double _fontSize = 28;

  void _showHello() {
    setState(() {
      _message = "¡Hola Mundo!";
      _clicks++;
      _animateFontSize();
    });
  }

  void _showGoodbye() {
    setState(() {
      _message = "¡Adiós Mundo!";
      _clicks++;
      _animateFontSize();
    });
  }

  void _showCustomMessage() {
    setState(() {
      _message = _controller.text.isEmpty
          ? "Escribe algo..."
          : _controller.text;
      _clicks++;
      _animateFontSize();
    });
  }

  void _changeIconColor() {
    setState(() {
      _iconColor = Color(
        (0xFF000000 +
                (0x00FFFFFF * (DateTime.now().millisecond % 1000) ~/ 1000))
            .toInt(),
      // ignore: deprecated_member_use
      ).withOpacity(1.0);
      _clicks++;
    });
  }

  void _animateFontSize() {
    _fontSize = 36;
    Future.delayed(const Duration(milliseconds: 300), () {
      setState(() {
        _fontSize = 28;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                child: Icon(Icons.language, size: 80, color: _iconColor),
              ),
              const SizedBox(height: 24),
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 300),
                style: TextStyle(fontSize: _fontSize, color: Colors.black),
                child: Text(_message, textAlign: TextAlign.center),
              ),
              const SizedBox(height: 16),
              Text(
                "Clicks: $_clicks",
                style: TextStyle(fontSize: 16, color: Colors.grey[700]),
              ),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32.0),
                child: TextField(
                  controller: _controller,
                  decoration: const InputDecoration(
                    labelText: "Escribe tu propio mensaje",
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: _showCustomMessage,
                icon: const Icon(Icons.send),
                label: const Text("Mostrar mensaje"),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: _showHello,
                    child: const Text("Saludar"),
                  ),
                  const SizedBox(width: 16),
                  ElevatedButton(
                    onPressed: _showGoodbye,
                    child: const Text("Despedir"),
                  ),
                  const SizedBox(width: 16),
                  ElevatedButton(
                    onPressed: _changeIconColor,
                    child: const Text("Cambiar color"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
