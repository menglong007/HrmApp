class SignUpCompanyRequest {
  final String name;
  final String username;
  final String location;
  final String contact;
  final String password;

  SignUpCompanyRequest({
    required this.name,
    required this.username,
    required this.location,
    required this.contact,
    required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'username': username,
      'location': location,
      'contact': contact,
      'password': password,
    };
  }
}
