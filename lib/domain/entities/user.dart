import 'package:equatable/equatable.dart';

class User extends Equatable {
  const User({
    required this.id,
    required this.email,
    this.displayName,
    this.photoData, // Changed from photoUrl to photoData for base64 storage
    this.createdAt,
    this.updatedAt,
    this.emailVerified,
  });

  final String id;
  final String email;
  final String? displayName;
  final String?
  photoData; // Changed from photoUrl to photoData for base64 storage
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final bool? emailVerified;

  @override
  List<Object?> get props => [
    id,
    email,
    displayName,
    photoData, // Changed from photoUrl to photoData
    createdAt,
    updatedAt,
    emailVerified,
  ];
}
