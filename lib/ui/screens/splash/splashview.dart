import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mvvm_june_26/constants/assets.gen.dart';
import 'package:mvvm_june_26/ui/screens/splash/splashviewmodel.dart';
import 'package:stacked/stacked.dart';

class Splashview extends StatelessWidget {
  const Splashview({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<Splashviewmodel>.nonReactive(
      viewModelBuilder: () {
        return Splashviewmodel();
      },
      builder:
          (BuildContext context, Splashviewmodel viewModel, Widget? child) {
            return Scaffold(
              body: Center(
                child: Assets.images.logo.image(height: 200, width: 200),
              ),
            );
          },
    );
  }
}
