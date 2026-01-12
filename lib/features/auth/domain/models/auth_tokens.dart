class AuthTokens {
  final String accessToken;
  final String refreshToken;
  final String userId;
  final String typeOfUser;
  final String? email;

  AuthTokens({required this.accessToken, required this.refreshToken, required this.userId, required this.typeOfUser, this.email});

  factory AuthTokens.fromJson(Map<String, dynamic> json) => AuthTokens(
        accessToken: json['accessToken'] ?? '',
        refreshToken: json['refreshToken'] ?? '',
        userId: json['userId'] ?? '',
        typeOfUser: json['userType'] ?? json['typeOfUser'] ?? '',
        email: json['email'] ?? '',
      );
}
