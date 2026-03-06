import 'package:db_exos/database/todo_app_database.dart';
import 'package:db_exos/models/todo_model.dart';
import 'package:db_exos/pages/herotag.dart';
import 'package:flutter/material.dart';
// import '';

class TodoApp extends StatefulWidget {
  @override
  State<TodoApp> createState() => _TodoApp();
}

final TodoAppDatabase _todoAppDatabase = TodoAppDatabase.instance;

class _TodoApp extends State<TodoApp> {
  final formKey = GlobalKey<FormState>();
  int counter = 0;
  late Future<List<MyTasks>> TaskFuture;
  final result = TodoAppDatabase.instance.LireNotes();
  final searchbarController = TextEditingController();
  @override
  void initState() {
    super.initState();
    TaskFuture = _todoAppDatabase.LireNotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          form(context);
        },

        backgroundColor: const Color.fromARGB(255, 74, 135, 185),

        child: Icon(Icons.add, color: const Color.fromARGB(255, 208, 214, 253)),
      ),
      backgroundColor: Color.fromARGB(255, 0, 16, 39),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 74, 135, 185),
        iconTheme: IconThemeData(color: Colors.white),
        title: Row(
          children: [
            // Text(' '),
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => herotage()),
                );
              },
              // child: Hero(
              //   tag: "tag",
              child: Container(
                height: 40,
                width: 55,
                child: Image.asset('assets/images/logook.png'),
              ),
              // CircleAvatar(
              //   backgroundImage: AssetImage('assets/images/mitasks.png'),
              //   radius: 20,
              // ),
              // ),
            ),

            Text(
              'Task',
              style: TextStyle(
                color: const Color.fromARGB(255, 0, 0, 0),
                fontWeight: FontWeight.bold,
                fontSize: 25,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () async {
              bool? Confirm = await showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  backgroundColor: const Color.fromARGB(255, 74, 135, 185),
                  title: Text('Effacer Tout ?'),
                  actions: [
                    OutlinedButton.icon(
                      onPressed: () {
                        Navigator.pop(context, true);
                      },

                      label: Text(
                        'Oui',
                        style: TextStyle(
                          color: const Color.fromARGB(255, 255, 29, 29),
                          fontSize: 20,
                          // fontWeight: FontWeight.bold,
                        ),
                      ),
                      icon: Icon(
                        Icons.delete_forever,
                        size: 20,
                        color: const Color.fromARGB(255, 255, 29, 29),
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(context, false);
                      },
                      label: Text(
                        'Non',
                        style: TextStyle(
                          color: Colors.blue,
                          fontSize: 17,
                          // fontWeight: FontWeight.bold,
                        ),
                      ),
                      icon: Icon(
                        Icons.undo_outlined,
                        size: 17,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
              );
              if (Confirm == true) {
                await TodoAppDatabase.instance.DeleteAll();
                counter = 0;
                setState(() {
                  TaskFuture = _todoAppDatabase.LireNotes();
                });
              }
            },
            icon: Icon(Icons.refresh_outlined),
          ),
          Badge(
            backgroundColor: counter == 0 ? Colors.transparent : Colors.red,
            offset: Offset(-5, 4),
            label: Text(
              counter > 5 ? '+5' : '$counter',
              style: TextStyle(
                color: counter == 0 ? Colors.transparent : Colors.white,
              ),
            ),
            child: IconButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      actions: [
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text('OK'),
                        ),
                      ],
                      backgroundColor: const Color.fromARGB(255, 74, 135, 185),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.all(Radius.circular(20)),
                            child: Container(
                              height: 100,
                              width: 100,
                              child: Image.asset(
                                'assets/images/notifimage.png',
                              ),
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            counter == 0
                                ? 'Vous n\'avez pas encore de plan pour aujourd\'hui '
                                : 'Vous devez Finir $counter tâches pour Aujourd\'hui',
                            style: TextStyle(
                              color: const Color.fromARGB(255, 0, 0, 0),
                              fontSize: 24,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
              icon: Icon(Icons.notifications_outlined),
            ),
          ),
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => herotage()),
              );
            },
            // child: Hero(
            //   tag: "tag",
            child: Icon(Icons.info_outline),
            // ),
          ),
          Text('    '),
        ],
      ),
      body: FutureBuilder<List<MyTasks>>(
        future: TaskFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.red.shade700),
              ),
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Text(
                'Erreur : ${snapshot.error}',
                style: TextStyle(color: Colors.white),
              ),
            );
          } else if (!snapshot.hasData || snapshot.data!.isNotEmpty) {
            // <Map<String, dynamic>>
            try {
              final List TachesAll = snapshot.data!;
              // setState(() {});
              return ListView.builder(
                itemCount: TachesAll.length,
                itemBuilder: (context, index) {
                  final OneTache = TachesAll[index];
                  // void Barre() {
                  //if (TachesAll.contains(searchbarController.text)){
                  //return sca
                  //}
                  //  }
                  final TextEditingController NewTache = TextEditingController(
                    text: OneTache.Task,
                  );
                  final TextEditingController NewDesc = TextEditingController(
                    text: OneTache.Description,
                  );
                  return InkWell(
                    onLongPress: () {
                      showMenu(
                        color: Colors.transparent.withOpacity(0.7),
                        position: RelativeRect.fill,
                        context: context,
                        items: [
                          PopupMenuItem(
                            child: OutlinedButton.icon(
                              onPressed: () {
                                TodoAppDatabase.instance.DeleteNotes(OneTache);
                                counter = counter - 1;
                                setState(() {
                                  TaskFuture = TodoAppDatabase.instance
                                      .LireNotes();
                                });
                                Navigator.pop(context);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Row(
                                      children: [
                                        Icon(
                                          Icons.done,
                                          color: const Color.fromARGB(
                                            255,
                                            255,
                                            255,
                                            255,
                                          ),
                                        ),
                                        Text(
                                          'Tâche Supprimée',
                                          style: TextStyle(
                                            color: const Color.fromARGB(
                                              255,
                                              255,
                                              255,
                                              255,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    backgroundColor: const Color.fromARGB(
                                      255,
                                      243,
                                      33,
                                      33,
                                    ),
                                    duration: Duration(seconds: 3),
                                  ),
                                );
                              },
                              icon: Icon(
                                Icons.delete,
                                color: const Color.fromARGB(255, 255, 255, 255),
                              ),
                              label: Text(
                                'Supprimer',
                                style: TextStyle(
                                  color: const Color.fromARGB(
                                    255,
                                    255,
                                    255,
                                    255,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          PopupMenuItem(
                            child: OutlinedButton.icon(
                              onPressed: () async {
                                if (OneTache.Done == 1) {
                                  await TodoAppDatabase.instance.UpdateNotes(
                                    OneTache.id!,
                                    NewTache.text,
                                    NewDesc.text,
                                    0,
                                  );
                                } else {
                                  await TodoAppDatabase.instance.UpdateNotes(
                                    OneTache.id!,
                                    NewTache.text,
                                    NewDesc.text,
                                    1,
                                  );
                                }

                                Navigator.pop(context);
                                setState(() {
                                  TaskFuture = TodoAppDatabase.instance
                                      .LireNotes();
                                });
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Row(
                                      children: [
                                        Icon(
                                          Icons.done,
                                          color: const Color.fromARGB(
                                            255,
                                            255,
                                            255,
                                            255,
                                          ),
                                        ),
                                        Text(
                                          OneTache.Done == 1
                                              ? 'Tâche Marquée Inachevée'
                                              : 'Marquée Comme Achevée',
                                          style: TextStyle(
                                            color: const Color.fromARGB(
                                              255,
                                              255,
                                              255,
                                              255,
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 15),

                                        ElevatedButton.icon(
                                          onPressed: () async {
                                            await TodoAppDatabase.instance
                                                .UpdateNotes(
                                                  OneTache.id!,
                                                  NewTache.text,
                                                  NewDesc.text,
                                                  0,
                                                );
                                            setState(() {
                                              TaskFuture = TodoAppDatabase
                                                  .instance
                                                  .LireNotes();
                                            });
                                          },

                                          label: Text(
                                            OneTache.Done == 1 ? 'Undo' : '',
                                            style: TextStyle(
                                              color: OneTache.Done == 1
                                                  ? Colors.transparent
                                                  : const Color.fromARGB(
                                                      255,
                                                      0,
                                                      0,
                                                      0,
                                                    ),
                                            ),
                                          ),
                                          icon: Icon(
                                            Icons.undo_outlined,
                                            color: OneTache.Done == 1
                                                ? Colors.transparent
                                                : const Color.fromARGB(
                                                    255,
                                                    0,
                                                    0,
                                                    0,
                                                  ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    backgroundColor: Colors.blue,
                                    duration: Duration(seconds: 3),
                                  ),
                                );
                              },
                              icon: Icon(
                                OneTache.Done == 1 ? Icons.close : Icons.done,

                                color: const Color.fromARGB(255, 255, 255, 255),
                              ),
                              label: Text(
                                OneTache.Done == 1
                                    ? 'Marquée comme Non achevée'
                                    : 'Marquer comme achevée',

                                style: TextStyle(
                                  color: const Color.fromARGB(
                                    255,
                                    255,
                                    255,
                                    255,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                    child: ListTile(
                      leading: Icon(
                        Icons.task_outlined,
                        color: OneTache.Done == 1 ? Colors.blue : Colors.grey,
                      ),
                      trailing: IconButton(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                content: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    TextField(
                                      controller: NewTache,
                                      decoration: InputDecoration(
                                        border: OutlineInputBorder(),
                                        hintText: 'Nouvelle Tache',
                                        suffixIcon: Icon(Icons.edit),
                                      ),
                                    ),
                                    SizedBox(height: 15),
                                    TextField(
                                      controller: NewDesc,
                                      decoration: InputDecoration(
                                        border: OutlineInputBorder(),
                                        hintText: 'Nouvelle Description',
                                        suffixIcon: Icon(Icons.description),
                                      ),
                                    ),
                                    SizedBox(height: 15),
                                    Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: Colors.blue,
                                      ),
                                      height: 40,
                                      width: 350,
                                      child: TextButton(
                                        onPressed: () async {
                                          if (NewTache.text.isNotEmpty) {
                                            await TodoAppDatabase.instance
                                                .UpdateNotes(
                                                  OneTache.id!,
                                                  NewTache.text,
                                                  NewDesc.text,
                                                  0,
                                                );
                                          } else {
                                            return print('Sisissez sth');
                                          }
                                          NewTache.clear();
                                          NewDesc.clear();
                                          setState(() {
                                            TaskFuture = TodoAppDatabase
                                                .instance
                                                .LireNotes();
                                          });
                                          Navigator.pop(context);
                                        },
                                        child: Row(
                                          children: [
                                            SizedBox(width: 75),
                                            Text(
                                              'Valider   ',
                                              style: TextStyle(
                                                color: Colors.white,
                                              ),
                                            ),
                                            Icon(
                                              Icons.send_outlined,
                                              color: Colors.white,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 10),
                                    Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: const Color.fromARGB(
                                          255,
                                          0,
                                          0,
                                          0,
                                        ),
                                      ),
                                      height: 40,
                                      width: 350,
                                      child: TextButton(
                                        onPressed: () async {
                                          Navigator.pop(context);
                                        },
                                        child: Row(
                                          children: [
                                            SizedBox(width: 75),
                                            Text(
                                              'Annuler   ',
                                              style: TextStyle(
                                                color: Colors.white,
                                              ),
                                            ),
                                            Icon(
                                              Icons.close,
                                              color: const Color.fromARGB(
                                                255,
                                                255,
                                                0,
                                                0,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                        icon: Icon(Icons.edit, color: Colors.white, size: 19),
                      ),
                      title: Text(
                        OneTache.Task?.toString() ?? 'sans tache',
                        style: TextStyle(
                          color: OneTache.Done == 1
                              ? Colors.blue
                              : Colors.white,
                          fontWeight: FontWeight.bold,
                          decoration: OneTache.Done == 1
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                        ),
                      ),
                      subtitle: Text(
                        OneTache.Description ?? 'sans description',
                        style: TextStyle(
                          color: OneTache.Done == 1
                              ? Colors.blue
                              : Colors.white,
                          decoration: OneTache.Done == 1
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                          decorationThickness: 3,
                        ),
                      ),
                    ),
                  );
                },
              );
            } catch (e) {
              // setState(() {});
              return Center(child: Text('Désolé il y a un problème $e'));
            }
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Empty();
          } else {
            return Center(
              child: Text(
                'Rien A signaler',
                style: TextStyle(color: Colors.white),
              ),
            );
          }
        },
      ),
    );
  }

  void form(BuildContext context) {
    TextEditingController Tache = TextEditingController();
    TextEditingController Desc = TextEditingController();
    TimeOfDay? PickedTime;
    void Temps(BuildContext context) async {
      final TimeOfDay? picked = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
      );
      if (picked != null) {
        setState(() {
          PickedTime = picked;
        });
      }
    }

    showModalBottomSheet(
      sheetAnimationStyle: AnimationStyle(
        duration: Duration(seconds: 1),
        curve: Curves.easeIn,
      ),
      context: context,
      builder: (context) {
        return Container(
          width: 500,
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              SizedBox(height: 5),
              Text(
                'AJOUTER UNE TACHE',
                style: TextStyle(
                  color: const Color.fromARGB(255, 0, 0, 0),
                  fontSize: 19,
                ),
              ),
              SizedBox(height: 15),
              Form(
                key: formKey,
                child: Column(
                  children: [
                    TextFormField(
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Vous devez Remplir ce champ';
                        }
                        return null;
                      },
                      controller: Tache,
                      decoration: InputDecoration(
                        hintText: 'Tâche',
                        label: Text('Tâche'),
                        suffixIcon: Icon(Icons.task_outlined),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      controller: Desc,
                      decoration: InputDecoration(
                        suffixIcon: Icon(Icons.description),
                        hintText: 'Description',
                        label: Text('Description'),
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              InkWell(
                onTap: () {
                  Temps(context);
                },
                child: Container(
                  height: 40,
                  width: 350,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.transparent,
                  ),
                  child: Text(
                    PickedTime != null
                        ? PickedTime!.format(context)
                        : 'Choisissez le Temps',
                    style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0)),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.blue,
                ),
                height: 40,
                width: 350,
                child: TextButton(
                  onPressed: () async {
                    if (formKey.currentState!.validate()) {
                      if (Tache.text.isNotEmpty) {
                        try {
                          await TodoAppDatabase.instance.InsertNotes(
                            null,
                            Tache.text,
                            Desc.text,
                            0,
                          );
                          setState(() {
                            TodoAppDatabase;
                            TaskFuture;
                          });
                        } catch (e) {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Erreur $e'),
                              backgroundColor: const Color.fromARGB(
                                255,
                                255,
                                0,
                                0,
                              ),
                              duration: Duration(seconds: 3),
                              // width: 50,
                            ),
                          );
                        }
                      } else {
                        return print('Sisissez sth');
                      }
                      Tache.clear();
                      Desc.clear();
                      setState(() {
                        TaskFuture = TodoAppDatabase.instance.LireNotes();
                      });
                      counter++;
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Tache Ajoutée'),
                          backgroundColor: Colors.blue,
                          duration: Duration(seconds: 3),
                          // width: 50,
                        ),
                      );
                    }
                  },
                  child: Row(
                    children: [
                      SizedBox(width: 120),
                      Text('Valider   ', style: TextStyle(color: Colors.white)),
                      Icon(Icons.send_outlined, color: Colors.white),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 10),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: const Color.fromARGB(255, 0, 0, 0),
                ),
                height: 40,
                width: 350,
                child: TextButton(
                  onPressed: () async {
                    Navigator.pop(context);
                  },
                  child: Row(
                    children: [
                      SizedBox(width: 120),
                      Text('Annuler   ', style: TextStyle(color: Colors.white)),
                      Icon(
                        Icons.close,
                        color: const Color.fromARGB(255, 255, 0, 0),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget Empty() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.playlist_add_check_circle_rounded,
              size: 100,

              color: const Color.fromARGB(255, 197, 197, 197),
            ),
            const SizedBox(height: 10),
            Container(
              margin: EdgeInsets.only(left: 50),
              child: const Text(
                'Vous n\'avez pas encore plannifié votre journée!',
                style: TextStyle(
                  fontSize: 20,
                  color: const Color.fromARGB(255, 197, 197, 197),
                ),
              ),
            ),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: () {
                form(context);
              },
              label: Text(
                'Commencer',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: const Color.fromARGB(255, 74, 135, 185),
                ),
              ),
              icon: Icon(
                Icons.add,
                size: 20,
                color: const Color.fromARGB(255, 74, 135, 185),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
