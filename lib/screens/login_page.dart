import 'package:flutter/material.dart';
import 'package:my_app/screens/home_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginState();
}
class _LoginState extends State<LoginPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _userCtrl = TextEditingController();
  final TextEditingController _passCtrl = TextEditingController();

  final String _username = "admin";
  final String _password = "1234";

  Future<void> _login() async {
    if (_formKey.currentState!.validate()) {
      String user = _userCtrl.text.trim();
      String pass = _passCtrl.text.trim();

      if (user == _username && pass == _password) {
        final SharedPreferences pref = await SharedPreferences.getInstance();
        await pref.setBool('isLoggedIn', true);

        if (mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => Homepage()),
          );
        }
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Login Successfully'),
              behavior: SnackBarBehavior.floating,
          backgroundColor: const Color.fromARGB(255, 228, 137, 222),
            ),
          );
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Incorrect username or password"),
            behavior: SnackBarBehavior.floating,
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    super.dispose();
    _passCtrl.dispose();
    _userCtrl.dispose();
  }

  bool _isPasswordVisible = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: const Color.fromARGB(255, 223, 125, 179),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 150),
              child: Center(
                child: Text(
                  "LOGIN",
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.w900,
                    color:Colors.white,
                  ),
                ),
              ),
            ),

           Form(
              key: _formKey,
              child: Container(
                padding: EdgeInsets.all(20),
                width: 330,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 228, 137, 222),
                  borderRadius: BorderRadius.circular(40),
                  boxShadow: [
                    BoxShadow(
                      // color: Colors.black,
                      offset: Offset(10, 10),
                      blurRadius:10,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 80),
                    TextFormField(
                      controller: _userCtrl,
                      decoration: InputDecoration(
                        labelText: "Username",
                        filled: true,
                        fillColor: const Color.fromARGB(255, 236, 172, 220),
                        hintText: "Enter Your Name",
                        prefixIcon: Icon(Icons.person),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Enter a username";
                        } else {
                          return null;
                        }
                      },
                    ),
                    const SizedBox(height: 35),
                    TextFormField(
                      controller: _passCtrl,
                      obscureText: !_isPasswordVisible,
                      decoration: InputDecoration(
                        labelText: "Password",
                        hintText: "Password",
                        filled: true,
                        fillColor: const Color.fromARGB(255, 236, 172, 220),
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              _isPasswordVisible = !_isPasswordVisible;
                            });
                          },
                          icon: Icon(
                            _isPasswordVisible
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Enter password";
                        } else if (value.trim().length < 4) {
                          return "Password must be 4+ characters";
                        } else {
                          return null;
                        }
                      },
                    ),
                    const SizedBox(height: 35),
                    SizedBox(
                      child: ElevatedButton(
                        onPressed: () => _login(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purple,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text("Log In"),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
