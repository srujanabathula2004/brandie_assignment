import 'package:flutter/material.dart';
import 'package:brandie_assignment/core/dummy_data.dart';
import 'package:brandie_assignment/screens/edit_caption/edit_caption_screen.dart';
import 'package:brandie_assignment/screens/loading/loading_screen.dart';
import 'package:brandie_assignment/screens/smart_post/smart_post_screen.dart';
import '../../widgets/header_widget.dart';
import '../../widgets/post_card.dart';
import '../../widgets/bottom_navigation_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentNavIndex = 2;

  void _onEditCaption() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const EditCaptionScreen(
          initialCaption:
              'Experience the elegance of Oriflame\'s fragrance collection.\n\nPerfect for every occasion. This summer, shine bright with our new range.\n\n#Oriflame #SummerGlow #Beauty',
        ),
      ),
    ).then((result) {
      if (!mounted) return;
      if (result == 'saved') {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const LoadingScreen()),
        );
      }
    });
  }

  void _onSmartPostTap() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const SmartPostScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          HeaderWidget(onSmartPostTap: _onSmartPostTap),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: DummyData.posts.length,
              itemBuilder: (context, index) {
                return PostCard(
                  post: DummyData.posts[index],
                  onEditCaption: _onEditCaption,
                );
              },
            ),
          ),
          BottomNavigationWidget(
            currentIndex: _currentNavIndex,
            onTap: (index) {
              setState(() {
                _currentNavIndex = index;
              });
            },
          ),
        ],
      ),
    );
  }
}
