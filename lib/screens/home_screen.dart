import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _todoController = TextEditingController();
  final List<String> _todos = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Görev Uygulaması"),
        titleTextStyle: TextStyle(color: Colors.white, fontSize: 24),
        backgroundColor: Colors.blue.shade700,
      ),
      body: Center(
        child: Column(children: [_addTodoWidget(), _todoListWidget()]),
      ),
    );
  }

  Expanded _todoListWidget() {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: ListView.separated(
          itemCount: 5,
          itemBuilder: (context, index) {
            return ListTile(title: Text("Görev $index"));
          },
          separatorBuilder: (context, index) {
            return const Divider(color: Colors.blueGrey);
          },
        ),
      ),
    );
  }

  Container _addTodoWidget() {
    return Container(
      margin: EdgeInsets.all(20),
      child: TextField(
        decoration: InputDecoration(
          suffixIcon: IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              setState(() {
                _todos.add(_todoController.text);
                _todoController.clear();
              });
            },
          ),
          border: OutlineInputBorder(),
          isDense: true,
          hintText: "Görev Ekle",
          hintStyle: TextStyle(color: Colors.black),
        ),
        controller: _todoController,
      ),
    );
  }
}
