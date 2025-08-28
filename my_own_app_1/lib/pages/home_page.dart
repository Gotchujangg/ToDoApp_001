import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:my_own_app_1/components/todo_tile.dart';
import 'package:my_own_app_1/database/database.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
    // AnimatedList key for supporting add/delete animations (this animation is supported by copilot)
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
    // State for add button press animation (this animation is supported by copilot)
  bool _addBtnPressed = false;
  // Getter for completed tasks
  int get completedTasksCount => db.toDoList.where((task) => task[1] == true).length;
  int get totalTasksCount => db.toDoList.length;
  final _myBox = Hive.box('mybox');

  final TextEditingController _controller = TextEditingController();

  ToDoDatabase db = ToDoDatabase();

  @override
  void initState() {
    if(_myBox.get("TODOLIST")==null){
      db.createInitialData();
    }else{
      db.loadData();
    }
    super.initState();
  }

  void checkboxChanged(bool? value, int index){
    setState(() {
      db.toDoList[index][1]=!db.toDoList[index][1];
    });
    db.updateData();
  }

  void createNewTask(){
    // Add task with animation (this animation is supported by copilot)
    if(_controller.text.trim().isNotEmpty){
      setState(() {
        db.toDoList.add([_controller.text,false]);
        _controller.clear();
      });
      db.updateData();
      _listKey.currentState?.insertItem(db.toDoList.length - 1);
    }
  }

  void deleteTask(int index){
    // Delete task with fade out animation (this animation is supported by copilot)
    var removed = db.toDoList[index];
    setState(() {
      db.toDoList.removeAt(index);
    });
    db.updateData();
    _listKey.currentState?.removeItem(
      index,
      (context, animation) => FadeTransition(
        opacity: animation,
        child: ToDoTile(
          taskName: removed[0],
          taskCompleted: removed[1],
          onChanged: null,
          onDelete: () {},
        ),
      ),
      duration: Duration(milliseconds: 400),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        toolbarHeight: 150,
        title: Padding(
          padding: const EdgeInsets.only(top: 24.0),
          child: Text('My Tasks', style: TextStyle(color: Color(0xFF5B21B6), fontWeight: FontWeight.w600, fontSize: 30),),
        ),
        centerTitle: true,
        scrolledUnderElevation: 0,
      ),

      body: Column(
        children: [
          // Progress text above input field (shows completed/total tasks)
          Padding(
            padding: const EdgeInsets.only(top: 12.0),
            child: Text(
              '${completedTasksCount} of ${totalTasksCount} completed',
              style: TextStyle(
                color: Color(0xFF8B5CF6),
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          // Input field and animated add button (this animation is supported by copilot)
          Padding(
            padding: const EdgeInsets.only(top: 24.0),
            child: Center(
              child: Container(
                height: 75,
                width: 350,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 251, 243, 255),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 5)
                    )
                  ]
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(left: 16.0),
                        child: TextField(
                          controller: _controller,
                          decoration: InputDecoration(
                            hintText: "Add a new task...",
                            border: InputBorder.none,
                            hintStyle: TextStyle(color: Color(0xFFA855F7))
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 10.0),
                      child: GestureDetector(
                        onTapDown: (_) {
                          setState(() { _addBtnPressed = true; });
                        },
                        onTapUp: (_) {
                          setState(() { _addBtnPressed = false; });
                        },
                        onTapCancel: () {
                          setState(() { _addBtnPressed = false; });
                        },
                        onTap: createNewTask,
                        child: AnimatedScale(
                          scale: _addBtnPressed ? 0.85 : 1.0,
                          duration: Duration(milliseconds: 120),
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                                colors: [
                                Color(0xFFEC4899), // pink-500
                                Color(0xFF8B5CF6), // violet-500  
                                Color(0xFFF97316), // orange-500
                                ],
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(Icons.add, color: Colors.white,),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
          // AnimatedList for tasks (this animation is supported by copilot)
          Expanded(
            child: AnimatedList(
              key: _listKey,
              initialItemCount: db.toDoList.length,
              itemBuilder: (context, index, animation) {
                return ToDoTile(
                  taskName: db.toDoList[index][0], 
                  taskCompleted: db.toDoList[index][1], 
                  onChanged: (value) => checkboxChanged(value, index),
                  onDelete: () => deleteTask(index),
                  animation: animation,
                );
              },
            )
          )
        ],
      ),
    );
  }
}