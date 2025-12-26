import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
   ProfilePage({super.key});

  // 🔹 Customizable Profile Data
  final String username = "fareiha_3";
  final String name = "Fariha Idrees";
  final String bio1 = "digital | growth | mindset";
  final String bio2 = "@girlythings";
  final String bio3 = "dream. do. repeat.";

  final int posts = 20;
  final int followers = 834;
  final int following = 162;

  final String profileImage =
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRdPaGYTG76ULo5J0KjD9Vpl2mOVmGxuyShuA&s";

  final List<Map<String, String>> highlights = const [
    {"title": "New", "image": ""},
    {"title": "Friends", "image": "https://cdn.pixabay.com/photo/2023/08/23/12/57/young-8208513_1280.jpg"},
    {"title": "Art", "image": "https://cdn.pixabay.com/photo/2017/11/11/21/08/paint-2940513_1280.jpg"},
    {"title": "BirthDay", "image": "https://cdn.pixabay.com/photo/2023/12/26/11/46/cake-8470012_1280.jpg"},
  ];

  final List<String> postsGrid = List.generate(
    12,
    (index) => "https://picsum.photos/300?random=$index",
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: _buildDrawer(),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.lock, size: 16, color: Colors.black),
            const SizedBox(width: 6),
            Text(username,
                style: const TextStyle(color: Colors.black)),
            const Icon(Icons.keyboard_arrow_down,
                color: Colors.black),
          ],
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // 🔹 Profile Header
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 45,
                    backgroundImage: NetworkImage(profileImage),
                  ),
                    // Use Expanded to take up the rest of the row's width
    Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          _buildStat(posts, "Posts"),
          const SizedBox(width: 140),
          _buildStat(followers, "Followers"),
          const SizedBox(width: 140),
          _buildStat(following, "Following"),
        ],
      ),
    ),
  ],
)
                
              
            ),

            // 🔹 Bio
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold)),
                  Text(bio1),
                  Text(bio2,
                      style: const TextStyle(color: Colors.blue)),
                  Text(bio3),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // 🔹 Edit Profile Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 40)),
                onPressed: () {},
                child: const Text("Edit Profile",
                    style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold)),
              ),
            ),

            const SizedBox(height: 16),

            // 🔹 Highlights
            SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: highlights.length,
                itemBuilder: (context, index) {
                  final item = highlights[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 32,
                          backgroundColor: Colors.grey.shade300,
                          backgroundImage: item["image"]!.isNotEmpty
                              ? NetworkImage(item["image"]!)
                              : null,
                          child: item["image"]!.isEmpty
                              ? const Icon(Icons.add)
                              : null,
                        ),
                        const SizedBox(height: 6),
                        Text(item["title"]!,
                            style: const TextStyle(fontSize: 12)),
                      ],
                    ),
                  );
                },
              ),
            ),

            const Divider(),

            // 🔹 Grid / Tagged Icons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                Icon(Icons.grid_on),
                Icon(Icons.person_pin_outlined),
              ],
            ),

            const Divider(),

            // 🔹 Posts Grid
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: postsGrid.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 2,
                mainAxisSpacing: 2,
              ),
              itemBuilder: (context, index) {
                return Image.network(
                  postsGrid[index],
                  fit: BoxFit.cover,
                );
              },
            ),
          ],
        ),
      ),

    
    );
  }

  // 🔹 Stats Widget
  Widget _buildStat(int value, String label) {
    return Column(
      children: [
        Text(value.toString(),
            style: const TextStyle(
                fontWeight: FontWeight.bold, fontSize: 16)),
        Text(label),
      ],
    );
  }

  // 🔹 Drawer
  Drawer _buildDrawer() {
    return Drawer(
      child: Column(
        children: [
          const SizedBox(height: 60),

          _drawerItem(Icons.archive, "Archive"),
          _drawerItem(Icons.access_time, "Your Activity"),
          _drawerItem(Icons.qr_code, "Nametag"),
          _drawerItem(Icons.bookmark_border, "Saved"),
          _drawerItem(Icons.list, "Close Friends"),
          _drawerItem(Icons.person_add, "Discover People"),
          _drawerItem(Icons.facebook, "Open Facebook"),

          const Spacer(),

          const Divider(),
          _drawerItem(Icons.settings, "Settings"),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  ListTile _drawerItem(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: () {},
    );
  }
}