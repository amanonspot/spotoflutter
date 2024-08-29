import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/auth_cubit.dart';

enum AppMode { user, organizer }

class AppCubit extends Cubit<AppMode> {
  AppCubit() : super(AppMode.user);

  void toggleMode() {
    if (state == AppMode.user) {
      emit(AppMode.organizer);
    } else {
      emit(AppMode.user);
    }
  }
}
