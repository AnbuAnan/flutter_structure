import 'package:flutter/material.dart';
import 'package:flutter_styled_toast/flutter_styled_toast.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:surgtest/features/auth/data/auth_repository.dart';
import 'package:surgtest/features/auth/models/designation.dart';
import 'package:surgtest/features/auth/view/specialty/select_specialty_view.dart';
import 'package:surgtest/locator.dart';
import 'package:surgtest/router.dart';
import 'package:vgts_plugin/form/utils/form_field_controller.dart';

part 'register_controller.g.dart';

@riverpod
class RegisterController extends _$RegisterController {
  @override
  AsyncValue<List<Designation>> build() {
    return const AsyncValue.loading();
  }

  bool disableButton = true;
  List<Designation> designations = [];

  List<Designation> get desginations => state.value ?? [];

  Designation? selectedDesignation;

  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  NameFormFieldController firstNameFormFieldController = NameFormFieldController(ValueKey('txtfrstname'), required: true);
  NameFormFieldController lastNameFormFieldController = NameFormFieldController(ValueKey('txtfrstname'), required: false);
  PhoneFormFieldController phoneNumberController = PhoneFormFieldController(ValueKey('txtphone'), required: true);
  PasswordFormFieldController newPasswordFormFieldController = PasswordFormFieldController(ValueKey('txtnewpass'), required: true);
  FormFieldController ConfirmFormFieldController = FormFieldController(ValueKey('txtConfirmPass'), required: true, allowPaste: false);

  fetchDesignation() async {
    state = const AsyncValue.loading();
    designations = await ref.read(authRepositoryProvider).getDesignation();
    state = AsyncValue.data(designations);
  }

  void selectDesgination(Designation designation) {
    selectedDesignation = designation;
    for (final s in desginations) {
      s.isSelected = s == designation;
    }
    state = AsyncValue.data(desginations);
  }

  nextStep() async {
    if (formKey.currentState?.validate() == false ) {
      return null;
    } else if(selectedDesignation == null) {
     return showToast("Please Select Desgination", context: navigationService.navigatorKey.currentContext);
    } else if ( ConfirmFormFieldController.text  != newPasswordFormFieldController.text) {
       return showToast("Passowrd Does Not Match", context: navigationService.navigatorKey.currentContext);
    }

    try {
      navigationService.pushNamed(Routes.select_Speciality, arguments: SelectSpecialityViewNavigation.register);
    } catch (e, s) {
      state = AsyncValue.error(e, s);
    }
  }
}
