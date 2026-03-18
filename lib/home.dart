import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: BoxDecoration(
                  color: Theme.of(context).brightness == Brightness.light
                      ? Colors.green[300]
                      : Colors.black,
                ),
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    CircleAvatar(
                      radius: 25,
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.person,
                        color: Colors.greenAccent,
                        size: 30,
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      'Welcome User',
                      style: TextStyle(color: Colors.white, fontSize: 30),
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: Icon(Icons.home),
                title: Text("home"),
                onTap: () {},
              ),
            ],
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
          onTap: (value) {
            setState(() {
              selectedIndex = value;
            });
          },
          currentIndex: selectedIndex,
        ),
        appBar: AppBar(
          backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
          title: Text(
            "Flutter Advanced UI",
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
          centerTitle: true,
          iconTheme: IconThemeData(color: Colors.white),
          bottom: TabBar(
            tabs: [
              Tab(icon: Icon(Icons.touch_app), text: 'pop-ups'),
              Tab(icon: Icon(Icons.info), text: 'info'),
            ],
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white,
            indicatorColor: Colors.white,
          ),
        ),
        body: selectedIndex == 0
            ? TabBarView(
                children: [
                  Center(
                    child: Column(
                      crossAxisAlignment: .center,
                      mainAxisAlignment: .center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 90),
                          child: ElevatedButton(
                            onPressed: () {
                              final snackBar = SnackBar(
                                backgroundColor: Colors.green,
                                content: Text(
                                  'This is A Snack Bar',
                                  style: TextStyle(color: Colors.white),
                                ),
                                action: SnackBarAction(
                                  textColor: Colors.white,
                                  label: 'Undo',
                                  onPressed: () {},
                                ),
                              );
                              ScaffoldMessenger.of(
                                context,
                              ).showSnackBar(snackBar);
                            },
                            child: Row(
                              mainAxisAlignment: .center,
                              spacing: 5,
                              children: [
                                Icon(Icons.chat, color: Colors.green[400]),
                                SizedBox(height: 10),
                                Text(
                                  'Show Snack Bar',
                                  style: TextStyle(color: Colors.green[400]),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 90),
                          child: ElevatedButton(
                            onPressed: () {
                              showDialog(
                                barrierDismissible: false,
                                context: context,
                                builder: (BuildContext context) {
                                  return AlertDialog(
                                    backgroundColor: Theme.of(
                                      context,
                                    ).colorScheme.primary,
                                    title: Text('Alert Dialog'),
                                    content: Text(
                                      "Are You Sure Want To Proceceed?",
                                    ),
                                    actions: [
                                      ElevatedButton(
                                        onPressed: () {
                                          Navigator.pop(context);
                                        },
                                        child: Text(
                                          'Cancel',
                                          style: TextStyle(
                                            color: Colors.green[700],
                                          ),
                                        ),
                                      ),
                                      ElevatedButton(
                                        onPressed: () {},
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.red,
                                        ),
                                        child: Text(
                                          'Yes',
                                          style: TextStyle(color: Colors.white),
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              );
                            },
                            child: Row(
                              mainAxisAlignment: .center,
                              spacing: 5,
                              children: [
                                Icon(Icons.warning, color: Colors.green[400]),
                                SizedBox(height: 10),
                                Text(
                                  'Show AlertDialog',
                                  style: TextStyle(color: Colors.green[400]),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 90),
                          child: ElevatedButton(
                            onPressed: () {
                              showModalBottomSheet(
                                isDismissible: false,
                                context: context,
                                builder: (context) {
                                  return Container(
                                    width: .infinity,
                                    height: 200,
                                    color: Theme.of(
                                      context,
                                    ).scaffoldBackgroundColor,
                                    child: Padding(
                                      padding: const EdgeInsets.all(20),
                                      child: Column(
                                        mainAxisAlignment: .start,
                                        crossAxisAlignment: .start,
                                        children: [
                                          Text(
                                            'Modal BottomSheet',
                                            style: TextStyle(
                                              fontWeight: .bold,
                                              fontSize: 20,
                                            ),
                                          ),
                                          SizedBox(height: 10),
                                          Text(
                                            'This is a bottomsheet that blocks the rest of screen until closed',
                                          ),
                                          Spacer(),
                                          ElevatedButton(
                                            onPressed: () {
                                              Navigator.pop(context);
                                            },
                                            style: ElevatedButton.styleFrom(
                                              minimumSize: Size(.infinity, 40),
                                            ),
                                            child: Center(
                                              child: Text(
                                                'Cancel',
                                                style: TextStyle(
                                                  color: Colors.green,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                            child: Row(
                              mainAxisAlignment: .center,
                              spacing: 5,
                              children: [
                                Icon(
                                  Icons.arrow_upward,
                                  color: Colors.green[400],
                                ),
                                SizedBox(height: 10),
                                Text(
                                  'Show BottomSheet',
                                  style: TextStyle(color: Colors.green[400]),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Center(
                    child: Text(
                      "This is the info tap",
                      style: TextStyle(fontWeight: .bold),
                    ),
                  ),
                ],
              )
            : Center(
                child: Text(
                  'profile screen',
                  style: TextStyle(fontWeight: .bold),
                ),
              ),
      ),
    );
  }
}
