import 'package:material_ui/material_ui.dart';

class NumberBox extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;
  final bool selected;

  const NumberBox({
    super.key,
    required this.text,
    this.onTap,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 132,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? Colors.blue.shade50 : Colors.white,
          border: Border.all(
            width: selected ? 3 : 2,
            color: selected ? Colors.blue : Colors.blueGrey.shade200,
          ),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 38,
            fontWeight: FontWeight.bold,
            color: selected ? Colors.blue : const Color(0xFF172554),
          ),
        ),
      ),
    );
  }
}
