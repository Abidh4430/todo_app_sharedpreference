import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TodoAppshared extends StatefulWidget{
  const TodoAppshared({super.key});
  
  @override
  State<TodoAppshared> createState() => _TodoAppsharedState();
}

class _TodoAppsharedState extends State<TodoAppshared> {
TextEditingController taskController=TextEditingController();
List<Map<String,dynamic>>todoItemList=[];
Color selectedColor=Colors.blue;

 List<Color>colorList=[
   Colors.red,
   Colors.blue,
   Colors.deepOrange,
   Colors.brown,
   Colors.orange,
   Colors.pinkAccent,
   Colors.purpleAccent
 ];

void initState(){
  super.initState();
  loadtodoItems();
}

void loadtodoItems()async{
  try{
    SharedPreferences prefs=await SharedPreferences.getInstance();
    List<String>? tasks=prefs.getStringList('todoasks');
    List<String>? Colors=prefs.getStringList('todocolors');
    if(tasks !=null && Colors !=null){
      setState(() {
        todoItemList=List.generate(tasks.length, (index){
          return{
            'task':tasks[index],
            'color':Color(int.parse(Colors[index])),
          };
        });
      });
    }
  } catch (e){
    print("Error loading todo items:$e");
  }
}

void saveTodoItems() async{
  try{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> tasks=
      todoItemList.map((item)=>item['task']as String).toList();
      List<String>Colors=todoItemList.map((item){
        final Color color=item['color']as Color;
        return color.value.toString();
      }).toList();
      await prefs.setStringList('todotasks',tasks);
      await prefs.setStringList('todocolors',Colors);
      }catch (e){
        print("Error saving todi items:$e");
      }
  }
  

void addTodoItem(){
  if(taskController.text.isNotEmpty){
    setState(() {
      todoItemList.add({
        'task':taskController.text,
        'color':selectedColor,
      });
    });
  }
}
 
 @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text("Todo App Shared Preference"),),
      body: ListView.separated(
       separatorBuilder:(context,index){
          return SizedBox(height: 5);
       },
       itemCount: todoItemList.length,
       itemBuilder: (context, index) {
          return Dismissible(
          key: Key(todoItemList[index]['task']),
          direction: DismissDirection.endToStart,
          onDismissed: (direction) {
            setState(() {
              todoItemList.removeAt(index);
              saveTodoItems();
            });
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text("item deleted")));
          },
          background: Container(
            color: Colors.red,
            alignment: Alignment.centerRight,
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Icon(Icons.delete,color: Colors.white),
          ),
          child: Padding(padding: const EdgeInsets.all(15.0),
          child: Container(
            decoration: BoxDecoration(color: todoItemList[index]['color'],borderRadius: BorderRadius.circular(15)),
            child: Padding(padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Text(todoItemList[index]['task']),
              ],
            ),
            ),
          ),
          ),
        );
       },
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        showModalBottomSheet(context: context, builder: (BuildContext context){
          return Container(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  TextField(
                    controller: taskController,
                    decoration: InputDecoration(labelText: "Enter a task",border: OutlineInputBorder()),),
                  Text("Pick a task color"),

                  SizedBox(
                    height: 100,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context,index){
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedColor=colorList[index];
                          });
                        },
                        child: CircleAvatar(
                          radius: 25,
                          backgroundColor: colorList[index],
                        ),
                      );
                    }, separatorBuilder: (context,index){
                      return SizedBox(
                        width: 5,
                      );
                    }, itemCount: colorList.length),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(onPressed: (){
                    addTodoItem();
                    taskController.clear();
                    Navigator.pop(context);
                  }, child: Text("Add")),
                ],
              
              ),
            ),
            
          );
          
        });
      },child: Text("+"),),
    );
  }
}