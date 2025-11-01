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

class CustomSwitchWidget extends StatefulWidget {
  const CustomSwitchWidget({
    super.key,
    this.width,
    this.height,
    required this.leftLabel,
    required this.rightLabel,
    this.initialSelection = "", // Use actual label text like "Valor total"
    this.backgroundColor,
    this.selectedColor,
    // this.borderColor, // <-- REMOVIDO
    // this.borderWidth = 1.0, // <-- REMOVIDO
    this.borderRadius = 12.0,
    this.paddingHorizontal = 16.0,
    this.paddingVertical = 12.0,
    this.selectedTextColor,
    this.unselectedTextColor,
    this.fontSize = 14.0,
    this.fontWeight = "w500",
    this.animationDuration = 250,
    required this.onChanged,
  });

  final double? width;
  final double? height;
  final String leftLabel;
  final String rightLabel;
  final String initialSelection;
  final Color? backgroundColor;
  final Color? selectedColor;
  // final Color? borderColor; // <-- REMOVIDO
  // final double borderWidth; // <-- REMOVIDO
  final double borderRadius;
  final double paddingHorizontal;
  final double paddingVertical;
  final Color? selectedTextColor;
  final Color? unselectedTextColor;
  final double fontSize;
  final String fontWeight;
  final int animationDuration;
  final Future Function(String selectedLabel) onChanged;

  @override
  State<CustomSwitchWidget> createState() => _CustomSwitchWidgetState();
}

class _CustomSwitchWidgetState extends State<CustomSwitchWidget> {
  late bool _isLeftSelected;

  @override
  void initState() {
    super.initState();
    // Determine initial selection based on label text
    if (widget.initialSelection.isEmpty) {
      _isLeftSelected = true; // Default to left if empty
    } else {
      _isLeftSelected = widget.initialSelection == widget.leftLabel;
    }
  }

  void _handleSelection(bool selectLeft) async {
    if (_isLeftSelected != selectLeft) {
      setState(() {
        _isLeftSelected = selectLeft;
      });

      String selectedLabel = selectLeft ? widget.leftLabel : widget.rightLabel;
      await widget.onChanged(selectedLabel);
    }
  }

  FontWeight _getFontWeight() {
    switch (widget.fontWeight) {
      case "w100":
        return FontWeight.w100;
      case "w200":
        return FontWeight.w200;
      case "w300":
        return FontWeight.w300;
      case "w400":
        return FontWeight.w400;
      case "w500":
        return FontWeight.w500;
      case "w600":
        return FontWeight.w600;
      case "w700":
        return FontWeight.w700;
      case "w800":
        return FontWeight.w800;
      case "w900":
        return FontWeight.w900;
      default:
        return FontWeight.w500;
    }
  }

  @override
  Widget build(BuildContext context) {
    final backgroundColor = widget.backgroundColor ??
        FlutterFlowTheme.of(context).secondaryBackground;
    final selectedColor =
        widget.selectedColor ?? FlutterFlowTheme.of(context).primary;
    // 'borderColor' e 'borderWidth' não são mais lidos ou usados.
    final selectedTextColor = widget.selectedTextColor ??
        FlutterFlowTheme.of(context).primaryBackground;
    final unselectedTextColor =
        widget.unselectedTextColor ?? FlutterFlowTheme.of(context).primaryText;

    // **** CORREÇÃO IMPORTANTE ****
    // Use um estilo base do seu tema para herdar a fonte.
    // Você pode mudar .bodyMedium para .bodySmall, .titleMedium, etc., se preferir.
    final baseStyle = FlutterFlowTheme.of(context).bodyMedium;

    return Container(
      width: widget.width,
      height: widget.height,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(widget.borderRadius),
        // A 'border' foi removida daqui, por isso os parâmetros são inúteis
      ),
      child: Stack(
        children: [
          // Fundo selecionado
          AnimatedAlign(
            duration: Duration(milliseconds: widget.animationDuration),
            curve: Curves.easeInOut,
            alignment:
                _isLeftSelected ? Alignment.centerLeft : Alignment.centerRight,
            child: FractionallySizedBox(
              widthFactor: 0.5,
              child: Container(
                decoration: BoxDecoration(
                  color: selectedColor,
                  borderRadius: BorderRadius.circular(widget.borderRadius),
                ),
              ),
            ),
          ),

          // Áreas de toque e labels
          Row(
            children: [
              // Opção da esquerda
              Expanded(
                child: GestureDetector(
                  onTap: () => _handleSelection(true),
                  behavior: HitTestBehavior.opaque,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: widget.paddingHorizontal,
                      vertical: widget.paddingVertical,
                    ),
                    child: Center(
                      child: Text(
                        widget.leftLabel,
                        style: baseStyle.override(
                          // <-- MUDANÇA AQUI
                          color: _isLeftSelected
                              ? selectedTextColor
                              : unselectedTextColor,
                          fontSize: widget.fontSize,
                          fontWeight: _getFontWeight(),
                          fontFamily: baseStyle.fontFamily, // Garante a herança
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
              ),

              // Opção da direita
              Expanded(
                child: GestureDetector(
                  onTap: () => _handleSelection(false),
                  behavior: HitTestBehavior.opaque,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: widget.paddingHorizontal,
                      vertical: widget.paddingVertical,
                    ),
                    child: Center(
                      child: Text(
                        widget.rightLabel,
                        style: baseStyle.override(
                          // <-- MUDANÇA AQUI
                          color: !_isLeftSelected
                              ? selectedTextColor
                              : unselectedTextColor,
                          fontSize: widget.fontSize,
                          fontWeight: _getFontWeight(),
                          fontFamily: baseStyle.fontFamily, // Garante a herança
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
