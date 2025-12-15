import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}
class _SignupScreenState extends State<SignupScreen>{
  final _formKey = GlobalKey<FormState>();
  final EmailController = TextEditingController();
  final LoginController = TextEditingController();
  final PassController = TextEditingController();

  Future<void> sendRequest(String login, String pass, String email) async {
    final dio = Dio();

    const url = "https://lab12-ipz-31.requestcatcher.com/signup";

    await dio.post(
      url,
      data: {
        "login": login,
        "password": pass,
        "email":email
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Реєстрація"),
      ),
      body:Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children:[
            Form(
                key: _formKey,
                child:Column(
                  children: [
                    TextFormField(
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(labelText: "Email"),
                        controller: EmailController,

                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Введіть email';
                          }


                          final emailRegex = RegExp(
                              r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$');

                          if (!emailRegex.hasMatch(value)) {
                            return 'Невірний формат email';
                          }
                          return null;

                        }
                    ),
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
                          final email = EmailController.text;
                          final login = LoginController.text;
                          final pass = PassController.text;
                          sendRequest(login, pass, email);
                        }
                      },
                      child: Text('Продовжити'),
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