import 'package:flutter/material.dart';
import './sign_up_screen.dart';
import './reset_pass_screen.dart';
import 'package:dio/dio.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}
class _SignInScreenState extends State<SignInScreen> {
  final _formKey = GlobalKey<FormState>();
  final LoginController = TextEditingController();
  final PassController = TextEditingController();


  Future<void> sendRequest(String login, String pass) async {
    final dio = Dio();

    const url = "https://lab12-ipz-31.requestcatcher.com/signin";

    await dio.post(
      url,
      data: {
        "login": login,
        "password": pass,
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Вхід'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                        decoration: InputDecoration(labelText: "Login"),
                        controller: LoginController,
                        validator: (value) {
                          if(value == null || value.isEmpty) {
                            return("введіть логін");
                          }
                          return null;

                        }
                    ),
                    TextFormField(
                        decoration: InputDecoration(labelText: "password"),
                        controller: PassController,
                        validator: (value) {
                          if (value.toString().length < 7){
                            return('Пароль має бути мінімум 7 символів');
                          }
                          return null;

                        }
                    ),
                    const SizedBox(height: 20),

                    ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          final login = LoginController.text;
                          final pass = PassController.text;
                          sendRequest(login, pass);
                        }
                      },
                      child: Text('Продовжити'),
                    ),

                    const SizedBox(height: 10),


                    Row(children: [

                      OutlinedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SignupScreen(),
                            ),
                          );
                        },
                        child: const Text("Sign up"),
                      ),


                      const SizedBox(width: 10),


                      OutlinedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ResetPasswordScreen(),
                            ),
                          );
                        },
                        child: const Text("Forgor the password"),
                      ),
                    ],
                    )
                  ],
                )
            ),
          ],
        ),
      ),
    );
  }
}