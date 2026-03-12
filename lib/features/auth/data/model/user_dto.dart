import 'dart:convert';

import 'package:equatable/equatable.dart';

class UserDto extends Equatable {
  final String password;
  final String agentId;
  final String agentName;

  const UserDto({
    required this.password,
    required this.agentId,
    required this.agentName,
  });

  factory UserDto.fromJson(Map<String, dynamic> json) {
    return UserDto(
      password: json['password'] as String? ?? '',
      agentId: json['agentId'] as String? ?? '',
      agentName: json['agentName'] as String? ?? '',
    );
  }

  factory UserDto.empty() {
    return UserDto(password: '', agentId: '', agentName: '');
  }

  UserDto copyWith({String? password, String? agentId, String? agentName}) {
    return UserDto(
      password: password ?? this.password,
      agentId: agentId ?? this.agentId,
      agentName: agentName ?? this.agentName,
    );
  }

  Map<String, dynamic> toMapLogin() {
    return {'password': password, 'agentId': agentId};
  }

  String toJsonLogin() => json.encode(toMapLogin());

  @override
  List<Object> get props => [password, agentId, agentName];
}
