import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'authentication/bloc/auth_cubit.dart';
import 'authentication/bloc/auth_state.dart';
import 'authentication/screens/landing_screen.dart';
import 'authentication/screens/sign_in_screen.dart';
import 'home.dart';

class Wrapper extends StatefulWidget {
  const Wrapper({super.key, this.appOpen});
  final bool? appOpen;

  @override
  State<Wrapper> createState() => _WrapperState();
}

class _WrapperState extends State<Wrapper> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      buildWhen: (oldState, newState) {
        return oldState is AuthInitialState;
      },
      builder: (context, state) {
        if (state is AuthLoggedInState) {
          return const Home();
        } else if (state is AuthLoggedOutState) {
          return const SignInScreen();
        } else {
          return const Scaffold();
        }
      },
    );
  }
}
