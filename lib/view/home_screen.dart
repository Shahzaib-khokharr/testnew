import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("shahzaib"),
        backgroundColor: Colors.indigoAccent,
        leading : IconButton(
          icon :const Icon(Icons.notifications),
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("notification clicked")),
            );
          },
        ),
      ),

      
      body: Column(
        children: [
          // 1️⃣ Search bar
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.black12,
              ),
              onChanged: (value) {
                // search logic yahan likh sakte ho
                // example: filter HomeViewModel.items
              },
            ),
          ),
          // 2️⃣ List of items
          Expanded(
            child: ListView.builder(
              itemCount: 20, // example item count
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text("Item ${index + 1}"),
                  subtitle: const Text("This is a description of the item."),
                  leading: CircleAvatar(
                    backgroundColor: Colors.indigoAccent,
                    child: Text("${index + 1}"),
                  ),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Clicked on Item ${index + 1}")),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget get carditem {
    return Container(
      height: 100,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
    );
  }
}


// git push origin main 

