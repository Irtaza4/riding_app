import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'theme/carvia_theme.dart';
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
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
      child: MaterialApp(
        title: 'Carvia',
        debugShowCheckedModeBanner: false,
        theme: CarviaTheme.light,
        home: CarRentalShell(viewModel: _viewModel),
      ),
    );
  }
}
