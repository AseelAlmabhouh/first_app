import 'package:elancer_ui_app2/widgets/app_text_field.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late TextEditingController _emailTextController;
  late TextEditingController _passwordTextController;
  String? _emailErrorText;
  String? _passwordErrorText;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _emailTextController = TextEditingController();
    _passwordTextController = TextEditingController();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _emailTextController.dispose();
    _passwordTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('LOGIN', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        // padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome back!',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
            ),
            Text(
              'Enter Email and Password',
              style: TextStyle(fontSize: 18, color: Colors.grey.shade700),
            ),
            SizedBox(height: 20),
            AppTextField(
              textEditingController: _emailTextController,
              prefixIcon: Icons.email,
              hint: 'Email',
              textInputType: TextInputType.emailAddress,
              suffixIcon: Icons.send,
              errorText: _emailErrorText,
            ),
            SizedBox(height: 15),
            AppTextField(
              textEditingController: _passwordTextController,
              prefixIcon: Icons.lock,
              hint: 'Password',
              obscureText: true,
              textInputType: TextInputType.text,
              suffixIcon: Icons.send,
              errorText: _passwordErrorText,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => performLogin(),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                minimumSize: Size(double.infinity, 50),
              ),
              child: Text(
                'LOGIN',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void performLogin() {
    if (checkData()) {
      login();
    }
  }

  bool checkData() {
    if (_emailTextController.text.isNotEmpty &&
        _passwordTextController.text.isNotEmpty) {
      checkErrors();
      return true;
    }
    checkErrors();
    showMessage(message: 'Enter required fields!', error: true);
    return false;
  }

  void checkErrors() {
    setState(() {
      _emailErrorText = _emailTextController.text.isEmpty
          ? 'Enter email address'
          : null;
      _passwordErrorText = _passwordTextController.text.isEmpty
          ? 'Enter password'
          : null;
    });
  }

  void login() {
    showMessage(message: 'Logged in successfully');
    Future.delayed(Duration(seconds: 2),(){
      Navigator.pushReplacementNamed(context, '/main_screen');
    });
  }

  void showMessage({required String message, bool error = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: error ? Colors.red : Colors.green,
        duration: Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsetsDirectional.only(end: 30, start: 30, bottom: 20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        elevation: 10,
        // padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        // action: SnackBarAction(
        //   label: 'DONE',
        //   onPressed: () {},
        //   textColor: Colors.orange,
        // ),
      ),
    );
  }
}
