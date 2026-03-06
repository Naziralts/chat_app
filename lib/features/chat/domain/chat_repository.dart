import 'package:chat_app/features/chat/data/models/%20message_model.dart';

abstract class ChatRepository {

  Stream<List<MessageModel>> getMessages();

  Future<void> sendMessage(String text);

}