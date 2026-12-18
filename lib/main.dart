import 'package:material_ui/material_ui.dart';
import 'package:routing/secondpage.dart';
import 'package:routing/thirdpage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Routing Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const MyHomePage(title: "Routing Demo Home Page"),
        '/page2': (context) => const SecondPage(),
        '/page3': (context) => const ThirdPage(),
      },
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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          children: [
            const Text("This is main Page"),
            btntoSecondPage(context),
            btntoThirdPage(context),
          ],
        ),
      ),
    );
  }

  Widget btntoSecondPage(BuildContext context) => TextButton(
        onPressed: () => Navigator.pushNamed(context, '/page2'),
        child: const Text("Go to Second Page"),
      );

  Widget btntoThirdPage(BuildContext context) => TextButton(
        onPressed: () => Navigator.pushNamed(context, '/page3'),
        child: const Text("Go to Third Page"),
      );
}