import 'package:equatable/equatable.dart';

class UserName extends Equatable {
    UserName({
        required this.username,
    });

    final String? username;

    factory UserName.fromJson(Map<String, dynamic> json){ 
        return UserName(
            username: json["username"],
        );
    }

    Map<String, dynamic> toJson() => {
        "username": username,
    };

    @override
    String toString(){
        return "$username, ";
    }

    @override
    List<Object?> get props => [
    username, ];

}

/*
{
	"username": "john.p@vishgyana.com"
}*/