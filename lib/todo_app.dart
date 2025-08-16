import 'package:flutter/material.dart';

class TodoAppshared extends StatefulWidget{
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
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView.separated(
         separatorBuilder:(context,index){
            return SizedBox(height: 5);
         },
         itemCount: todoItemList.length,
         itemBuilder: (context, index) {
            return Container(
            decoration: BoxDecoration(color: todoItemList[index]['color']),
            child: Text(todoItemList[index]['task']),
          );
         },
        ),
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        showModalBottomSheet(context: context, builder: (BuildContext context){
          return Container(
               child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    TextField(controller:taskController,   decoration: InputDecoration(labelText: "Enter Task",   border: OutlineInputBorder(borderRadius: BorderRadius.circular(15))),
                    ),
                    SizedBox(
                      height: 100,
                    ),
                    Text("Pick a task color:"),
                    SizedBox(
                      height: 100,
                      child: ListView.separated(
                         scrollDirection: Axis.horizontal,
                         itemBuilder: (context, index) {
                           return CircleAvatar(
                            radius: 25,
                            backgroundColor: colorList[index],
                           );
                        
                         },
                         separatorBuilder: (context, index) {
                           return SizedBox(width: 5);
                         },
                         itemCount: colorList.length),
                         ),
                    SizedBox(height: 10),
                    ElevatedButton(onPressed: () {
                      addTodoItem();
                      taskController.clear();
                      Navigator.pop(context);
                    }, child: Text("Add"))
                  ],
                ),
              ),
            ),
          );
        });
      },child: Text("+"),),
    );
  }
}