import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_application_2/services/database.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _todoController = TextEditingController();

  void _addTodo() {
    if (_todoController.text.isNotEmpty) {
      context.read<DatabaseService>().addTodo(_todoController.text);
      _todoController.clear();
    }
  }

  void _fetchTodo() {
    context.read<DatabaseService>().fetchTodos();
  }

  @override
  void initState() {
    _fetchTodo();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          "Günlük Planlarım",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Stack(
        children: [
          // Gradient Background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
              ),
            ),
          ),
          SafeArea(
            child: Consumer<DatabaseService>(
              builder: (context, databaseService, child) => Column(
                children: [
                  _buildHeader(context, databaseService),
                  _buildInputArea(context),
                  Expanded(
                    child: databaseService.currentTodos.isEmpty
                        ? _buildEmptyState()
                        : _buildTodoList(databaseService),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, DatabaseService databaseService) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Merhaba!",
                style: TextStyle(
                  color: Colors.white.withAlpha(200),
                  fontSize: 16,
                ),
              ),
              const Text(
                "İşte Görevlerin",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withAlpha(50),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Text(
              "${databaseService.currentTodos.where((t) => !t.isDone).length} Kalan",
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputArea(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(25),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withAlpha(50)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: TextField(
              controller: _todoController,
              style: const TextStyle(color: Colors.white),
              onSubmitted: (_) => _addTodo(),
              decoration: InputDecoration(
                hintText: "Yeni bir görev ekle...",
                hintStyle: TextStyle(color: Colors.white.withAlpha(150)),
                border: InputBorder.none,
                suffixIcon: IconButton(
                  icon: const Icon(
                    Icons.add_circle,
                    color: Colors.white,
                    size: 30,
                  ),
                  onPressed: _addTodo,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTodoList(DatabaseService databaseService) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      itemCount: databaseService.currentTodos.length,
      itemBuilder: (context, index) {
        final todo = databaseService.currentTodos[index];
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: todo.isDone
                ? Colors.white.withAlpha(25)
                : Colors.white.withAlpha(50),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: todo.isDone
                  ? Colors.transparent
                  : Colors.white.withAlpha(75),
            ),
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 4,
            ),
            leading: GestureDetector(
              onTap: () => databaseService.updateTodo(
                id: todo.id,
                isDone: !todo.isDone,
                text: todo.text,
              ),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: todo.isDone ? Colors.greenAccent : Colors.transparent,
                  border: Border.all(
                    color: todo.isDone ? Colors.greenAccent : Colors.white,
                    width: 2,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(2.0),
                  child: Icon(
                    Icons.check,
                    size: 20,
                    color: todo.isDone ? Colors.white : Colors.transparent,
                  ),
                ),
              ),
            ),
            title: Text(
              todo.text,
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                decoration: todo.isDone
                    ? TextDecoration.lineThrough
                    : TextDecoration.none,
                decorationColor: Colors.white70,
                decorationThickness: 2,
              ),
            ),
            trailing: IconButton(
              icon: Icon(
                Icons.delete_outline,
                color: Colors.white.withAlpha(150),
              ),
              onPressed: () => databaseService.deleteTodo(todo.id),
            ),
          ),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.task_alt, size: 100, color: Colors.white.withAlpha(50)),
          const SizedBox(height: 16),
          Text(
            "Henüz görev yok",
            style: TextStyle(color: Colors.white.withAlpha(150), fontSize: 18),
          ),
          Text(
            "Hadi bir şeyler ekleyelim!",
            style: TextStyle(color: Colors.white.withAlpha(100), fontSize: 14),
          ),
        ],
      ),
    );
  }
}
