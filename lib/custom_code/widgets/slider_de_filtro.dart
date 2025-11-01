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

import 'dart:async'; // Para a Ação de saída
import 'dart:ui' as ui; // Importa o 'dart:ui' com um prefixo 'ui'

/// O nome da classe deve ser o que definimos por último
class SliderDeFiltro extends StatefulWidget {
  const SliderDeFiltro({
    Key? key,
    this.width,
    this.height,
    required this.min,
    required this.max,
    required this.startValue,
    required this.endValue,

    // --- MUDANÇA (V7) ---
    // Os nomes dos parâmetros da ação foram alterados
    // para evitar o bug do FlutterFlow
    this.onRangeChanged,
    // ---------------------

    // --- PARÂMETROS DE ESTILO (V2) ---
    this.activeTrackColor,
    this.inactiveTrackColor,
    this.thumbColor,
    this.overlayColor,
    this.thumbRadius,
    this.overlayRadius,

    // --- PARÂMETROS DE ESTILO (V3) ---
    this.stepSize,
    this.roundValue,
    this.numDecimalPlaces,
    this.thumbStrokeColor,
    this.thumbStrokeWidth,

    // --- NOVO PARÂMETRO (V5) ---
    this.showValue, // Para mostrar ou esconder os labels
  }) : super(key: key);

  final double? width;
  final double? height;
  final double min;
  final double max;
  final double startValue;
  final double endValue;

  // --- MUDANÇA (V7) ---
  final Future<dynamic> Function(double valorMinimo, double valorMaximo)?
      onRangeChanged;
  // ---------------------

  // --- Definição dos PARÂMETROS V2 ---
  final Color? activeTrackColor;
  final Color? inactiveTrackColor;
  final Color? thumbColor;
  final Color? overlayColor;
  final double? thumbRadius;
  final double? overlayRadius;

  // --- Definição dos NOVOS PARÂMETROS V3 ---
  final double? stepSize;
  final bool? roundValue;
  final int? numDecimalPlaces;
  final Color? thumbStrokeColor;
  final double? thumbStrokeWidth;

  // --- Definição do NOVO PARÂMETRO (V5) ---
  final bool? showValue;

  @override
  _SliderDeFiltroState createState() => _SliderDeFiltroState();
}

class _SliderDeFiltroState extends State<SliderDeFiltro> {
  late RangeValues _currentVisualValues;

  RangeValues _getValidValuesFromWidget() {
    final validMin = widget.min;
    final validMax = (widget.max < validMin) ? validMin : widget.max;
    final validStart = widget.startValue.clamp(validMin, validMax);
    final validEnd = widget.endValue.clamp(validMin, validMax);

    if (validStart > validEnd) {
      return RangeValues(validStart, validStart);
    }
    return RangeValues(validStart, validEnd);
  }

  @override
  void initState() {
    super.initState();
    _currentVisualValues = _getValidValuesFromWidget();
  }

  @override
  void didUpdateWidget(covariant SliderDeFiltro oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.startValue != oldWidget.startValue ||
        widget.endValue != oldWidget.endValue ||
        widget.min != oldWidget.min ||
        widget.max != oldWidget.max) {
      setState(() {
        _currentVisualValues = _getValidValuesFromWidget();
      });
    }
  }

  String _formatLabel(double value) {
    final bool effectiveRoundValue = widget.roundValue ?? true;
    final int effectiveNumDecimalPlaces =
        (widget.numDecimalPlaces ?? 0).clamp(0, 10);

    if (effectiveRoundValue) {
      return value.round().toString();
    }
    return value.toStringAsFixed(effectiveNumDecimalPlaces);
  }

  @override
  Widget build(BuildContext context) {
    final validMin = widget.min;
    final validMax = (widget.max < validMin) ? validMin : widget.max;

    RangeValues validVisualValues = RangeValues(
        _currentVisualValues.start.clamp(validMin, validMax),
        _currentVisualValues.end.clamp(validMin, validMax));
    if (validVisualValues.start > validVisualValues.end) {
      validVisualValues =
          RangeValues(validVisualValues.start, validVisualValues.start);
    }
    if (validVisualValues != _currentVisualValues) {
      Future.microtask(() => setState(() {
            _currentVisualValues = validVisualValues;
          }));
    }

    final theme = FlutterFlowTheme.of(context);
    final Color effectiveActiveColor = widget.activeTrackColor ?? theme.primary;
    final Color effectiveInactiveColor =
        widget.inactiveTrackColor ?? theme.alternate;
    final Color effectiveThumbColor = widget.thumbColor ?? effectiveActiveColor;
    final Color effectiveOverlayColor = widget.overlayColor ??
        effectiveActiveColor.withAlpha(80); // 80 de transparência

    final Color effectiveThumbStrokeColor =
        widget.thumbStrokeColor ?? Colors.transparent;
    final double effectiveThumbStrokeWidth = widget.thumbStrokeWidth ?? 0.0;
    final double effectiveThumbRadius = widget.thumbRadius ?? 10.0;
    final double effectiveOverlayRadius = widget.overlayRadius ?? 20.0;

    // --- LÓGICA 'showValue' (V5) ---
    final bool effectiveShowValue =
        widget.showValue ?? true; // Padrão é mostrar
    RangeLabels? finalLabels;
    if (effectiveShowValue) {
      finalLabels = RangeLabels(
        _formatLabel(validVisualValues.start),
        _formatLabel(validVisualValues.end),
      );
    }
    // --- FIM LÓGICA 'showValue' ---

    final double range = validMax - validMin;
    int? finalDivisions;
    if (widget.stepSize != null &&
        widget.stepSize! > 0 &&
        range > 0 &&
        range.isFinite) {
      finalDivisions = (range / widget.stepSize!).round();
      if (finalDivisions == 0) finalDivisions = 1;
    }

    return Container(
      width: widget.width,
      height: widget.height,
      child: SliderTheme(
        data: SliderTheme.of(context).copyWith(
          activeTrackColor: effectiveActiveColor,
          inactiveTrackColor: effectiveInactiveColor,
          thumbColor:
              effectiveThumbColor, // Passa a cor para o _CustomThumbShape
          overlayColor: effectiveOverlayColor,
          trackHeight: 4.0,
          rangeThumbShape: _CustomThumbShape(
            enabledThumbRadius: effectiveThumbRadius,
            strokeColor: effectiveThumbStrokeColor,
            strokeWidth: effectiveThumbStrokeWidth,
            elevation: 0.0, // Remove sombra
            pressedElevation: 0.0, // Remove sombra ao pressionar
          ),
          overlayShape: RoundSliderOverlayShape(
            overlayRadius: effectiveOverlayRadius,
          ),
        ),
        child: RangeSlider(
          values: validVisualValues,
          min: validMin,
          max: validMax,
          divisions: finalDivisions,

          // --- ATUALIZADO (V5) ---
          labels: finalLabels, // Usa a variável com a lógica do showValue

          onChanged: (RangeValues newValues) {
            setState(() {
              _currentVisualValues = newValues;
            });
          },
          onChangeEnd: (RangeValues finalValues) {
            if (widget.onRangeChanged != null) {
              // A chamada aqui não muda, ela apenas passa os valores
              // na ordem correta (minimo, maximo)
              widget.onRangeChanged!(finalValues.start, finalValues.end);
            }
          },
        ),
      ),
    );
  }
}

// --- CLASSE AUXILIAR (ATUALIZADA V6) ---
// Lógica de 'paint' totalmente reescrita para desenhar
// a borda e o preenchimento corretamente.
class _CustomThumbShape extends RoundRangeSliderThumbShape {
  final Color strokeColor;
  final double strokeWidth;

  const _CustomThumbShape({
    required super.enabledThumbRadius,
    this.strokeColor = Colors.transparent,
    this.strokeWidth = 0.0,
    super.disabledThumbRadius,
    super.elevation,
    super.pressedElevation,
  });

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    bool isDiscrete = false,
    bool isEnabled = false,
    bool? isOnTop,
    bool? isPressed,
    required SliderThemeData sliderTheme,
    ui.TextDirection? textDirection,
    Thumb? thumb,
  }) {
    final Canvas canvas = context.canvas;

    // Define a cor de preenchimento (ex: vermelha)
    final ColorTween colorTween = ColorTween(
      begin: sliderTheme.disabledThumbColor,
      end: sliderTheme.thumbColor,
    );
    final Color effectiveThumbColor = colorTween.evaluate(enableAnimation)!;

    // Define a cor e largura da borda
    final Color effectiveStrokeColor = strokeColor;
    final double effectiveStrokeWidth = strokeWidth;

    // 1. Lógica para quando TEM borda
    if (effectiveStrokeWidth > 0 &&
        effectiveStrokeColor != Colors.transparent) {
      // 1a. Desenha a BORDA (branca) primeiro
      final Paint strokePaint = Paint()
        ..color = effectiveStrokeColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = effectiveStrokeWidth;

      // Desenha a borda centralizada na borda (ex: raio 10, borda 2 -> desenha em 9)
      final double strokeRadius =
          enabledThumbRadius - (effectiveStrokeWidth / 2);
      canvas.drawCircle(center, strokeRadius, strokePaint);

      // 1b. Desenha o PREENCHIMENTO (vermelho) DENTRO da borda
      final Paint fillPaint = Paint()
        ..color = effectiveThumbColor
        ..style = PaintingStyle.fill;

      // O raio do preenchimento é o raio total MENOS a largura da borda
      final double fillRadius = enabledThumbRadius - effectiveStrokeWidth;

      // Só desenha o preenchimento se ele não for totalmente "comido" pela borda
      if (fillRadius > 0) {
        canvas.drawCircle(center, fillRadius, fillPaint);
      }
    }
    // 2. Lógica para quando NÃO TEM borda
    else {
      // Desenha apenas o PREENCHIMENTO (vermelho) no tamanho total
      final Paint fillPaint = Paint()
        ..color = effectiveThumbColor
        ..style = PaintingStyle.fill;
      canvas.drawCircle(center, enabledThumbRadius, fillPaint);
    }
  }
}
