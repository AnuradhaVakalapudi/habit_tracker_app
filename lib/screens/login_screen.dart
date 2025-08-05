import 'package:flutter/material.dart';
import 'package:habit_tracker_app/providers/auth_provider.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  final _formkey = GlobalKey<FormState>();
  final TextEditingController userController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    //final authprovider = Provider.of<AuthProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(title: Text('LoginScreen'), centerTitle: true),
      body: Form(
        key: _formkey,
        child: Column(
          children: [
            TextFormField(
              decoration: InputDecoration(
                labelText: 'UserName',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.name,
              controller: userController,
              validator: (value) => (value == null || value.isEmpty)
                  ? 'Please Enter UserName'
                  : null,
            ),
            SizedBox(height: 10),
            TextFormField(
              decoration: InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
              obscureText: true,
              keyboardType: TextInputType.name,
              controller: passwordController,
              validator: (value) => (value == null || value.isEmpty)
                  ? 'Please Enter Password'
                  : null,
            ),

            authProvider.isLoading
                ? CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: () async {
                      if (_formkey.currentState!.validate()) {
                        bool success = await authProvider.login(
                          userController.text,
                          passwordController.text,
                        );
                        // ignore: use_build_context_synchronously
                        if (success) onLoginSuccess(context);
                      }
                    },
                    child: Text('Login'),
                  ),
          ],
        ),
      ),
    );
  }

  void onLoginSuccess(context) {
    Navigator.of(context).pushNamedAndRemoveUntil('/habbit', (route) => false);
  }
}
