import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'firebase_options.dart';

import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/auth/data/auth_repository_impl.dart';
import 'features/auth/presentation/pages/login_page.dart';

import 'features/chat/presentation/bloc/chat_bloc.dart';
import 'features/chat/data/chat_repository_impl.dart';

Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MultiBlocProvider(

      providers: [

   

        BlocProvider(
          create: (_) => AuthBloc(
            AuthRepositoryImpl(
              FirebaseAuth.instance,
            ),
          ),
        ),

      

        BlocProvider(
          create: (_) => ChatBloc(
            ChatRepositoryImpl(
              firestore: FirebaseFirestore.instance,
              auth: FirebaseAuth.instance,
            ),
          ),
        ),

      ],

      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: LoginPage(),
      ),
    );
  }
}