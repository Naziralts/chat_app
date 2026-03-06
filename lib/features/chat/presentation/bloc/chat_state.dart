import 'package:chat_app/features/chat/data/models/%20message_model.dart';
import 'package:equatable/equatable.dart';


abstract class ChatState extends Equatable {

  const ChatState();

  @override
  List<Object?> get props => [];

}

class ChatInitial extends ChatState {}

class ChatLoading extends ChatState {}

class ChatLoaded extends ChatState {

  final List<MessageModel> messages;

  const ChatLoaded(this.messages);

  @override
  List<Object?> get props => [messages];

}

class ChatError extends ChatState {

  final String message;

  const ChatError(this.message);

  @override
  List<Object?> get props => [message];

}