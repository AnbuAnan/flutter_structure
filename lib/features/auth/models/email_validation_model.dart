import 'package:equatable/equatable.dart';

class EmailValidation extends Equatable {
  EmailValidation({
    required this.newUser,
  });

  final bool? newUser;

  factory EmailValidation.fromJson(Map<String, dynamic> json) {
    return EmailValidation(
      newUser: json["new_user"],
    );
  }

  Map<String, dynamic> toJson() => {
        "new_user": newUser,
      };

  @override
  String toString() {
    return "$newUser ";
  }

  @override
  List<Object?> get props => [newUser];
}

/*
{
	"new_user": false
}*/