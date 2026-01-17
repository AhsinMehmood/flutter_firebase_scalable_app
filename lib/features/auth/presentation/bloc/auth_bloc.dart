import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_firebase_scalable_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_firebase_scalable_app/features/auth/domain/usecases/sign_in_with_email_usecase.dart';
import 'package:flutter_firebase_scalable_app/features/auth/presentation/bloc/auth_bloc_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository _authRepository;
  final SignInWithEmailUseCase _signInWithEmailUseCase;
  StreamSubscription? _userSubscription;

  AuthBloc({
    required AuthRepository authRepository,
    required SignInWithEmailUseCase signInWithEmailUseCase,
  }) : _authRepository = authRepository,
       _signInWithEmailUseCase = signInWithEmailUseCase,
       super(AuthInitial()) {
    on<AppStarted>(_onAppStarted);
    on<EmailSignInRequested>(_onEmailSignInRequested);
    on<GoogleSignInRequested>(_onGoogleSignInRequested);
    on<SignedOutRequested>(_onSignedOutRequested);
    on<_InternalUpdateUser>((event, emit) => emit(Authenticated(event.user)));
    on<_InternalSignOut>((event, emit) => emit(Unauthenticated()));
  }

  Future<void> _onAppStarted(AppStarted event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    await _userSubscription?.cancel();
    _userSubscription = _authRepository.user.listen((user) {
      if (user != null) {
        add(_InternalUpdateUser(user));
      } else {
        add(_InternalSignOut());
      }
    });
  }

  Future<void> _onEmailSignInRequested(
    EmailSignInRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final result = await _signInWithEmailUseCase(
      SignInWithEmailParams(email: event.email, password: event.password),
    );
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (user) => emit(Authenticated(user)),
    );
  }

  Future<void> _onGoogleSignInRequested(
    GoogleSignInRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final result = await _authRepository.signInWithGoogle();
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (user) => emit(Authenticated(user)),
    );
  }

  Future<void> _onSignedOutRequested(
    SignedOutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    await _authRepository.signOut();
  }

  @override
  Future<void> close() {
    _userSubscription?.cancel();
    return super.close();
  }
}

class _InternalUpdateUser extends AuthEvent {
  final dynamic user;
  const _InternalUpdateUser(this.user);
}

class _InternalSignOut extends AuthEvent {}
