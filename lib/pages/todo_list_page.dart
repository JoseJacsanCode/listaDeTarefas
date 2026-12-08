import 'package:material_ui/material_ui.dart';

class TodoListPage extends StatelessWidget {
 const TodoListPage({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Adicione uma tarefa...',
                      hintText: 'Ex.: Estudar Flutter'
                    ),
                  ),
                ),
                SizedBox(width: 8,),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF00EEFF),
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    padding: EdgeInsets.all(15.5),
                  ),
                  child: Icon(Icons.add, color: Colors.white, size: 30,)
                )
              ],
            ),
            SizedBox(height: 16,),
            ListView(
              shrinkWrap: true,
              children: [
                Container(
                  height: 50,
                  color: Colors.red,
                ),
              ],
            ),
            SizedBox(height: 16,),
            Row(
              children: [
                Expanded(child: Text('Você possui 0 tarefas pendentes')),
                SizedBox(width: 8,),
                ElevatedButton(
                  onPressed: () {}, 
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF00EEFF),
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    padding: EdgeInsets.all(14),
                  ),
                  child: Text('Limpar tudo', style: TextStyle(
                    color: Colors.white
                  ),)
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}