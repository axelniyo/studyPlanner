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

// The first page. Its data changes, so it is a StatefulWidget.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // LOGIC: the data (a List of Maps)
  List<Map<String, dynamic>> goals = [
    {'subject': 'Mathematics', 'hours': 3, 'done': false},
    {'subject': 'Mobile App Development', 'hours': 5, 'done': false},
    {'subject': 'English', 'hours': 2, 'done': false},
  ];

  // LOGIC: add a sample goal
  void addGoal() {
    setState(() {
      goals.add({'subject': 'New subject', 'hours': 1, 'done': false});
    });
  }

  // LOGIC: change done to not done, or not done to done
  void toggleGoal(int index) {
    setState(() {
      goals[index]['done'] = !goals[index]['done'];
    });
  }

  // LOGIC: remove a goal
  void deleteGoal(int index) {
    setState(() {
      goals.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // STATIC: title bar
      appBar: AppBar(title: const Text('My Study Planner')),

      // STATIC: page content
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // STATIC: heading above the list
            const Text(
              'My study goals',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            // CONNECTION 1: the goals list (data) is shown on the screen
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.only(bottom: 80),
                itemCount: goals.length,
                itemBuilder: (context, index) {
                  final goal = goals[index];

                  // STATIC: one goal card
                  return Card(
                    child: ListTile(
                      leading: Checkbox(
                        value: goal['done'],
                        onChanged: (value) => toggleGoal(index),
                      ),
                      title: Text(
                        goal['subject'],
                        style: TextStyle(
                          decoration: goal['done']
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                        ),
                      ),
                      subtitle: Text('${goal['hours']} hours'),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () => deleteGoal(index),
                      ),
                      onTap: () => toggleGoal(index),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      // CONNECTION 2: the button runs the addGoal function
      floatingActionButton: FloatingActionButton(
        onPressed: addGoal,
        child: const Icon(Icons.add),
      ),
    );
  }
}
