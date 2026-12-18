import 'package:material_ui/material_ui.dart';

class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Second Page"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          children: [
            const Text("This is second Page"),
            TextButton(
              onPressed: () => Navigator.pushNamed(context, '/'),
              child: const Text("Go to Main Page"),
            ),
            TextButton(
              onPressed: () => Navigator.pushNamed(context, '/page3'),
              child: const Text("Go to Third Page"),
            ),
          ],
        ),
      ),
    );
  }
}