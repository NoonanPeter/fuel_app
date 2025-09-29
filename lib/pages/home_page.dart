import 'package:flutter/material.dart';
import 'package:fuel_app/widgets/FuelGauge.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _pageIndex = 0;

  final List<Widget> _pages = [
    const Center(child: Text("Dashboard")),
    const Center(child: Text("Statistics"))
  ];

  @override
  Widget build(BuildContext context) {
     return Scaffold(
        appBar: AppBar(
          title: const Text('Fuel App'),
        ),
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const DrawerHeader(decoration: BoxDecoration(color: Colors.green),
              child: Text("Nvigation", style:TextStyle(color: Colors.black, fontSize:24)),
              ),

              ListTile(leading: const Icon(Icons.home),
              title: const Text("Dashboard"),
              onTap: () {
                setState(() => _pageIndex = 0 );
                  Navigator.pop(context);
                },
              ),

              ListTile(leading: const Icon(Icons.stacked_bar_chart),
              title: const Text("Statistics"),
              onTap: () {
                setState(() => _pageIndex = 1);
                  Navigator.pop(context);
              },
              ),
            ],
          ),
        ),
        body: Center(
          child: FuelGauge(percentage: 0.75),
        ),
      );
  }
}