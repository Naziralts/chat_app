import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../chat/presentation/pages/chat_page.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  final _formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isHidden = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  bool isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}$').hasMatch(email);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Chat App"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: BlocConsumer<AuthBloc, AuthState>(

          listener: (context, state) {

          
            if (state is AuthLoginSuccess) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => const ChatPage(),
                ),
              );
            }

            /// REGISTER SUCCESS
            if (state is AuthRegisterSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Регистрация успешна"),
                ),
              );
            }

            /// ERROR
            if (state is AuthError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                ),
              );
            }

          },

          builder: (context, state) {

            return Form(
              key: _formKey,

              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [

          

                  TextFormField(
                    controller: emailController,

                    decoration: const InputDecoration(
                      labelText: "Email",
                      border: OutlineInputBorder(),
                    ),

                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Email жазыңыз";
                      }

                      if (!isValidEmail(value)) {
                        return "Туура email жазыңыз";
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 16),

                 
                  TextFormField(
                    controller: passwordController,
                    obscureText: isHidden,

                    decoration: InputDecoration(
                      labelText: "Password",
                      border: const OutlineInputBorder(),

                      suffixIcon: IconButton(
                        icon: Icon(
                          isHidden
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                        onPressed: () {
                          setState(() {
                            isHidden = !isHidden;
                          });
                        },
                      ),
                    ),

                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Пароль жазыңыз";
                      }

                      if (value.length < 6) {
                        return "Пароль минимум 6 символ";
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 20),

                  /// LOGIN BUTTON

                  if (state is AuthLoading)
                    const CircularProgressIndicator()
                  else
                    SizedBox(
                      width: double.infinity,

                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purple,
                        ),

                        onPressed: () {

                          if (_formKey.currentState!.validate()) {

                            context.read<AuthBloc>().add(
                              LoginRequested(
                                email: emailController.text.trim(),
                                password: passwordController.text.trim(),
                              ),
                            );

                          }

                        },

                        child: const Text(
                          "Вход",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),

                  const SizedBox(height: 20),

           
           

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [

                      const Text("Нет аккаунта?"),

                      TextButton(
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.purple,
                        ),

                        onPressed: () {

                          if (_formKey.currentState!.validate()) {

                            context.read<AuthBloc>().add(
                              RegisterRequested(
                                email: emailController.text.trim(),
                                password: passwordController.text.trim(),
                              ),
                            );

                          }

                        },

                        child: const Text("Регистрация"),
                      )

                    ],
                  )

                ],
              ),
            );
          },
        ),
      ),
    );
  }
}