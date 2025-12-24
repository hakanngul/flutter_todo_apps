import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? email;

  String? password;

  void _getUserInfoFromDevice() async {
    final prefs = await SharedPreferences.getInstance();
    email = prefs.getString("email");
    password = prefs.getString("password");
  }

  @override
  void initState() {
    super.initState();
    _getUserInfoFromDevice();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(30.0),
            child: Column(
              children: [
                Text("Email: ${email ?? "No email found"}"),
                Text("Password: ${password ?? "No password found"}"),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _getUserInfoFromDevice();
                    });
                  },
                  child: Text("Get User Info"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
