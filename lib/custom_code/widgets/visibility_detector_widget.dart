// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:visibility_detector/visibility_detector.dart';

class VisibilityDetectorWidget extends StatefulWidget {
  const VisibilityDetectorWidget({
    Key? key,
    this.width,
    this.height,
    required this.onVisible,
    required this.onNotVisible,
  }) : super(key: key);

  final double? width;
  final double? height;
  final Future<dynamic> Function() onVisible;
  final Future<dynamic> Function() onNotVisible;

  @override
  _VisibilityDetectorWidgetState createState() =>
      _VisibilityDetectorWidgetState();
}

class _VisibilityDetectorWidgetState extends State<VisibilityDetectorWidget> {
  bool isVisible = false;

  @override
  void initState() {
    super.initState();
    VisibilityDetectorController.instance.updateInterval = Duration.zero;
  }

  void _onVisibilityChanged(VisibilityInfo info) {
    if (info.visibleFraction > 0 && !isVisible) {
      widget.onVisible();
      isVisible = true;
    } else if (info.visibleFraction == 0 && isVisible) {
      widget.onNotVisible();
      isVisible = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key('visibility-detector'),
      onVisibilityChanged: _onVisibilityChanged,
      child: Container(
        width: widget.width ?? double.infinity,
        height: widget.height ?? 50.0,
        color: Colors.transparent,
      ),
    );
  }
}
