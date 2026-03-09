import 'package:equatable/equatable.dart';

class Register extends Equatable {
    Register({
        required this.username,
        required this.token,
        required this.designation,
        required this.category,
        required this.personName,
        required this.phone,
    });

    final String? username;
    final String? token;
    final String? designation;
    final String? category;
    final String? personName;
    final String? phone;

    factory Register.fromJson(Map<String, dynamic> json){ 
        return Register(
            username: json["username"],
            token: json["token"],
            designation: json["designation"],
            category: json["category"],
            personName: json["person_name"],
            phone: json["phone"],
        );
    }

    Map<String, dynamic> toJson() => {
        "username": username,
        "token": token,
        "designation": designation,
        "category": category,
        "person_name": personName,
        "phone": phone,
    };

    @override
    String toString(){
        return "$username, $token, $designation, $category, $personName, $phone, ";
    }

    @override
    List<Object?> get props => [
    username, token, designation, category, personName, phone, ];

}

/*
{
	"username": "john.p@vishgyana.com",
	"token": "4054c17404a870893fb2135d18aac24608ce41bf",
	"designation": "Doctor",
	"category": "Surgery",
	"person_name": "John",
	"phone": "7397507655"
}*/