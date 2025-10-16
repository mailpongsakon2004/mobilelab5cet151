import 'package:flutter/material.dart';
import 'screen/item.dart';
import 'screen/addform.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  FlutterError.onError = (FlutterErrorDetails details) {
    FlutterError.presentError(details);
  };

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CET App my151',
      theme: ThemeData(primarySwatch: Colors.red),
      initialRoute: '/',
      routes: {
        '/': (context) => Scaffold(
          appBar: AppBar(
            title: const Text("CET App my151"),
            backgroundColor: const Color.fromARGB(255, 255, 0, 0),
            centerTitle: true,
          ),
          body: const Item(),
        ),
        '/add': (context) => const AddForm(),
      },
    );
  }
}
