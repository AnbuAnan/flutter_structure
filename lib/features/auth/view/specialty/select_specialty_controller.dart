import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:surgtest/features/auth/data/auth_repository.dart';
import 'package:surgtest/features/auth/models/register.dart';
import 'package:surgtest/features/auth/models/speciality.dart';
import 'package:surgtest/features/auth/models/user.dart';
import 'package:surgtest/features/auth/view/register/register_controller.dart';
import 'package:surgtest/locator.dart';
import 'package:surgtest/router.dart';

part 'select_specialty_controller.g.dart';

@riverpod
class SelectSpecialityController extends _$SelectSpecialityController {
  @override
  AsyncValue<List<Speciality>> build() {
    return AsyncValue.loading();
  }

  List<Speciality> get specialties => state.value ?? [];

  Speciality? selectedSpeciality;



  fetchCategory() async {
    state = const AsyncValue.loading();
    final specialties = await ref.read(authRepositoryProvider).getCategory();
    state = AsyncValue.data(specialties);
  }

    assignSpeciality() async {
    try {
      state = AsyncValue.loading();
      

//User user await await ref.read(authRepositoryProvider);
    } catch (e, s) {
      state = AsyncValue.error(e, s);
    }
  }

  void selectSpeciality(Speciality Speciality) {
    selectedSpeciality = Speciality;
    for (final s in specialties) {
      s.isSelected = s == Speciality;
    }
    state = AsyncValue.data(specialties);
  }
  

  void nextStep() async {
    try {
      state = AsyncValue.loading();
      final controller = await ref.read(registerControllerProvider.notifier);
      Register register = await ref.read(authRepositoryProvider).registerUser(preferenceService.getEmailId(), controller.firstNameFormFieldController.text, controller.lastNameFormFieldController.text, "91",
          controller.phoneNumberController.text, controller.selectedDesignation!.id!, selectedSpeciality!.categoryId!, controller.newPasswordFormFieldController.text);
      state = AsyncValue.data([]);
      await preferenceService.setBearerToken(register.token!);

      if (register.token != null) {
        navigationService.popAllAndPushNamed(Routes.dashboard);
      }
    } catch (e, s) {
      state = AsyncValue.error(e, s);
    }
  }

  updateSpeciality() {
    
  }
}
