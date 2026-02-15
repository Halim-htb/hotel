import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'pages/profile_page.dart';

// ===== Providers =====
class NavigationProvider extends ChangeNotifier {
  int _selectedIndex = 0;
  int get selectedIndex => _selectedIndex;

  void changeIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }
}

class FavoritesProvider extends ChangeNotifier {
  final List<Map<String, String>> _favorites = [];

  List<Map<String, String>> get favorites => _favorites;

  bool isFavorite(Map<String, String> item) {
    return _favorites.any((e) => e["image"] == item["image"]);
  }

  void toggleFavorite(Map<String, String> item) {
    if (isFavorite(item)) {
      _favorites.removeWhere((e) => e["image"] == item["image"]);
    } else {
      _favorites.add(item);
    }
    notifyListeners();
  }
}

// ===== Main App =====
void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => NavigationProvider()),
        ChangeNotifierProvider(create: (_) => FavoritesProvider()),
      ],
      child: const miniProjectTeam(),
    ),
  );
}

class miniProjectTeam extends StatefulWidget {
  const miniProjectTeam({super.key});

  @override
  State<miniProjectTeam> createState() => _miniProjectTeamState();
}

class _miniProjectTeamState extends State<miniProjectTeam> {
  int _SCIndex = 0;
  List<String> categories = ["Most views", "Latest", "Top Rated"];
  final List<Map<String, String>> myPlaces = [
    {
      "name": "Hollow knight, Team Cherry",
      "image":
          "assets/my_image/MV5BMGIyYmJmZDgtOWQ1Ny00NDFiLTk2OTgtM2Q2ZWQ4OWIxZjg3XkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg",
      "location": "Adelaide, South Australia, Australia",
    },
    {
      "name": "Clock, Europe",
      "image": "assets/my_image/photo_2026-01-28_22-01-55.jpg",
      "location": "Europe",
    },
    {
      "name": "Chess, Europe",
      "image": "assets/my_image/photo_2026-01-28_22-01-58.jpg",
      "location": "Europe",
    },
  ];
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        key: _scaffoldKey,
        backgroundColor: Colors.white,
        body: Consumer<NavigationProvider>(
          builder: (context, nav, child) {
            return IndexedStack(
              index: nav.selectedIndex,
              children: [
                // ===== Home Page =====
                SafeArea(
                  child: Column(
                    children: [
                      // Header
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text(
                                  "Welcome",
                                  style: TextStyle(
                                    fontSize: 30,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  "Explore the World",
                                  style: TextStyle(
                                    color: Color.fromARGB(255, 127, 128, 129),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.all(10),
                            child: const CircleAvatar(
                              radius: 25,
                              backgroundImage: AssetImage(
                                "assets/my_image/What_is_Flutter_f648a606af.png",
                              ),
                            ),
                          ),
                        ],
                      ),

                      // Search Field
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 10,
                        ),
                        child: TextField(
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.white,
                            hintText: "search",
                            suffixIcon: const Icon(
                              Icons.settings,
                              color: Colors.grey,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ),
                      ),

                      // Hotels Title
                      Container(
                        padding: const EdgeInsets.all(10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                            Text(
                              "Hotels",
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "view all",
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                      // Categories
                      SizedBox(
                        height: 35,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            ...List.generate(categories.length, (index) {
                              return GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _SCIndex = index;
                                  });
                                },
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeInOut,
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 0,
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 15,
                                    vertical: 0,
                                  ),
                                  decoration: BoxDecoration(
                                    color: _SCIndex == index
                                        ? Colors.black
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Center(
                                    child: Text(
                                      categories[index],
                                      style: TextStyle(
                                        color: _SCIndex == index
                                            ? Colors.white
                                            : Colors.grey,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ],
                        ),
                      ),
                      // Places List
                      Expanded(
                        child: _SCIndex == 0
                            ? Transform.translate(
                                offset: const Offset(0, 0),
                                child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: myPlaces.length,
                                  itemBuilder: (context, index) {
                                    return Align(
                                      alignment: Alignment.topCenter,
                                      child: InkWell(
                                        onTap: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  InformationOfImage(
                                                    itemData: myPlaces[index],
                                                  ),
                                            ),
                                          );
                                        },
                                        child: Hero(
                                          tag: myPlaces[index]["image"]!,
                                          child: Container(
                                            width: 240,
                                            height: 360,
                                            margin: const EdgeInsets.all(10),
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              boxShadow: const [
                                                BoxShadow(
                                                  color: Colors.black26,
                                                  blurRadius: 10,
                                                  offset: Offset(0, 10),
                                                ),
                                              ],
                                            ),
                                            child: Stack(
                                              alignment: Alignment.bottomLeft,
                                              children: [
                                                Container(
                                                  height: 380,
                                                  width: 280,
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          15,
                                                        ),
                                                    image: DecorationImage(
                                                      image: AssetImage(
                                                        myPlaces[index]["image"]!,
                                                      ),
                                                      fit: BoxFit.cover,
                                                    ),
                                                  ),
                                                ),
                                                Positioned(
                                                  bottom: 5,
                                                  left: 5,
                                                  right: 5,
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          15,
                                                        ),
                                                    child: BackdropFilter(
                                                      filter: ImageFilter.blur(
                                                        sigmaX: 10,
                                                        sigmaY: 10,
                                                      ),
                                                      child: Container(
                                                        height: 80,
                                                        decoration:
                                                            BoxDecoration(
                                                              color: Colors
                                                                  .black
                                                                  .withAlpha(1),
                                                            ),
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets.all(
                                                                15,
                                                              ),
                                                          child: Column(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            children: [
                                                              Text(
                                                                myPlaces[index]["name"]!,
                                                                style: const TextStyle(
                                                                  color: Colors
                                                                      .white,
                                                                  fontSize: 15,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                ),
                                                              ),
                                                              Text(
                                                                myPlaces[index]["location"]!,
                                                                style: const TextStyle(
                                                                  color: Colors
                                                                      .grey,
                                                                  fontSize: 12,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              )
                            : Center(
                                child: Text(
                                  "No items in ${categories[_SCIndex]} yet",
                                  style: const TextStyle(
                                    color: Colors.grey,
                                    fontSize: 18,
                                  ),
                                ),
                              ),
                      ),
                    ],
                  ),
                ),

                // ===== Favorites Page =====
                const FavoritesPage(),

                // ===== Profile Page Placeholder =====
                Center(child: Text("Profile Page")),
              ],
            );
          },
        ),

        // ===== Bottom Navigation =====
        bottomNavigationBar: Consumer<NavigationProvider>(
          builder: (context, nav, child) {
            return BottomNavigationBar(
              currentIndex: nav.selectedIndex,
              onTap: nav.changeIndex,
              type: BottomNavigationBarType.fixed,
              selectedItemColor: Colors.red,
              unselectedItemColor: Colors.grey,
              showUnselectedLabels: false,
              showSelectedLabels: true,
              items: [
                BottomNavigationBarItem(
                  icon: Icon(
                    nav.selectedIndex == 0 ? Icons.home : Icons.home_outlined,
                  ),
                  label: '•',
                ),
                BottomNavigationBarItem(
                  icon: Icon(
                    nav.selectedIndex == 1
                        ? Icons.favorite
                        : Icons.favorite_border,
                  ),
                  label: '•',
                ),
                BottomNavigationBarItem(
                  icon: Icon(
                    nav.selectedIndex == 2
                        ? Icons.person
                        : Icons.person_outline,
                  ),
                  label: '•',
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

// ===== Favorites Page =====
class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final fav = context.watch<FavoritesProvider>();

    if (fav.favorites.isEmpty) {
      return const Center(child: Text("No favorites yet"));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: fav.favorites.length,
      itemBuilder: (context, index) {
        final item = fav.favorites[index];

        return ListTile(
          leading: Image.asset(item["image"]!, width: 50),
          title: Text(item["name"]!),
          subtitle: Text(item["location"]!),
          trailing: IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () {
              fav.toggleFavorite(item);
            },
          ),
        );
      },
    );
  }
}

// ===== InformationOfImage Page =====
class InformationOfImage extends StatelessWidget {
  final Map<String, String> itemData;
  const InformationOfImage({super.key, required this.itemData});

  @override
  Widget build(BuildContext context) {
    final fav = context.watch<FavoritesProvider>();
    final isFav = fav.isFavorite(itemData);
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          SizedBox(
            height: 700,
            child: Stack(
              children: [
                Hero(
                  tag: itemData["image"]!,
                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    height: 700,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      image: DecorationImage(
                        image: AssetImage(itemData["image"]!),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 50,
                  left: 20,
                  right: 20,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(
                          Icons.arrow_back_ios,
                          color: Colors.white,
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          fav.toggleFavorite(itemData);
                        },
                        icon: Icon(
                          fav.isFavorite(itemData)
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: isFav ? Colors.red : Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
