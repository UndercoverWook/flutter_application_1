import 'package:flutter/material.dart';

class EqSliders extends StatelessWidget {
  final List<double> values;
  final bool enabled;
  final void Function(int, double) onChange;
  final VoidCallback onResetPressed;

  const EqSliders({
    super.key,
    required this.values,
    required this.enabled,
    required this.onChange,
    required this.onResetPressed,
  });

  static const List<String> labels = [
    "20 Hz",
    "60 Hz",
    "150 Hz",
    "400 Hz",
    "500 Hz",
    "1 kHz",
    "2 kHz",
    "8 kHz",
  ];

  static const List<String> descriptors = [
    "Sub-bass",
    "Rumble",
    "Warmth",
    "Warmth",
    "Low mids",
    "Clarity",
    "Mids",
    "Brilliance",
  ];

  @override
  Widget build(BuildContext context) {
    final count = labels.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          height: 260,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: List.generate(count, (i) {
                return SizedBox(
                  width: 82,
                  child: Column(
                    children: [
                      Text(
                        labels[i],
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        descriptors[i],
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodySmall,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Expanded(
                        child: RotatedBox(
                          quarterTurns: -1,
                          child: Slider(
                            min: -12,
                            max: 12,
                            divisions: 48,
                            value: i < values.length ? values[i] : 0,
                            onChanged: enabled ? (v) => onChange(i, v) : null,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "${(i < values.length ? values[i] : 0).toStringAsFixed(1)} dB",
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                );
              }),
            ),
          ),
        ),
        const SizedBox(height: 12),
        ElevatedButton(
          onPressed: enabled ? onResetPressed : null,
          child: const Text("Reset EQ"),
        ),
      ],
    );
  }
}
