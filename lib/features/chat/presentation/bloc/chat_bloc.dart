import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/chat_repository.dart';
import 'chat_event.dart';
import 'chat_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {

  final ChatRepository repository;

  ChatBloc(this.repository) : super(ChatInitial()) {

    /// LOAD MESSAGES

    on<LoadMessages>((event, emit) async {

      emit(ChatLoading());

      await emit.forEach(

        repository.getMessages(),

        onData: (messages) => ChatLoaded(messages),

        onError: (_, __) => const ChatError("Failed to load messages"),
      );
    });

    /// SEND MESSAGE

    on<SendMessage>((event, emit) async {

      try {

        await repository.sendMessage(event.text);

      } catch (e) {

        emit(ChatError(e.toString()));

      }

    });

  }
}