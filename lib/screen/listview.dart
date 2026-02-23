import 'package:flutter/material.dart';

import '../model/chat_model.dart';

class Listview extends StatefulWidget {
  const Listview({super.key});

  @override
  State<Listview> createState() => _ListviewState();
}

class _ListviewState extends State<Listview> {
  int currentIndex = 0;
  List<ChatModel> chats = [
    ChatModel(
      name: "Rahaf",
      lastMassage: "last massage",
      time: "1:00 PM",
      imageURL:
          "https://i.pinimg.com/736x/1c/85/2e/1c852ea928150dfcf54c5457dbca0a35.jpg",
      isRead: true,
    ),
    ChatModel(
      name: "Noor",
      lastMassage: "last massage",
      time: "11:00 AM",
      imageURL:
          "https://i.pinimg.com/736x/6c/5f/6f/6c5f6f7a251479ed480dd0b3074c56c8.jpg",
      isMute: true,
    ),
    ChatModel(
      name: "Lina",
      lastMassage: "last massage",
      time: "5:30 AM",
      imageURL:
          "https://i.pinimg.com/736x/ee/d0/01/eed001bcd35016fa9823c973d29e5c06.jpg",
    ),
    ChatModel(
      name: "Dima",
      lastMassage: "last massage",
      time: "11:00 PM",
      imageURL:
          "https://i.pinimg.com/474x/a1/ce/48/a1ce4846119a533e292b6115f6834a1f.jpg",
    ),
    ChatModel(
      name: "Rahaf",
      lastMassage: "last massage",
      time: "1:00 PM",
      imageURL:
          "https://i.pinimg.com/736x/1c/85/2e/1c852ea928150dfcf54c5457dbca0a35.jpg",
      isRead: true,
    ),
    ChatModel(
      name: "Noor",
      lastMassage: "last massage",
      time: "11:00 AM",
      imageURL:
          "https://i.pinimg.com/736x/6c/5f/6f/6c5f6f7a251479ed480dd0b3074c56c8.jpg",
    ),
    ChatModel(
      name: "Lina",
      lastMassage: "last massage",
      time: "5:30 AM",
      imageURL:
          "https://i.pinimg.com/736x/ee/d0/01/eed001bcd35016fa9823c973d29e5c06.jpg",
    ),
    ChatModel(
      name: "Dima",
      lastMassage: "last massage",
      time: "11:00 PM",
      imageURL:
          "https://i.pinimg.com/474x/a1/ce/48/a1ce4846119a533e292b6115f6834a1f.jpg",
    ),
    ChatModel(
      name: "Rahaf",
      lastMassage: "last massage",
      time: "1:00 PM",
      imageURL:
          "https://i.pinimg.com/736x/1c/85/2e/1c852ea928150dfcf54c5457dbca0a35.jpg",
      isRead: true,
    ),
    ChatModel(
      name: "Noor",
      lastMassage: "last massage",
      time: "11:00 AM",
      imageURL:
          "https://i.pinimg.com/736x/6c/5f/6f/6c5f6f7a251479ed480dd0b3074c56c8.jpg",
    ),
    ChatModel(
      name: "Lina",
      lastMassage: "last massage",
      time: "5:30 AM",
      imageURL:
          "https://i.pinimg.com/736x/ee/d0/01/eed001bcd35016fa9823c973d29e5c06.jpg",
    ),
    ChatModel(
      name: "Dima",
      lastMassage: "last massage",
      time: "11:00 PM",
      imageURL:
          "https://i.pinimg.com/474x/a1/ce/48/a1ce4846119a533e292b6115f6834a1f.jpg",
    ),
  ];
  List<Widget> screen = [
    Text("Update"),
    Text("Calls"),
    Text("Communities"),
    Text("Chats"),
    Text("Settings"),
  ];
  List<String> screen2 = [
    "All",
    "UnRead ",
    "Favoraits",
    "Groups ",
    "+",
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.more_horiz),
        actions: [
          Icon(Icons.camera_alt_rounded),
          Icon(Icons.add_circle_rounded, color: Colors.green),
        ],
      ),
      body: Column(
        children: [
          Row(
            children: [
              SizedBox(width: size.width * 0.016),
              Text(
                "Chats",
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 40),
              ),
            ],
          ),
          SizedBox(
            height: 70,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: screen2.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.only(right: 1),
                  padding: EdgeInsets.symmetric(
                    horizontal: size.width * 0.005,
                    vertical:  size.height * 0.02,
                  ),
                      child: Row(
                        children: [
                          SizedBox(width: size.width * 0.02),
                          ElevatedButton(
                            onPressed: () {},
                            child: Text(
                              screen2[index],
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      )  ,
                );
              },
            ),
          ),
          Expanded(
              child: ListView.separated(
                itemCount: chats.length,
                itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.only(right: 15),
                  padding: EdgeInsetsGeometry.symmetric(
                    horizontal: size.width * 0.02,
                    vertical: size.height * 0.02,
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 25,
                        backgroundImage: NetworkImage(chats[index].imageURL),
                      ),
                      SizedBox(width: size.width * 0.02),
                      Column(
                        children: [
                          Text(
                            chats[index].name,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Row(
                            children: [
                              chats[index].isRead
                                ? Icon(
                                  Icons.done_all_rounded,
                                  color: Colors.lightBlue,
                              )
                                : Icon(Icons.done_all_rounded),
                              SizedBox(width: size.width * 0.02),
                              Text(chats[index].lastMassage),
                            ],
                          ),
                        ],
                      ),
                      Spacer(),
                      Column(
                        children: [
                          Text(chats[index].time),
                          if (chats[index].isMute)
                            Icon(
                            Icons.notifications_off_rounded,
                            color: Colors.grey,
                          ),
                        ],
                      ),
                    ],
                  ),
                );
                },
                separatorBuilder: (context, index) {
                  return Divider();
                },
              ),
              ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.black,
        selectedFontSize: 15,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.donut_small_outlined),
            label: "Update",
            activeIcon: Icon(Icons.donut_small),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.call_outlined),
            label: "Calls",
            activeIcon: Icon(Icons.call),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outlined),
            label: "Communities",
            activeIcon: Icon(Icons.person),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.wechat_outlined),
            label: "Chats",
            activeIcon: Icon(Icons.wechat),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            label: "Settings",
            activeIcon: Icon(Icons.settings),
          ),
        ],
      ),
    );
  }
}
