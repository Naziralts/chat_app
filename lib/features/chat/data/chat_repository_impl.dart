
import 'package:chat_app/features/chat/data/models/%20message_model.dart';
import 'package:chat_app/features/chat/domain/chat_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';



class ChatRepositoryImpl implements ChatRepository {

  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  ChatRepositoryImpl({
    required this.firestore,
    required this.auth,
  });

  @override
  Stream<List<MessageModel>> getMessages() {

    return firestore
        .collection("messages")
        .orderBy("createdAt")
        .snapshots()
        .map((snapshot) {

      return snapshot.docs.map((doc) {
        return MessageModel.fromMap(doc.data());
      }).toList();

    });
  }

  @override
  Future<void> sendMessage(String text) async {

    final user = auth.currentUser;

    await firestore.collection("messages").add({
      "text": text,
      "sender": user?.email ?? "",
      "createdAt": DateTime.now().toIso8601String(),
    });
  }
}