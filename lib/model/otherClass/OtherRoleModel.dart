class OtherRoleModel {
  String role;
  bool status;

  OtherRoleModel({required this.role, required this.status});

  // Constructor to create an instance from a map (JSON)
  OtherRoleModel.fromMap(Map<String, dynamic> map)
      : role = map['role'],
        status = map['status'];

  // Method to convert the instance to a map (for JSON encoding)
  Map<String, dynamic> toJson() {
    return {
      'role': role,
      'status': status,
    };
  }
}
