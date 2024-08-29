import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/core/routing/routing.dart';
import 'package:spoto/utils/theme.dart';

import 'authentication/bloc/auth_cubit.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(393, 852),
      minTextAdapt: true,
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => AuthCubit()),
            //  BlocProvider(
            //      create: (context) =>
            //          DeveloperBloc(developerRepository: developerRepository)),
            //  BlocProvider(create: (context) => CardsBloc()),
          ],
           child: MaterialApp.router(
             debugShowCheckedModeBanner: false,
             routeInformationParser: AppRouter.router.routeInformationParser,
             routerDelegate: AppRouter.router.routerDelegate,
             routeInformationProvider: AppRouter.router.routeInformationProvider,
             theme: CustomTheme.theme,
           ),
         );
      }
        );
      }    
}
