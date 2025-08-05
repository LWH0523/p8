import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:p8/main.dart';

import 'Profile.dart';

class Login extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    final TextEditingController _usernameController = TextEditingController();
    final TextEditingController _passwordController = TextEditingController();


    return Scaffold(
      appBar: AppBar(
        title: Text('Login UI'),
      ),

      body: Padding(

        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text ('Login'),

            TextField(
              controller: _usernameController,
              decoration: InputDecoration(
                labelText: 'Username',
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 16),

            TextField(
              controller: _passwordController,
              obscureText: true, // hides the password input
              decoration: InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 24),

            ElevatedButton(
              onPressed: (){

                String userName = _usernameController.text;

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProfilePage(userName: userName),
                  ),
                );

              },

              child: Text('Login'),
            )
          ],
        ),
      ),
    );
  }

}