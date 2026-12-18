import 'package:material_ui/material_ui.dart';

class ThirdPage extends StatelessWidget {
  const ThirdPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Third Page"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          children: [
            const Text("This is third Page"),
            TextButton(
              onPressed: () => Navigator.pushNamed(context, '/'),
              child: const Text("Go to Main Page"),
            ),
            TextButton(
              onPressed: () => Navigator.pushNamed(context, '/page2'),
              child: const Text("Go to Second Page"),
            ),
          ],
        ),
      ),
    );
  }
}