
import 'package:chat_app/features/auth/domain/auth_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {

  final AuthRepository repository;

  AuthBloc(this.repository) : super(AuthInitial()) {

    /// LOGIN
    on<LoginRequested>((event, emit) async {
      emit(AuthLoading());

      try {

        await repository.login(
          event.email,
          event.password,
        );

        emit(AuthLoginSuccess());

      } catch (e) {

        emit(AuthError(e.toString()));

      }
    });

   
    on<RegisterRequested>((event, emit) async {
      emit(AuthLoading());

      try {

        await repository.register(
          event.email,
          event.password,
        );

        emit(AuthRegisterSuccess());

      } catch (e) {

        emit(AuthError(e.toString()));

      }
    });

 
    on<LogoutRequested>((event, emit) async {

      await repository.logout();

      emit(AuthInitial());

    });

  }
}