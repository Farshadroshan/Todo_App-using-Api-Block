import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app_api_bloc/cubit/search_ui_cubit.dart';
import 'package:todo_app_api_bloc/screens/splash_screen.dart';
import 'package:todo_app_api_bloc/search_bloc/search_bloc.dart';
import 'package:todo_app_api_bloc/services/api_service.dart';
import 'package:todo_app_api_bloc/todo_bloc/todo_bloc.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<TodoBloc>(
          create: (BuildContext context) =>
              TodoBloc(ApiService())..add(LoadTodos()),
        ),

        BlocProvider(
          create: (context) => SearchBloc(),
          child: Container(),
        ),

        BlocProvider(create: (context) => SearchUiCubit(),)
      ],
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: SplashScreen(),
      ),
    );
  }
}
