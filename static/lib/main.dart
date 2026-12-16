import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

// The whole app
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'My Study Planner',
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

// The first page. It never changes, so it is a StatelessWidget.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // STATIC: title bar
      appBar: AppBar(title: const Text('My Study Planner')),

      // STATIC: page content
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // STATIC: heading above the list
            Text(
              'My study goals',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),

            // STATIC: goal card 1
            Card(
              child: ListTile(
                leading: Icon(Icons.book),
                title: Text('Mathematics'),
                subtitle: Text('3 hours'),
              ),
            ),

            // STATIC: goal card 2
            Card(
              child: ListTile(
                leading: Icon(Icons.book),
                title: Text('Mobile App Development'),
                subtitle: Text('5 hours'),
              ),
            ),

            // STATIC: goal card 3
            Card(
              child: ListTile(
                leading: Icon(Icons.book),
                title: Text('English'),
                subtitle: Text('2 hours'),
              ),
            ),
          ],
        ),
      ),

      // STATIC: add button (it does nothing yet)
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}
