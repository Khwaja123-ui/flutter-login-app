import 'package:flutter/material.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final _formKey = GlobalKey<FormState>();

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("Login Screen"),
      ),

      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(20),

          child: Form(
            key: _formKey,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [

                SizedBox(height: 50),

                Icon(
                  Icons.person,
                  size: 100,
                  color: Colors.blue,
                ),

                SizedBox(height: 30),

                // Email Field
                TextFormField(
                  controller: emailController,

                  decoration: InputDecoration(
                    labelText: "Email",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.email),
                  ),

                  validator: (value) {

                    if (value == null || value.isEmpty) {
                      return "Please enter email";
                    }

                    String pattern =
                        r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';

                    RegExp regex = RegExp(pattern);

                    if (!regex.hasMatch(value)) {
                      return "Enter valid email";
                    }

                    return null;
                  },
                ),

                SizedBox(height: 20),

                // Password Field
                TextFormField(
                  controller: passwordController,
                  obscureText: true,

                  decoration: InputDecoration(
                    labelText: "Password",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.lock),
                  ),

                  validator: (value) {

                    if (value == null || value.isEmpty) {
                      return "Password cannot be empty";
                    }

                    return null;
                  },
                ),

                SizedBox(height: 15),

                // Forgot Password Text
                Align(
                  alignment: Alignment.centerRight,

                  child: Text(
                    "Forgot Password?",
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                SizedBox(height: 30),

                // Login Button
                ElevatedButton(
                  child: Text("Login"),

                  onPressed: () {

                    if (_formKey.currentState!.validate()) {

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => HomeScreen(),
                        ),
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}