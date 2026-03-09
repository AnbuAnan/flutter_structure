import 'package:flutter/material.dart';
import 'package:surgtest/app/common_widgets/button.dart';
import 'package:surgtest/app/common_widgets/network_image_loader.dart';
import 'package:surgtest/app/constants/app_sizes.dart';
import 'package:surgtest/app/constants/images.dart';
import 'package:surgtest/app/styles/text_styles.dart';
import 'package:surgtest/locator.dart';
import 'package:equatable/equatable.dart';

class ErrorResponse {
  String? title;
  String? message;
  String? description;
  Map<String, List<dynamic>>? validationErrors;
  int? statusCode;
  String? type;
  String? image;
  String? pop;
  List<dynamic>? fundResponse;
  String? redirectUrl;

  ErrorResponse();

  ErrorResponse.fromResponse(Map<String, dynamic>? response, int statusCode, [bool identityResponse = false]) {
    if (response != null) {
      if (response.values.first?.isNotEmpty) {
        if (response.values.first is List) {
          validationErrors = response.cast<String, List<dynamic>>();
        } else if (response.containsKey("message")) {
          message = response['message'];
        } else if (response.containsKey("error")) {
          Map error = response["error"];
          title = error["title"] ?? '';
          description = error["description"] ?? '';
          message = error["message"] ?? '';
          type = error["type"] ?? '';
          image = error["image"] ?? '';
          pop = error["pop"] ?? '';
          redirectUrl = error["redirect_url"];
        }
      }
    }

    if (type == "BOTTOM_SHEET") {
      // bottomSheetError();
      return;
    }
    statusCode = statusCode;
  }

  String getSingleMessage() {
    if (validationErrors == null) {
      return message ?? '';
    }
    return validationErrors?.values.first.first ?? '';
  }

  @override
  String toString() {
    return 'ErrorResponse{title: $title,type: $type,image: $image,pop: $pop ,message: ${message.toString()}, validationErrors: $validationErrors, statusCode: $statusCode,redirect_url: $redirectUrl,Fund Response : $fundResponse}';
  }
}



class Error extends Equatable {
    Error({
        required this.error,
    });

    final ErrorClass? error;

    factory Error.fromJson(Map<String, dynamic> json){ 
        return Error(
            error: json["error"] == null ? null : ErrorClass.fromJson(json["error"]),
        );
    }

    Map<String, dynamic> toJson() => {
        "error": error?.toJson(),
    };

    @override
    String toString(){
        return "$error, ";
    }

    @override
    List<Object?> get props => [
    error, ];

}

class ErrorClass extends Equatable {
    ErrorClass({
        required this.title,
        required this.message,
    });

    final String? title;
    final String? message;

    factory ErrorClass.fromJson(Map<String, dynamic> json){ 
        return ErrorClass(
            title: json["title"],
            message: json["message"],
        );
    }

    Map<String, dynamic> toJson() => {
        "title": title,
        "message": message,
    };

    @override
    String toString(){
        return "$title, $message, ";
    }

    @override
    List<Object?> get props => [
    title, message, ];

}

/*
{
	"error": {
		"title": "Error",
		"message": "Unable to log in with provided credentials."
	}
}*/

bottomSheetError(ErrorResponse? exception) {
  return dialogService.showBottomSheet(
      dismissable: false,
      showCloseIcon: false,
      showActionBar: false,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 40),
              child: exception?.image != null ? NetworkImageLoader(fit: BoxFit.cover, image: exception!.image!) : Image.asset(Images.surgtestIcon, height: 50, width: 50),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                exception?.title ?? '',
                textAlign: TextAlign.center,
                style: AppTextStyle.displayMedium,
              ),
            ),
            gapHcustom(6),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                exception?.message ?? '',
                textAlign: TextAlign.center,
                style: AppTextStyle.bodyMedium,
              ),
            ),
            gapW40,
            if (exception?.redirectUrl != null || exception?.redirectUrl != '')
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(left: 24, right: 24, bottom: 24),
                  child: SizedBox(
                    width: double.infinity,
                    child: Button(
                      'Proceed',
                      width: double.infinity,
                      key: const ValueKey('btnaependents'),
                      textStyle: AppTextStyle.bodyMedium.copyWith(color: Colors.white),
                      onPressed: () async {
                        navigationService.pop();
                        exception?.redirectUrl != null ? navigationService.pushNamed(exception?.redirectUrl!) : null;
                      },
                    ),
                  ),
                ),
              )
            else
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(left: 24, right: 24, bottom: 24),
                  child: SizedBox(
                    width: double.infinity,
                    child: Button(
                      exception?.pop == 'True' ? 'Try again later' : 'Try again',
                      width: double.infinity,
                      key: const ValueKey('btnadddependents'),
                      textStyle: AppTextStyle.bodyMedium.copyWith(color: Colors.white),
                      onPressed: () async {
                        dialogService.dialogNavigationKey.currentState?.popUntil((route) => route.isFirst);
                        exception?.pop == "True" ? navigationService.pop() : null;
                      },
                    ),
                  ),
                ),
              )
          ],
        ),
      ));
}
