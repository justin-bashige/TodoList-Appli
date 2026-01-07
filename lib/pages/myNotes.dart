import 'package:db_exos/database/todo_app_database.dart';
import 'package:flutter/material.dart';

class Rechercher extends StatefulWidget {
  @override
  State<Rechercher> createState() => _RechercherState();
}

class _RechercherState extends State<Rechercher> {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    TextEditingController Tache = TextEditingController();
    TextEditingController Desc = TextEditingController();
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (context) {
              return Container(
                width: 500,
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text('AJOUTER UNE TACHE'),
                    TextField(
                      controller: Tache,
                      decoration: InputDecoration(
                        hintText: 'Tache',
                        suffixIcon: Icon(Icons.task_outlined),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    SizedBox(height: 10),
                    TextField(
                      controller: Desc,
                      decoration: InputDecoration(
                        suffixIcon: Icon(Icons.description),
                        hintText: 'Description',
                        border: OutlineInputBorder(),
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
                          if (Tache.text.isNotEmpty) {
                            await TodoAppDatabase.instance.InsertNotes({
                              'notes': Tache.text,
                              'description': Desc.text,
                              'isDone': 0,
                            });
                          } else {
                            return print('Sisissez sth');
                          }
                          Tache.clear();
                          Desc.clear();
                          setState(() {});
                          Navigator.pop(context);
                        },
                        child: Row(
                          children: [
                            SizedBox(width: 120),
                            Text(
                              'Valider   ',
                              style: TextStyle(color: Colors.white),
                            ),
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
                          Tache.clear();
                          Desc.clear();
                          Navigator.pop(context);
                        },
                        child: Row(
                          children: [
                            SizedBox(width: 120),
                            Text(
                              'Annuler   ',
                              style: TextStyle(color: Colors.white),
                            ),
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
        },
        backgroundColor: Colors.blue,

        child: Icon(Icons.add, color: const Color.fromARGB(255, 208, 214, 253)),
      ),
      backgroundColor: Color.fromARGB(255, 0, 16, 39),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 1, 19, 31),
        iconTheme: IconThemeData(color: Colors.white),
        title: Text(
          'MyTasks',
          style: TextStyle(
            color: Colors.blue,
            fontWeight: FontWeight.bold,
            fontSize: 25,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, '/Search');
            },
            icon: Icon(Icons.search),
          ),
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, '/Notifications');
            },
            icon: Icon(Icons.notifications),
          ),
        ],
      ),
      drawer: Drawer(
        backgroundColor: const Color.fromARGB(255, 1, 19, 31),
        child: Column(
          children: [
            DrawerHeader(
              child: Container(
                height: 150,
                width: 300,

                child: CircleAvatar(
                  backgroundColor: const Color.fromARGB(255, 0, 4, 61),
                  child: Text(
                    'MyTasks',
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                      fontSize: 25,
                    ),
                  ),
                ),
              ),
            ),
            ListTile(
              // leading: Icon(Icons.settings),
              title: InkWell(
                onTap: () {
                  Navigator.pushNamed(context, '/Search');
                },
                child: Row(
                  children: [
                    Icon(Icons.settings, color: Colors.white),
                    Text(
                      ' Paramètres',
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: TodoAppDatabase.instance.LireNotes(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(
                backgroundColor: Colors.red,
                color: Colors.white,
              ),
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Text(
                'Erreur : ${snapshot.error}',
                style: TextStyle(color: Colors.white),
              ),
            );
          } else if (snapshot.hasData) {
            // <Map<String, dynamic>>
            final List TachesAll = snapshot.data!;
            return ListView.builder(
              itemCount: TachesAll.length,
              itemBuilder: (context, index) {
                final OneTache = TachesAll[index];
                return ListTile(
                  leading: Icon(Icons.task_outlined, color: Colors.white),
                  trailing: IconButton(
                    onPressed: () {
                      showMenu(
                        position: RelativeRect.fill,
                        context: context,
                        items: [
                          PopupMenuItem(
                            child: InkWell(
                              onTap: () async {
                                Navigator.pop(context);
                                setState(() {});
                              },
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.edit_outlined,
                                    color: const Color.fromARGB(255, 0, 0, 0),
                                  ),
                                  Text(
                                    'Modifier',
                                    style: TextStyle(color: Colors.black),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          PopupMenuItem(
                            child: InkWell(
                              onTap: () async {
                                await TodoAppDatabase.instance.DeleteNotes(
                                  OneTache,
                                );
                                Navigator.pop(context);
                                setState(() {});
                              },
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.delete,
                                    color: const Color.fromARGB(255, 255, 3, 3),
                                  ),
                                  Text(
                                    'Supprimer',
                                    style: TextStyle(color: Colors.black),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      );
                      // showDialog(
                      //   context: context,
                      //   builder: (context) {
                      //     return AlertDialog(
                      //       content: Column(children: [Icon(Icons.edit)]),
                      //     );
                      //   },
                      // );
                    },
                    icon: Icon(Icons.more_vert, color: Colors.white),
                  ),
                  title: Text(
                    OneTache['notes']?.toString() ?? 'sans tache',
                    style: TextStyle(
                      color: const Color.fromARGB(255, 255, 254, 185),
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                    ),
                  ),
                  subtitle: Text(
                    OneTache['description'] ?? 'sans description',
                    style: TextStyle(color: Colors.white),
                  ),
                );
              },
            );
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
      // SafeArea(
      //   child: ListView(
      //     shrinkWrap: true,
      //     children: [
      //       Padding(
      //         padding: EdgeInsets.all(8),
      //         child: Column(
      //           children: [
      //             // InkWell(
      //             //   onTap: () {
      //             //     Navigator.pushNamed(context, '/Search');
      //             //   },
      //             //   child: Container(
      //             //     width: 300,
      //             //     height: 30,
      //             //     decoration: BoxDecoration(
      //             //       borderRadius: BorderRadius.circular(50),
      //             //       color: Colors.white,
      //             //     ),
      //             //     child: Row(
      //             //       children: [
      //             //         Icon(Icons.search, color: Colors.black),
      //             //         Text(
      //             //           '    Rechercher...',
      //             //           style: TextStyle(fontSize: 15),
      //             //         ),
      //             //       ],
      //             //     ),
      //             //   ),
      //             // ),
      //             FutureBuilder<List<Map<String, dynamic>>>(
      //               future: TodoAppDatabase.instance.LireNotes(),
      //               builder: (context, snapshot) {
      //                 if (snapshot.connectionState == ConnectionState.waiting) {
      //                   return
      //                     CircularProgressIndicator(
      //                       backgroundColor: Colors.red,
      //                       color: Colors.white,

      //                   );
      //                 } else if (snapshot.hasError) {
      //                   return AlertDialog(
      //                     content: Text('Erreur : ${snapshot.error}'),
      //                   );
      //                 } else if (snapshot.hasData) {
      //                   // <Map<String, dynamic>>
      //                   final List TachesAll =
      //                       snapshot.data!;
      //                   return ListView.builder(
      //                     itemCount: TachesAll.length,
      //                     itemBuilder: (context, index) {
      //                       final OneTache = TachesAll[index];
      //                       return ListTile(
      //                         title: Text(
      //                           OneTache['notes']?.toString() ?? 'sans tache',
      //                         ),
      //                       );
      //                     },
      //                   );
      //                 } else {
      //                   return Text('Rien A signaler');
      //                 }
      //               },
      //             ),
      //           ],
      //         ),
      //       ),
      //     ],
      //   ),
      // ),
    );
  }
}
