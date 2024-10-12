class OtherRoleJuhacarModel {
  String role;
  bool status;

  OtherRoleJuhacarModel({required this.role, required this.status});

  // Constructor to create an instance from a map (JSON)
  OtherRoleJuhacarModel.fromMap(Map<String, dynamic> map)
      : role = map['role'],
        status = map['status'];

  // Method to convert the instance to a map (for JSON encoding)
  Map<String, dynamic> toJson() {
    return {
      'role': role,
      'status': status,
    };
  }


  // Convert the model instance to JSON
  Map<String, dynamic> toJsonID() {
    return <String, dynamic>{
      'role': this.role ?? '',
      'status': this.status ?? false,
    };
  }
}