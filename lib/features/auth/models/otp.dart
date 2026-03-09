import 'package:equatable/equatable.dart';

class OtpVerified extends Equatable {
    OtpVerified({
        required this.otpVerified,
    });

    final bool? otpVerified;

    factory OtpVerified.fromJson(Map<String, dynamic> json){ 
        return OtpVerified(
            otpVerified: json["otp_verified"],
        );
    }

    Map<String, dynamic> toJson() => {
        "otp_verified": otpVerified,
    };

    @override
    String toString(){
        return "$otpVerified, ";
    }

    @override
    List<Object?> get props => [
    otpVerified, ];

}

/*
{
	"otp_verified": true
}*/