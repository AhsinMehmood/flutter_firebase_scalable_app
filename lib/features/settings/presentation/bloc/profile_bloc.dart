import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_firebase_scalable_app/features/settings/domain/repositories/settings_repository.dart';
import 'package:flutter_firebase_scalable_app/features/settings/presentation/bloc/profile_bloc_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final SettingsRepository _settingsRepository;

  ProfileBloc(this._settingsRepository) : super(ProfileInitial()) {
    on<LoadProfile>(_onLoadProfile);
    on<UpdateProfile>(_onUpdateProfile);
  }

  Future<void> _onLoadProfile(
    LoadProfile event,
    Emitter<ProfileState> emit,
  ) async {
    emit(ProfileLoading());
    final result = await _settingsRepository.getUserProfile(event.userId);
    result.fold(
      (failure) => emit(ProfileError(failure.message)),
      (profile) => emit(ProfileLoaded(profile)),
    );
  }

  Future<void> _onUpdateProfile(
    UpdateProfile event,
    Emitter<ProfileState> emit,
  ) async {
    emit(ProfileLoading());
    final result = await _settingsRepository.updateUserProfile(event.profile);
    result.fold(
      (failure) => emit(ProfileError(failure.message)),
      (_) => add(LoadProfile(event.profile.id)),
    );
  }
}
