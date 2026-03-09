import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import '../../../helper/utils.dart';

class CustomWaveIndicator extends StatelessWidget {
  final Color? waveColor;
  final bool showGradient;

  CustomWaveIndicator({
    this.waveColor,
    this.showGradient = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: showGradient ? Utils.linearGradient : null,
      ),
      child: SpinKitWave(
        color: waveColor ?? Colors.white,
        size: 50,
      ),
    );
  }
}
