import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'package:flutter_firebase_scalable_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:flutter_firebase_scalable_app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:flutter_firebase_scalable_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_firebase_scalable_app/features/auth/domain/usecases/sign_in_with_email_usecase.dart';
import 'package:flutter_firebase_scalable_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter_firebase_scalable_app/features/notifications/data/datasources/fcm_remote_data_source.dart';
import 'package:flutter_firebase_scalable_app/features/notifications/data/repositories/notification_repository_impl.dart';
import 'package:flutter_firebase_scalable_app/features/notifications/domain/repositories/notification_repository.dart';
import 'package:flutter_firebase_scalable_app/features/notifications/presentation/cubit/notification_cubit.dart';
import 'package:flutter_firebase_scalable_app/features/settings/data/datasources/settings_remote_data_source.dart';
import 'package:flutter_firebase_scalable_app/features/settings/data/repositories/settings_repository_impl.dart';
import 'package:flutter_firebase_scalable_app/features/settings/domain/repositories/settings_repository.dart';
import 'package:flutter_firebase_scalable_app/features/settings/presentation/bloc/profile_bloc.dart';
import 'package:flutter_firebase_scalable_app/features/settings/presentation/theme_cubit.dart';

final getIt = GetIt.instance;

@InjectableInit()
Future<void> configureDependencies() async {
  final prefs = await SharedPreferences.getInstance();
  getIt.registerLazySingleton<SharedPreferences>(() => prefs);

  getIt.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  getIt.registerLazySingleton<FirebaseFirestore>(
    () => FirebaseFirestore.instance,
  );
  getIt.registerLazySingleton<FirebaseMessaging>(
    () => FirebaseMessaging.instance,
  );
  getIt.registerLazySingleton<GoogleSignIn>(() => GoogleSignIn());

  // Data Sources
  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () =>
        AuthRemoteDataSourceImpl(getIt<FirebaseAuth>(), getIt<GoogleSignIn>()),
  );

  // Repositories
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(getIt<AuthRemoteDataSource>()),
  );

  // Use Cases
  getIt.registerLazySingleton<SignInWithEmailUseCase>(
    () => SignInWithEmailUseCase(getIt<AuthRepository>()),
  );

  // Blocs
  getIt.registerFactory<AuthBloc>(
    () => AuthBloc(
      authRepository: getIt<AuthRepository>(),
      signInWithEmailUseCase: getIt<SignInWithEmailUseCase>(),
    ),
  );

  // Notifications
  getIt.registerLazySingleton<FcmRemoteDataSource>(
    () => FcmRemoteDataSourceImpl(getIt<FirebaseMessaging>()),
  );
  getIt.registerLazySingleton<NotificationRepository>(
    () => NotificationRepositoryImpl(getIt<FcmRemoteDataSource>()),
  );
  getIt.registerFactory<NotificationCubit>(
    () => NotificationCubit(getIt<NotificationRepository>()),
  );

  // Settings & Profile
  getIt.registerLazySingleton<SettingsRemoteDataSource>(
    () => SettingsRemoteDataSourceImpl(getIt<FirebaseFirestore>()),
  );
  getIt.registerLazySingleton<SettingsRepository>(
    () => SettingsRepositoryImpl(getIt<SettingsRemoteDataSource>()),
  );
  getIt.registerFactory<ProfileBloc>(
    () => ProfileBloc(getIt<SettingsRepository>()),
  );

  getIt.registerFactory<ThemeCubit>(
    () => ThemeCubit(getIt<SharedPreferences>()),
  );
}

@module
abstract class RegisterModule {
  @preResolve
  Future<SharedPreferences> get prefs => SharedPreferences.getInstance();

  @lazySingleton
  FirebaseAuth get firebaseAuth => FirebaseAuth.instance;

  @lazySingleton
  FirebaseFirestore get firestore => FirebaseFirestore.instance;

  @lazySingleton
  FirebaseMessaging get messaging => FirebaseMessaging.instance;

  @lazySingleton
  GoogleSignIn get googleSignIn => GoogleSignIn();
}
