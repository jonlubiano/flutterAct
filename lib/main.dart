import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Interactive List with Functions')),
        body: ListCycleScreen(),
      ),
    );
  }
}

class ListCycleScreen extends StatefulWidget {
  @override
  _ListCycleScreenState createState() => _ListCycleScreenState();
}

class _ListCycleScreenState extends State<ListCycleScreen> {

  List<int> _numbers = [1, 2, 3, 4, 5];

  
  void _incrementNumber(int index) {
    setState(() {
      _numbers[index] += 1; 
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tap a number to increment it:',
            style: TextStyle(fontSize: 18),
          ),
          SizedBox(height: 10),
          
          Expanded(
            child: ListView.builder(
              itemCount: _numbers.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(
                    'Number ${_numbers[index]}',
                    style: TextStyle(fontSize: 20),
                  ),
                  trailing: IconButton(
                    icon: Icon(Icons.add),
                    onPressed: () => _incrementNumber(index), 
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
