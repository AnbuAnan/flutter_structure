// ignore_for_file: must_be_immutable

import 'package:equatable/equatable.dart';

class Speciality extends Equatable {
  Speciality({
    required this.categoryId,
    required this.categoryName,
    this.isSelected = false,
  });

  final int? categoryId;
  final String? categoryName;

  bool isSelected;

  factory Speciality.fromJson(Map<String, dynamic> json) {
    return Speciality(
      categoryId: json["id"],
      categoryName: json["name"],
    );
  }

  Map<String, dynamic> toJson() => {
        "category_id": categoryId,
        "category_name": categoryName,
      };

  @override
  String toString() {
    return "$categoryId, $categoryName, ";
  }

  @override
  List<Object?> get props => [
        categoryId,
        categoryName,
      ];
}

/*
[
	{
		"category_id": 1,
		"category_name": "Surgery"
	}
]*/