import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/authentication/app_cubit.dart';
import 'package:spoto/authentication/bloc/auth_cubit.dart';
import 'package:spoto/core/routing/routing.dart';
import 'package:spoto/property_owner/cubit/property_owner_cubit.dart';
import 'package:spoto/utils/theme.dart';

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
            BlocProvider(create: (context) => AppCubit()),
            BlocProvider(create: (context) => PropertyOwnerCubit()),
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
