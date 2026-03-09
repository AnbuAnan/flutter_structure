import 'package:equatable/equatable.dart';

class Login extends Equatable {
    Login({
        required this.token,
    });

    final String? token;

    factory Login.fromJson(Map<String, dynamic> json){ 
        return Login(
            token: json["token"],
        );
    }

    Map<String, dynamic> toJson() => {
        "token": token,
    };

    @override
    String toString(){
        return "$token, ";
    }

    @override
    List<Object?> get props => [
    token, ];

}

/*
{
	"token": "16a9f3b931fc51ea50ae6781a5d1a9b18f003ef7"
}*/