import 'package:flutter/material.dart';

class MainPage extends StatefulWidget {
  const MainPage({
    super.key,
  });

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final ValueNotifier<int> counterNotifier = ValueNotifier<int>(0);

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    counterNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [Text('Material App Bar'), Spacer(), Icon(Icons.search)],
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          LeitorCounter(counterNotifier: counterNotifier),
        ],
      ),
      floatingActionButton: Actions(counterNotifier: counterNotifier),
    );
  }
}

class Actions extends StatelessWidget {
  const Actions({
    super.key,
    required this.counterNotifier,
  });

  final ValueNotifier<int> counterNotifier;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Spacer(),
        FloatingActionButton(
          onPressed: () {
            counterNotifier.value -= 1;
          },
          child: const Icon(Icons.minimize),
        ),
        SizedBox(
          width: 10,
        ),
        FloatingActionButton(
          onPressed: () {
            counterNotifier.value += 1;
          },
          child: const Icon(Icons.add),
        ),
      ],
    );
  }
}

class LeitorCounter extends StatelessWidget {
  const LeitorCounter({
    required this.counterNotifier,
    super.key,
  });

  final ValueNotifier<int> counterNotifier;

  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        print("click");
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ValueListenableBuilder<int>(
            valueListenable: counterNotifier,
            builder: (context, value, child) {
              return Text(
                value.toString(),
                textAlign: TextAlign.start,
                style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
              );
            },
          ),
          Text(
            'clicks',
            textAlign: TextAlign.start,
            style: TextStyle(
              fontSize: 50,
            ),
          )
        ],
      ),
    );
  }
}
