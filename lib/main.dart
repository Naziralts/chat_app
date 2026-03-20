import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/foundation.dart';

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

  /// Push notification only for mobile
  if (!kIsWeb) {

    await FirebaseMessaging.instance.requestPermission();

    await FirebaseMessaging.instance.subscribeToTopic("chat");

    String? token = await FirebaseMessaging.instance.getToken();
    print("FCM TOKEN: $token");

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {

      print("New notification received");
      print(message.notification?.title);
      print(message.notification?.body);

    });
  }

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