import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  AuthBloc() : super(AuthInitial()) {
    /// Khi app khởi động → kiểm tra trạng thái user
    on<AuthStarted>((event, emit) async {
      emit(AuthLoading());
      _auth.authStateChanges().listen((user) {
        if (user == null) {
          add(AuthLoggedOut());
        } else {
          add(AuthLoggedIn(user));
        }
      });
    });

    /// Người dùng đăng nhập
    on<AuthLoginRequested>((event, emit) async {
      emit(AuthLoading());
      try {
        await _auth.signInWithEmailAndPassword(
          email: event.email,
          password: event.password,
        );
      } catch (e) {
        emit(AuthFailure(e.toString()));
      }
    });

    /// Người dùng đăng ký tài khoản
    on<AuthRegisterRequested>((event, emit) async {
      emit(AuthLoading());
      try {
        await _auth.createUserWithEmailAndPassword(
          email: event.email,
          password: event.password,
        );
      } catch (e) {
        emit(AuthFailure(e.toString()));
      }
    });

    /// Firebase báo là đã đăng nhập → chuyển state sang Authenticated
    on<AuthLoggedIn>((event, emit) {
      emit(AuthAuthenticated(event.user));
    });

    /// Firebase báo là đã đăng xuất
    on<AuthLoggedOut>((event, emit) {
      emit(AuthUnauthenticated());
    });

    /// Người dùng bấm nút Đăng xuất
    on<AuthLogoutRequested>((event, emit) async {
      await _auth.signOut();
    });
  }
}
