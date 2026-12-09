import 'package:lista_de_tarefas/widgets/todo_list_item.dart';
import 'package:material_ui/material_ui.dart';

class TodoListPage extends StatefulWidget {
  const TodoListPage({super.key});

  @override
  State<TodoListPage> createState() => _TodoListPageState();
}

class _TodoListPageState extends State<TodoListPage> {
  final TextEditingController toDoController = TextEditingController();

  List<String> toDos = [];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: toDoController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'Adicione uma tarefa...',
                        hintText: 'Ex.: Estudar Flutter'
                      ),
                    ),
                  ),
                  SizedBox(width: 8,),
                  ElevatedButton(
                    onPressed: () {
                      String text = toDoController.text;
                      setState(() {
                        toDos.add(text);
                        toDoController.clear();
                      });
                    },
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
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    for (final toDo in toDos)
                    TodoListItem(title: toDo,)
                  ],
                ),
              ),
              SizedBox(height: 16,),
              Row(
                children: [
                  Expanded(child: Text('Você possui ${toDos.length} tarefas pendentes')),
                  SizedBox(width: 8,),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
      
                      });
                    }, 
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
      ),
    );
  }
}