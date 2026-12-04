import 'package:flutter/material.dart';

import 'viewmodels/car_rental_view_model.dart';
import 'views/car_rental_shell.dart';

class CarviaApp extends StatefulWidget {
  const CarviaApp({super.key});

  @override
  State<CarviaApp> createState() => _CarviaAppState();
}

class _CarviaAppState extends State<CarviaApp> {
  late final CarRentalViewModel _viewModel = CarRentalViewModel();

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const ink = Color(0xFF090707);
    return MaterialApp(
      title: 'Carvia',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF1E8E5),
        colorScheme: ColorScheme.fromSeed(
          seedColor: ink,
          primary: ink,
          surface: const Color(0xFFF1E8E5),
        ),
        fontFamily: 'Arial',
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: ink, fontSize: 14),
          bodySmall: TextStyle(color: Color(0xFF777777), fontSize: 12),
          titleLarge: TextStyle(color: ink, fontWeight: FontWeight.w700),
        ),
      ),
      home: CarRentalShell(viewModel: _viewModel),
    );
  }
}
