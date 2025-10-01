class SignInModel {
  final String? picture;
  final String? name;
  final String email;
  final String? sub;
  final String? identifier;

  SignInModel({
    required this.picture,
    required this.name,
    required this.email,
    required this.identifier,
    required this.sub,
  });

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['picture'] = picture ?? "string";
    data['name'] = name ?? "string";
    data['email'] = email;
    data['sub'] = sub;
    data['identifier'] = identifier;
    return data;
  }
}

class SignInRequest {
  final String username;
  final String password;
  final String sub;
  final String? notificationToken;

  SignInRequest({
    required this.username,
    required this.password,
    required this.sub,
    this.notificationToken,
  });

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['username'] = username;
    data['password'] = password;
    data['sub'] = sub;
    data['notificationToken'] = notificationToken;
    return data;
  }
}
