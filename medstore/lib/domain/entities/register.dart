class RegisterModel {
  final String userName;
  final String email;
  final String userPassword;
  final String firstName;
  final String lastName;
  final String phone;
  final DateTime dateOfBirth;
  final String wilaya;
  final String commune;

  RegisterModel({
    required this.userName,
    required this.email,
    required this.userPassword,
    required this.firstName,
    required this.lastName,
    required this.phone,
    required this.dateOfBirth,
    required this.wilaya,
    required this.commune,
  });

  Map<String, dynamic> toJson() {
    return {
      'userName': userName,
      'email': email,
      'userPassword': userPassword,
      'firstName': firstName,
      'lastName': lastName,
      'phone': phone,
      'dateOfBirth': dateOfBirth.toIso8601String(),
      'wilaya': wilaya,
      'commune': commune,
    };
  }
}
