import 'package:chat_app/features/auth/domain/auth_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:chat_app/features/auth/presentation/pages/login_page.dart';
import 'package:chat_app/features/auth/presentation/bloc/auth_bloc.dart';


/// Fake Repository (Firebase жок)
class FakeAuthRepository implements AuthRepository {
  @override
  Future<void> login(String email, String password) async {}

  @override
  Future<void> register(String email, String password) async {}

  @override
  Future<void> logout() async {}
}

void main() {

  testWidgets("Login UI көрсөтүлөт", (WidgetTester tester) async {

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider(
          create: (_) => AuthBloc(FakeAuthRepository()),
          child: const LoginPage(),
        ),
      ),
    );

    await tester.pump(); 

    expect(find.text("Вход"), findsOneWidget);
    expect(find.text("Регистрация"), findsOneWidget);

  });

}