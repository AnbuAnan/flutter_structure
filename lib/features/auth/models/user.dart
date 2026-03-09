import 'package:equatable/equatable.dart';

class User extends Equatable {
    User({
        required this.id,
        required this.username,
        required this.personName,
        required this.phone,
        required this.countryCode,
        required this.category,
        required this.designation,
    });

    final int? id;
    final String? username;
    final String? personName;
    final String? phone;
    final String? countryCode;
    final Category? category;
    final Category? designation;

    factory User.fromJson(Map<String, dynamic> json){ 
        return User(
            id: json["id"],
            username: json["username"],
            personName: json["person_name"],
            phone: json["phone"],
            countryCode: json["country_code"],
            category: json["category"] == null ? null : Category.fromJson(json["category"]),
            designation: json["designation"] == null ? null : Category.fromJson(json["designation"]),
        );
    }

    Map<String, dynamic> toJson() => {
        "id": id,
        "username": username,
        "person_name": personName,
        "phone": phone,
        "country_code": countryCode,
        "category": category?.toJson(),
        "designation": designation?.toJson(),
    };

    @override
    String toString(){
        return "$id, $username, $personName, $phone, $countryCode, $category, $designation, ";
    }

    @override
    List<Object?> get props => [
    id, username, personName, phone, countryCode, category, designation, ];

}

class Category extends Equatable {
    Category({
        required this.id,
        required this.name,
    });

    final int? id;
    final String? name;

    factory Category.fromJson(Map<String, dynamic> json){ 
        return Category(
            id: json["id"],
            name: json["name"],
        );
    }

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
    };

    @override
    String toString(){
        return "$id, $name, ";
    }

    @override
    List<Object?> get props => [
    id, name, ];

}

/*
{
	"id": 11780,
	"username": "gopi@vishgyana.com",
	"person_name": "Gopi",
	"phone": "6385131421",
	"country_code": "91",
	"category": {
		"id": 143,
		"name": "Pathology"
	},
	"designation": {
		"id": 171,
		"name": "Doctor"
	}
}*/