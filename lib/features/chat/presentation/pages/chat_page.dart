import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../bloc/chat_bloc.dart';
import '../bloc/chat_event.dart';
import '../bloc/chat_state.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {

  final controller = TextEditingController();

  final user = FirebaseAuth.instance.currentUser;

  @override
  void initState() {
    super.initState();

    /// LOAD MESSAGES
    context.read<ChatBloc>().add(LoadMessages());
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Chat"),

        actions: [

          /// LOGOUT
          IconButton(
            icon: const Icon(Icons.logout),

            onPressed: () async {

              await FirebaseAuth.instance.signOut();

              Navigator.pop(context);
            },
          )
        ],
      ),

      body: Column(

        children: [

          /// MESSAGES

          Expanded(
            child: BlocBuilder<ChatBloc, ChatState>(
              builder: (context, state) {

                if (state is ChatLoading) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (state is ChatLoaded) {

                  final messages = state.messages;

                  return ListView.builder(

                    itemCount: messages.length,

                    itemBuilder: (context, index) {

                      final message = messages[index];

                      final isMe = message.sender == user?.email;

                      return Container(

                        alignment: isMe
                            ? Alignment.centerRight
                            : Alignment.centerLeft,

                        padding: const EdgeInsets.all(10),

                        child: Container(

                          padding: const EdgeInsets.all(12),

                          decoration: BoxDecoration(

                            color: isMe
                                ? Colors.purple
                                : Colors.grey[300],

                            borderRadius: BorderRadius.circular(12),
                          ),

                          child: Text(

                            message.text,

                            style: TextStyle(
                              color: isMe
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                        ),
                      );
                    },
                  );
                }

                if (state is ChatError) {
                  return Center(
                    child: Text(state.message),
                  );
                }

                return const SizedBox();
              },
            ),
          ),

          /// INPUT

          Row(
            children: [

              Expanded(
                child: TextField(
                  controller: controller,

                  decoration: const InputDecoration(
                    hintText: "Message...",
                    contentPadding: EdgeInsets.all(10),
                  ),
                ),
              ),

              IconButton(
                icon: const Icon(Icons.send),

                onPressed: () {

                  if (controller.text.trim().isEmpty) return;

                  /// SEND MESSAGE

                  context.read<ChatBloc>().add(
                        SendMessage(controller.text),
                      );

                  controller.clear();
                },
              )
            ],
          )
        ],
      ),
    );
  }
}