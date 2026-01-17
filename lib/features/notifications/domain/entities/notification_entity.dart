import 'package:equatable/equatable.dart';

class NotificationEntity extends Equatable {
  final String title;
  final String body;
  final Map<String, dynamic>? data;

  const NotificationEntity({
    required this.title,
    required this.body,
    this.data,
  });

  @override
  List<Object?> get props => [title, body, data];
}
