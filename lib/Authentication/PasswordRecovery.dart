import 'package:flutter/material.dart';
import 'package:tspace/Authentication/Login.dart';

void main() {
  runApp(MaterialApp(
    home: PasswordRecovery(),
  ));
}

class PasswordRecovery extends StatefulWidget {
  @override
  _PasswordRecoveryState createState() => _PasswordRecoveryState();
}

void _navigateToNewTab(BuildContext context) {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => LoginPage()),
  );
}

class _PasswordRecoveryState extends State<PasswordRecovery> {
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  bool _hasSixCharacters = false;
  bool _hasNumber = false;

  void _validatePassword(String password) {
    setState(() {
      _hasSixCharacters = password.length >= 6;
      _hasNumber = password.contains(RegExp(r'[0-9]'));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Image.asset(
          'assets/logo.png',
          height: 40,
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 30),
              const Text(
                'Password recovery',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Please enter your new password',
                style: TextStyle(fontSize: 18, color: Colors.black),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _newPasswordController,
                obscureText: true,
                onChanged: _validatePassword,
                decoration: InputDecoration(
                  hintText: 'New Password',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _confirmPasswordController,
                obscureText: true,
                decoration: InputDecoration(
                  hintText: 'Confirm New Password',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Icon(
                    _hasSixCharacters ? Icons.check_circle : Icons.check_circle,
                    color: _hasSixCharacters ? Colors.yellow : Colors.grey[300],
                    size: 18.0,
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Your password must contain:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Icon(
                    _hasSixCharacters ? Icons.check_circle : Icons.check_circle,
                    color:
                        _hasSixCharacters ? Colors.yellow : Colors.yellow[600],
                    size: 18.0,
                  ),
                  const SizedBox(width: 8),
                  const Text('At least 6 character'),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(
                    _hasSixCharacters ? Icons.check_circle : Icons.check_circle,
                    color: _hasSixCharacters ? Colors.yellow : Colors.grey[300],
                    size: 18.0,
                  ),
                  const SizedBox(width: 8),
                  const Text('Contains a number'),
                ],
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.yellow,
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5.0),
                  ),
                ),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return _showSuccessDialog(context);
                    },
                  );
                },
                child: const Text(
                  'Reset',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _showSuccessDialog(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset("assets/popupbook.png", height: 200),
          SizedBox(height: 10),
          Text(
            "Password Reset Successful!",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 5),
          Text(
            "You can now log in using your new password.",
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.yellow[600],
              minimumSize: Size(300, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5),
              ),
            ),
            onPressed: () {
              Navigator.of(context).pop();
              _navigateToNewTab(context);
            },
            child: Text(
              "Close",
              style: TextStyle(color: Colors.black, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
