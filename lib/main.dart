import 'package:eldabbos_task/data/datasources/follow_up_fake_service.dart';
import 'package:eldabbos_task/presentation/bloc/follow_up_bloc.dart';
import 'package:eldabbos_task/presentation/bloc/follow_up_event.dart';
import 'package:eldabbos_task/presentation/views/follow_up_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<FollowUpBloc>(
          create: (_) =>
              FollowUpBloc(FollowUpFakeService())..add(LoadFollowUps()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Follow-Up Manager',
        theme: ThemeData(
          useMaterial3: true,
          brightness: Brightness.light,
          colorSchemeSeed: Colors.indigo,
        ),
        darkTheme: ThemeData(
          useMaterial3: true,
          brightness: Brightness.dark,
          colorSchemeSeed: Colors.indigo,
        ),
        themeMode: ThemeMode.system,
        home: const FollowUpView(),
      ),
    );
  }
}
