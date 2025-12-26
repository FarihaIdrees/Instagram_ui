import 'package:flutter/material.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  //  Customizable Data
  final List<Map<String, dynamic>> notifications = const [
    {
      "section": "New",
      "items": [
        {
          "name": "fatima_shah",
          "action": "liked your photo.",
          "time": "1h",
          "profile": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR-dY2lbLCTjiLUCsxZLADVKMCa5thHuEGQNw&s",
          "trail": "https://cdn.pixabay.com/photo/2014/05/31/08/47/girl-358771_1280.jpg"
        },{
          "name": "husna_yt",
          "action": "liked your photo.",
          "time": "1h",
          "profile": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTFOCgMY3ewc10ozPGhjkBOY4jmQ5l9YIyCMQ&s",
          "trail": "https://cdn.pixabay.com/photo/2022/04/14/20/59/strawberries-7133242_1280.jpg"
        },
        {
          "name": "sara",
          "action": "liked your photo.",
          "time": "2h",
          "profile": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRgB2_Ksu87h_qt5N_Cr5w4Oq5LksihVLghSQ&s",
          "trail": "https://cdn.pixabay.com/photo/2025/05/21/15/34/snow-mountain-9614087_1280.jpg"
        },

         {
          "name": "mariyum",
          "action": "liked your photo.",
          "time": "2h",
          "profile": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTKCQHkZ2lPJPwcDS6tFNG1qn32LhNUBrn4PA&s",
          "trail": "https://cdn.pixabay.com/photo/2022/08/08/19/36/landscape-7373484_1280.jpg"
        }
      
      ]
      
    },
    {
      "section": "Today",
      "items": [
        {
          "name": "azra,ahmed_ak and 26 others",
          "action": "liked your photo.",
          "time": "3h",
          "profile": "https://cdn.pixabay.com/photo/2023/11/08/04/30/girl-8373900_1280.jpg",
          "trail": "https://cdn.pixabay.com/photo/2024/11/25/10/40/margaritas-9223058_1280.jpg"
        },
        
      ]
    },
    {
      "section": "This Week",
      "items": [
        {
          "name": "namal_haider",
          "action": "mentioned you in a comment.",
          "time": "2d",
          "profile": "https://cdn.pixabay.com/photo/2017/09/30/22/16/rail-2803725_1280.jpg",
          "trail": "https://cdn.pixabay.com/photo/2016/07/11/01/44/apple-keyboard-1508929_1280.jpg"
        },
        {
          "name": "zara_shahid",
          "action": "started following you.",
          "time": "3d",
          "profile": "https://cdn.pixabay.com/photo/2021/10/23/17/19/horse-6735455_1280.jpg",
          "button": "Message"
        },
        {
          "name": "faryal_il",
          "action": "started following you.",
          "time": "3d",
          "profile": "https://cdn.pixabay.com/photo/2019/09/02/13/29/girl-4447229_1280.jpg",
          "button": "Follow"
        }
      ]
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Notifications"),
        
      ),

      body: ListView.builder(
        itemCount: notifications.length,
        itemBuilder: (context, sectionIndex) {
          final section = notifications[sectionIndex];

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  section["section"],
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),

              ...section["items"].map<Widget>((item) {
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(item["profile"]),
                  ),

                  title: RichText(
                    text: TextSpan(
                      style: const TextStyle(color: Colors.black),
                      children: [
                        TextSpan(
                          text: item["name"],
                          style: const TextStyle(
                              fontWeight: FontWeight.bold),
                        ),
                        TextSpan(
                          text: " ${item["action"]} ",
                        ),
                        TextSpan(
                          text: item["time"],
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),

                  trailing: item["trail"] != null
                      ? Image.network(item["trail"], width: 40)
                      : item["button"] != null
                          ? ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor:
                                    item["button"] == "Follow"
                                        ? Colors.blue
                                        : Colors.grey.shade300,
                              ),
                              child: Text(
                                item["button"],
                                style: TextStyle(
                                  color: item["button"] == "Follow"
                                      ? Colors.white
                                      : Colors.black,
                                ),
                              ),
                            )
                          : null,
                );
              }).toList(),
            ],
          );
        },
      ),

      // 🔽 Bottom Navigation (same as screenshot)
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 3,
        onTap: (index) {
          if (index == 4) {
            Navigator.pushNamed(context, '/page4');
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.add_box), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: ""),
          BottomNavigationBarItem(icon: CircleAvatar(radius: 12), label: ""),
        ],
      ),
    );
  }
}