import 'dart:convert';

import 'package:equatable/equatable.dart';

class UserDto extends Equatable {
  final String password;
  final String agentId;

  const UserDto({required this.password, required this.agentId});

  factory UserDto.empty() {
    return UserDto(password: '', agentId: '');
  }

  UserDto copyWith({String? password, String? agentId}) {
    return UserDto(
      password: password ?? this.password,
      agentId: agentId ?? this.agentId,
    );
  }

  Map<String, dynamic> toMapLogin() {
    return {'password': password, 'agentId': agentId};
  }

  @override
  List<Object> get props => [password, agentId];
}

class UserModel extends Equatable {
  final String agentName;
  final String token;
  const UserModel({required this.agentName, required this.token});

  factory UserModel.fromJson(String source) =>
      UserModel.fromMap(json.decode(source));
  factory UserModel.fromMap(Map<String, dynamic> json) {
    return UserModel(
      token: json['token'] as String? ?? '',
      agentName: json['agentName'] as String? ?? '',
    );
  }

  factory UserModel.empty() {
    return UserModel(token: '', agentName: '');
  }

  UserModel copyWith({String? token, String? agentName}) {
    return UserModel(
      token: token ?? this.token,
      agentName: agentName ?? this.agentName,
    );
  }

  bool get isEmpty => this == UserDto.empty() || agentName.isEmpty;

  String toJson() => json.encode(toMap());

  Map<String, dynamic> toMap() {
    return {'agentName': agentName, 'token': token};
  }

  @override
  List<Object> get props => [token, agentName];
}
