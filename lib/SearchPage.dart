import 'package:flutter/material.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        // FIX: SingleChildScrollView allows the page to scroll if content is too long
        child: SingleChildScrollView( 
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// SEARCH BAR SECTION
              Padding(
                padding: const EdgeInsets.all(10),
                child: TextField(
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search),
                    hintText: 'Search',
                    filled: true,
                    fillColor: Colors.grey.shade200,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),

          
               
              const SizedBox(height: 10),

              
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(), 
                  itemCount: 20, 
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3, 
                    crossAxisSpacing: 2,
                    mainAxisSpacing: 2,
                  ),
                  itemBuilder: (context, index) {
                    return Container(
                      color: Colors.grey.shade300,
                      child: Stack(children: [Positioned.fill(child: Image.network(
                        "https://picsum.photos/200/200?random=$index",
                        fit: BoxFit.cover,),
                        ),
                   
                      


  /// REEL ICON
                        if (index % 4 == 0)
                          const Positioned(
                            top: 5,
                            right: 5,
                            child: Icon(
                              Icons.video_library,
                              color: Colors.white,
                              size: 18,
                            ),
                          ),
                      ],
                      ),



                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );

 
}
}