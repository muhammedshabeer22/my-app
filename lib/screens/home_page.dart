import 'package:flutter/material.dart';
import 'package:my_app/screens/login_page.dart';          
import 'package:shared_preferences/shared_preferences.dart';

class User {
  final int id;
  final String imagePath;
  final String userName;

  User({required this.id, required this.imagePath, required this.userName});
}

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final List<User> allUseres = [
    User(id: 1, imagePath: 'images/1.jpeg', userName: 'Shabeer'),
    User(id: 2, imagePath: 'images/2.jpeg', userName: 'Ashin'),
    User(id: 3, imagePath: 'images/3.jpeg', userName: 'Avirag'),
    User(id: 4, imagePath: 'images/4.jpeg', userName: 'Arshid'),
    User(id: 5, imagePath: 'images/1.jpeg', userName: 'Prashanth'),
    User(id: 6, imagePath: 'images/2.jpeg', userName: 'Ajay'),
    User(id: 7, imagePath: 'images/3.jpeg', userName: 'Shinaj'),
    User(id: 8, imagePath: 'images/4.jpeg', userName: 'Saad'),
    User(id: 9, imagePath: 'images/1.jpeg', userName: 'Safwan'),
    User(id: 10, imagePath: 'images/2.jpeg', userName: 'Abhijith'),
    User(id: 11, imagePath: 'images/3.jpeg', userName: 'John'),
    User(id: 12, imagePath: 'images/4.jpeg', userName: 'Honay'),
  ];

  Future<void> _performLogout() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    await pref.setBool('isLoggedIn', false);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Logout successfully'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: const Color.fromARGB(255, 228, 137, 222),
        ),
      );
    }

    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
      );
    }
  }

  void _handleLogout() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Logout'),
          content: const Text('Are you sure you want to log out?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _performLogout();
              },
              child: const Text('Yes'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "CONTACTS",
          style: TextStyle(
            color: Colors.white,

            fontWeight: FontWeight.bold,
            fontSize: 30,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 252, 37, 155),
        actions: [
          IconButton(
            onPressed: _handleLogout,
            icon: const Icon(Icons.logout, size: 28, color: Colors.white),
            tooltip: 'Logout',
          ),
        ],
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(15),
        ),
      ),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(color: Colors.white),
        child: ListView.builder(
          padding: EdgeInsets.all(20),
          itemCount: allUseres.length,
          itemBuilder: (context, index) {
            final user = allUseres[index];
            return Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                    gradient: LinearGradient(
                      colors: [
                        Color.fromARGB(255, 88, 3, 65),
                        Color.fromARGB(255, 252, 37, 155),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  padding: EdgeInsets.all(12),
                  child: ListTile(
                  leading: _buildImageShape(index, user.imagePath),
                    title: Text(
                      user.userName,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        fontSize: 20,
                      ),
                    ),
                    trailing: IconButton(
                      onPressed: (){},
                      icon: Icon(Icons.phone, size: 30, color: Colors.white),
                    ),
                  ),
                ),
                SizedBox(height: 13),
              ],
            );
          },
        ),
      ),
    );
  }
}

Widget _buildImageShape(int index, String imagePath) {
  if (index % 2 == 0) {
    return Container(
      padding: EdgeInsets.all(2),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: CircleAvatar(radius: 28, backgroundImage: AssetImage(imagePath)),
    );
  } else {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Image.asset(imagePath, height: 60, width: 60, fit: BoxFit.fill),
      ),
    );
  }
}
