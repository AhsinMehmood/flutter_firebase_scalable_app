import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_firebase_scalable_app/app/app.dart';
import 'package:flutter_firebase_scalable_app/app/app_bloc_observer.dart';
import 'package:flutter_firebase_scalable_app/core/config/app_config.dart';
import 'package:flutter_firebase_scalable_app/core/config/injection.dart';
import 'package:flutter_firebase_scalable_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter_firebase_scalable_app/features/auth/presentation/bloc/auth_bloc_state.dart';
import 'package:flutter_firebase_scalable_app/features/notifications/presentation/cubit/notification_cubit.dart';
import 'package:flutter_firebase_scalable_app/features/settings/presentation/bloc/profile_bloc.dart';
import 'package:flutter_firebase_scalable_app/features/settings/presentation/theme_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Config for Dev flavor
  AppConfig.setConfig(
    appName: 'Scalable App Dev',
    apiBaseUrl: 'https://api-dev.example.com',
    flavor: Flavor.dev,
    version: '1.0.0',
    buildNumber: '1',
  );

  // Initialize Injection
  await configureDependencies();

  // Global Bloc Observer
  Bloc.observer = AppBlocObserver();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<ThemeCubit>(create: (_) => getIt<ThemeCubit>()),
        BlocProvider<AuthBloc>(
          create: (_) => getIt<AuthBloc>()..add(AppStarted()),
        ),
        BlocProvider<NotificationCubit>(
          create: (_) => getIt<NotificationCubit>()..init(),
        ),
        BlocProvider<ProfileBloc>(create: (_) => getIt<ProfileBloc>()),
      ],
      child: const App(),
    ),
  );
}
