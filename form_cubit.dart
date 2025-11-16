import 'package:flutter_bloc/flutter_bloc.dart';

class FormCubit extends Cubit<Map<String, String>> {
  FormCubit() : super({});

  void updateField(String key, String value) {
    emit({...state, key: value});
  }

  bool isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  bool isValidPhone(String phone) {
    return RegExp(r'^[0-9]{10}$').hasMatch(phone);
  }

  bool isAllValid() {
    return state["name"]?.isNotEmpty == true &&
        isValidEmail(state["email"] ?? "") &&
        isValidPhone(state["phone"] ?? "");
  }
}
