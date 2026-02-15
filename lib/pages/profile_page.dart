import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Merged Profile Demo',
      // Using the Indigo/Purple theme base from Code A
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        fontFamily: 'Roboto',
        useMaterial3: true,
      ),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeScale;

  @override
  void initState() {
    super.initState();
    // 1. NAVIGATION SYSTEM (From Code A)
    // Initialize the animation controller for the smooth entry
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fadeScale = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2, // Two tabs: Reviews and Saved
      child: Scaffold(
        body: Column(
          children: [
            // ===== HEADER SYSTEM (From Code A) =====
            // Kept the gradient and animation, but inserted Code B's data
            Container(
              padding: const EdgeInsets.only(top: 60, bottom: 30),
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.indigo, Colors.deepPurple],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                children: [
                  ScaleTransition(
                    scale: _fadeScale,
                    child: FadeTransition(
                      opacity: _fadeScale,
                      child: const CircleAvatar(
                        radius: 55,
                        backgroundColor: Colors.white,
                        child: CircleAvatar(
                          radius: 50,
                          backgroundImage: NetworkImage(
                            "https://i.pravatar.cc/300",
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // DATA FROM CODE B (Name & Email)
                  const Text(
                    "Alex Johnson",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "alex.johnson@example.com",
                    style: TextStyle(fontSize: 15, color: Colors.white70),
                  ),
                ],
              ),
            ),

            // ===== TABS SYSTEM (From Code A) =====
            Container(
              color: Colors.white,
              child: const TabBar(
                indicatorWeight: 4,
                indicatorSize: TabBarIndicatorSize.label,
                indicatorColor: Colors.indigo,
                labelColor: Colors.indigo,
                unselectedLabelColor: Colors.grey,
                tabs: [
                  Tab(text: "My Reviews"), // Renamed for Context
                  Tab(text: "Saved Hotels"),
                ],
              ),
            ),

            // ===== TAB VIEWS (Content from Code B injected here) =====
            Expanded(
              child: TabBarView(
                children: [
                  // Tab 1: The Hotel Reviews (Code B UI wrapped in Code A Animation)
                  ReviewsTab(),
                  // Tab 2: Placeholder for Saved Hotels
                  const SavedTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ===== TAB 1: REVIEWS (The UI of Code B) =====
class ReviewsTab extends StatelessWidget {
  ReviewsTab({super.key});

  // Data from Code B
  final List<Map<String, dynamic>> reviews = [
    {
      "hotel": "Grand Plaza Hotel",
      "date": "Oct 12, 2023",
      "rating": 5,
      "comment":
          "Absolutely amazing service! The room was clean and the view was breathtaking.",
    },
    {
      "hotel": "Seaside Resort",
      "date": "Sep 05, 2023",
      "rating": 4,
      "comment": "Great location and nice pool. Breakfast could be better.",
    },
    {
      "hotel": "Mountain View Inn",
      "date": "Aug 20, 2023",
      "rating": 2,
      "comment":
          "Disappointed. The AC wasn't working and the room smelled dusty.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: reviews.length,
      itemBuilder: (context, index) {
        final review = reviews[index];
        // ANIMATION WRAPPER (From Code A)
        return AnimatedContainer(
          duration: const Duration(milliseconds: 400 + 100), // Staggered feel
          curve: Curves.easeInOut,
          margin: const EdgeInsets.only(bottom: 12),
          // CARD UI (From Code B)
          child: _buildReviewCard(
            hotelName: review['hotel'],
            date: review['date'],
            rating: review['rating'],
            comment: review['comment'],
          ),
        );
      },
    );
  }

  // The Helper Method from Code B (The UI Card)
  Widget _buildReviewCard({
    required String hotelName,
    required String date,
    required int rating,
    required String comment,
  }) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  hotelName,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  date,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: List.generate(5, (index) {
                return Icon(
                  index < rating ? Icons.star : Icons.star_border,
                  color: Colors.amber,
                  size: 20,
                );
              }),
            ),
            const SizedBox(height: 10),
            Text(
              comment,
              style: const TextStyle(color: Colors.black87, height: 1.4),
            ),
          ],
        ),
      ),
    );
  }
}

// ===== TAB 2: SAVED (Placeholder) =====
class SavedTab extends StatelessWidget {
  const SavedTab({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 3,
      itemBuilder: (context, index) {
        return Card(
          elevation: 2,
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: const Icon(Icons.favorite, color: Colors.redAccent),
            title: Text("Saved Hotel ${index + 1}"),
            subtitle: const Text("Tap to view details"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          ),
        );
      },
    );
  }
}
