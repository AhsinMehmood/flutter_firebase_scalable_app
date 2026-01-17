import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_firebase_scalable_app/features/settings/domain/entities/user_profile_entity.dart';

abstract class SettingsRemoteDataSource {
  Future<UserProfileModel> getUserProfile(String userId);
  Future<void> updateUserProfile(UserProfileModel profile);
}

class UserProfileModel extends UserProfileEntity {
  const UserProfileModel({
    required super.id,
    required super.email,
    super.displayName,
    super.bio,
    super.photoUrl,
  });

  factory UserProfileModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserProfileModel(
      id: doc.id,
      email: data['email'] ?? '',
      displayName: data['displayName'],
      bio: data['bio'],
      photoUrl: data['photoUrl'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'email': email,
      'displayName': displayName,
      'bio': bio,
      'photoUrl': photoUrl,
    };
  }
}

class SettingsRemoteDataSourceImpl implements SettingsRemoteDataSource {
  final FirebaseFirestore _firestore;
  static const String _collectionPath = 'users';

  SettingsRemoteDataSourceImpl(this._firestore);

  @override
  Future<UserProfileModel> getUserProfile(String userId) async {
    final doc = await _firestore.collection(_collectionPath).doc(userId).get();
    if (!doc.exists) throw Exception('Profile not found');
    return UserProfileModel.fromFirestore(doc);
  }

  @override
  Future<void> updateUserProfile(UserProfileModel profile) async {
    await _firestore
        .collection(_collectionPath)
        .doc(profile.id)
        .set(profile.toFirestore(), SetOptions(merge: true));
  }
}
