class Employee {
  final int? id;
  final String name;
  final String role;
  final String joiningDate;
  final bool isActive;

  Employee({
    this.id,
    required this.name,
    required this.role,
    required this.joiningDate,
    required this.isActive,
  });

  factory Employee.fromMap(Map<String, dynamic> json) => Employee(
    id: json['id'],
    name: json['name'],
    role: json['role'],
    joiningDate: json['joiningDate'],
    isActive: json['isActive'],
  );

  Map<String, dynamic> toMap() => {
    "name": name,
    "role": role,
    "joiningDate": joiningDate,
    "isActive": isActive,
  };
}
