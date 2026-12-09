import 'package:material_ui/material_ui.dart';

class TodoListItem extends StatelessWidget {

  final String title;

  const TodoListItem({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.grey[200],
      ),
      margin: EdgeInsets.symmetric(vertical: 3),
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('08/12/2026', style: TextStyle(
            fontSize: 12
          ),),
          Text(title, style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600
          ),),
        ],
      ),
    );
  }
}