import 'package:flutter/material.dart';

class ToDoTile extends StatelessWidget {
  // Task name and completion status
  final String taskName;
  final bool taskCompleted;
  // Callback for delete button
  final VoidCallback? onDelete;
  // Callback for checkbox change
  final Function(bool?)? onChanged;
  // Animation for add/delete/completion (this animation is supported by copilot)
  final Animation<double>? animation;

  // Constructor with animation support
  ToDoTile({super.key, required this.taskName, required this.taskCompleted, required this.onChanged, required this.onDelete, this.animation});

  @override
  Widget build(BuildContext context) {
    // Animated add/delete/completion for task tile (this animation is supported by copilot)
    Widget tile = Padding(
      padding: const EdgeInsets.only(top: 24.0),
      child: AnimatedOpacity(
        opacity: taskCompleted ? 0.7 : 1.0,
        duration: Duration(milliseconds: 300),
        child: AnimatedScale(
          scale: taskCompleted ? 0.97 : 1.0,
          duration: Duration(milliseconds: 200),
          child: Container(
            height: 60,
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 22),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 251, 243, 255),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 10,
                  offset: Offset(0, 2)
                )
              ]
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Transform.scale(
                      scale: 1.2,
                      child: Checkbox(
                        value: taskCompleted, 
                        onChanged: onChanged,
                        shape: CircleBorder(),
                        activeColor: Colors.green,
                        side: BorderSide(
                          color: Color(0xFFC4B5FD),
                          width: 1.5
                        ),
                      ),
                    ),
                    Text(taskName, style: TextStyle(color: Color(0xFF6D28D9), decoration: taskCompleted ? TextDecoration.lineThrough : TextDecoration.none, decorationColor: Color(0xFFC4B5FD), decorationThickness: 2.0),),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: GestureDetector(onTap: onDelete,child: Icon(Icons.delete_outline_outlined, color: Color(0xFFC4B5FD),)),
                )
              ],
            ),
          ),
        ),
      ),
    );

    if (animation != null) {
      // Use FadeTransition for delete animation (this animation is supported by copilot)
      return FadeTransition(
        opacity: animation!,
        child: tile,
      );
    } else {
      return tile;
    }
  }
}