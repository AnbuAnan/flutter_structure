import 'package:equatable/equatable.dart';

class Designation extends Equatable {
  Designation({
    required this.id,
    required this.name,
    this.isSelected = false,
  });

  final int? id;
  final String? name;

  bool? isSelected;

  factory Designation.fromJson(Map<String, dynamic> json) {
    return Designation(
      id: json["id"],
      name: json["name"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
      };

  @override
  String toString() {
    return "$id, $name, ";
  }

  @override
  List<Object?> get props => [
        id,
        name,
      ];
}

/*
[
	{
		"id": 1,
		"name": "Doctor"
	}
]*/