import 'package:equatable/equatable.dart';

class UserProfileEntity extends Equatable {
  final String id;
  final String email;
  final String? displayName;
  final String? bio;
  final String? photoUrl;

  const UserProfileEntity({
    required this.id,
    required this.email,
    this.displayName,
    this.bio,
    this.photoUrl,
  });

  @override
  List<Object?> get props => [id, email, displayName, bio, photoUrl];
}
