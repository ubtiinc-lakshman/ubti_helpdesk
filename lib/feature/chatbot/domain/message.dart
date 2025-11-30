import 'package:equatable/equatable.dart';

enum Role { user, assistant, system }

class Message extends Equatable {
  final String id;
  final Role role;
  final String content;
  final DateTime timestamp;

  const Message({
    required this.id,
    required this.role,
    required this.content,
    required this.timestamp,
  });

  @override
  List<Object?> get props => [id, role, content, timestamp];
}
