import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 20,
            children: [
              TextButton(
                onPressed: () {
                  debugPrint('TextButton');
                },
                child: Text('TextButton'),
              ),
              TextButton.icon(
                icon: Icon(Icons.settings),
                onPressed: () {
                  debugPrint('TextButton');
                },
                label: Text('TextButton'),
              ),
              OutlinedButton(
                onPressed: () {
                  debugPrint('OutlinedButton');
                },
                child: Text('OutlinedButton'),
              ),
              OutlinedButton.icon(
                icon: Icon(Icons.settings),
                onPressed: () {
                  debugPrint('OutlinedButton');
                },
                label: Text('OutlinedButton'),
              ),
              FilledButton(
                onPressed: () {
                  debugPrint('FilledButton');
                },
                child: Text('FilledButton'),
              ),
              FilledButton.icon(
                icon: Icon(Icons.settings),
                onPressed: () {
                  //debug mode or release mode, not production
                  debugPrint('FilledButton');
                },
                label: Text('FilledButton'),
              ),
              GestureDetector(
                onTap: () {
                  if (kDebugMode) {
                    //only in debug mode
                    print('GestureDetector');
                  }
                },
                child: Container(
                  padding: EdgeInsets.all(10.0),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.black87,
                      width: 1.0,
                      style: BorderStyle.solid,
                    ),
                    color: Theme.of(context).buttonTheme.colorScheme!.primary,
                  ),
                  child: Text(
                    'Container with onTap Gesture',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      appBar: AppBar(
        title: Text('Flutter Buttons'),
      ),
    );
  }
}
