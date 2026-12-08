import 'package:material_ui/material_ui.dart';

class ScoreItem extends StatelessWidget {
  final String label;
  final int value;
  final Color color;

  const ScoreItem({
    super.key,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value.toString(),
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(label, style: const TextStyle(color: Colors.blueGrey)),
      ],
    );
  }
}
