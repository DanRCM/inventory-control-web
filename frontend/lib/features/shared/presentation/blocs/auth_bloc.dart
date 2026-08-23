import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(const AuthState()) {
    on<ChangeActiveUser>((event, emit) {
      emit(state.copyWith(currentUser: event.userName));
    });
  }
}
