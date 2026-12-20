import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'myState.dart';

void
main() {
  MyState myState = MyState();
  Get.put(myState);
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/first',
      routes: {
        '/first':
            (
              context,
            ) => First(),
        '/second':
            (
              context,
            ) => second(),
      },
    ),
  );
}

class First
    extends
        StatefulWidget {
  @override
  State<First> createState() => _FirstState();
}
class Todo {
  String title;
  String date;
  String priority;
  bool isdone;

  Todo({
    required this.title,
    required this.date,
    required this.priority,
    this.isdone = false,
  });
}

class _FirstState extends State<First> {
  List<Todo> get todoList => [];

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          child: Icon(
            Icons.menu,
          ),
          onTap: () {
            Navigator.pop(
              context,
            );
          },
        ),
        title: Text(
          'Todo list',
        ),
        actions: [
          Icon(
            Icons.search,
          ),
          SizedBox(
            width: 10,
          ),
          Icon(
            Icons.more_vert,
          ),
          SizedBox(
            width: 10,
          ),
        ],
      ),
      body: Column(
        children: [
          ElevatedButton(
            onPressed: () async {
              final result = await Navigator.pushNamed(
                context,
                '/second',
              );
              if (result != null && result is Todo) {
  setState(() {
    todoList.add(result);
  });
}
            },
            child: Text(
              'Add Todo',
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: todoList.length,
              itemBuilder:
               (context, index) {
                return ListTile(
                    title: Text(todoList[index].title),
subtitle: Text(
  '${todoList[index].date}, Priority: ${todoList[index].priority}',
),


                );

              },

            ),

          ),
        ],
      ),
    );
  }
}

class second
    extends

        StatefulWidget {

  @override
  State<second> createState() => _secondState();

}

class _secondState extends State<second> {
  TextEditingController _controller = TextEditingController();
   TextEditingController _controllerDate = TextEditingController();
    TextEditingController _controllerPrority = TextEditingController();

  @override

  @override

  @override
  void dispose() {
    _controller.dispose();
     _controllerDate.dispose();
      _controllerPrority.dispose();
    super.dispose();
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          child: Icon(
            Icons.arrow_back,
          ),
          onTap: () {
            Navigator.pop(
              context,
            );
          },
        ),
        title: Text(
          'Add Todo',
        ),
      ),
      body: Column(
        children: [

            TextField(
              controller: _controllerDate,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Date',
              ),
            ),
            TextField(
              controller: _controllerPrority,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Priority',
              ),
            ),
          Padding(
            padding: EdgeInsets.all(16.0),
            child: TextField(
              controller: _controller,

              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Enter todo',
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context,_controller.text, );
            },
            child: Text(
              'Add',
            ),
          ),
        ],
      ),
    );
  }
}
