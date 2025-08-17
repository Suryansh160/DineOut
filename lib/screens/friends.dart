import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';

class friendsPage extends StatefulWidget {
  const friendsPage({super.key});

  @override
  State<friendsPage> createState() => _friendsPageState();
}

class _friendsPageState extends State<friendsPage> {
  final CardSwiperController controller = CardSwiperController();

  // Friend data
  final List<Map<String, dynamic>> friends = [
    {
      'name': 'Sarah Johnson',
      'age': '25',
      'location': 'Mumbai, India',
      'distance': '2.3 km',
      'bio':
          'Food lover, adventure seeker, and coffee enthusiast. Always looking for new restaurants to try!',
      'interests': ['Italian Food', 'Photography', 'Travel'],
      'imageUrl':
          'https://images.unsplash.com/photo-1494790108755-2616b612b786?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=60',
      'mutualFriends': '12',
      'isOnline': true,
    },
    {
      'name': 'Alex Chen',
      'age': '28',
      'location': 'Delhi, India',
      'distance': '5.7 km',
      'bio':
          'Tech enthusiast and foodie. Love exploring street food and fine dining equally.',
      'interests': ['Street Food', 'Gaming', 'Movies'],
      'imageUrl':
          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=60',
      'mutualFriends': '8',
      'isOnline': false,
    },
    {
      'name': 'Priya Sharma',
      'age': '23',
      'location': 'Bangalore, India',
      'distance': '1.2 km',
      'bio':
          'Vegetarian food blogger who loves discovering hidden gems and authentic cuisines.',
      'interests': ['Vegetarian Food', 'Blogging', 'Yoga'],
      'imageUrl':
          'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=60',
      'mutualFriends': '15',
      'isOnline': true,
    },
    {
      'name': 'Mike Rodriguez',
      'age': '30',
      'location': 'Chennai, India',
      'distance': '3.8 km',
      'bio':
          'Chef and restaurant owner. Passionate about fusion cuisine and creating unique dining experiences.',
      'interests': ['Cooking', 'Wine', 'Music'],
      'imageUrl':
          'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=60',
      'mutualFriends': '6',
      'isOnline': true,
    },
    {
      'name': 'Emily Davis',
      'age': '26',
      'location': 'Hyderabad, India',
      'distance': '7.1 km',
      'bio':
          'Dessert specialist and baking enthusiast. Always up for trying new cafes and sweet treats!',
      'interests': ['Baking', 'Desserts', 'Art'],
      'imageUrl':
          'https://images.unsplash.com/photo-1544005313-94ddf0286df2?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=60',
      'mutualFriends': '10',
      'isOnline': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Friends",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.refresh)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.filter_list)),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Instructions
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                'Swipe right to connect, left to pass',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            // Card Swiper
            Expanded(
              child: CardSwiper(
                controller: controller,
                cardBuilder: cardBuilder,
                cardsCount: friends.length,
                onSwipe: _onSwipe,
                onUndo: _onUndo,
                numberOfCardsDisplayed: 3,
                backCardOffset: const Offset(40, 40),
                padding: const EdgeInsets.all(24.0),
                allowedSwipeDirection: const AllowedSwipeDirection.symmetric(
                  horizontal: true,
                ),
              ),
            ),
            // Action buttons
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Pass button
                  FloatingActionButton(
                    onPressed: () {
                      controller.swipe(CardSwiperDirection.left);
                    },
                    backgroundColor: Colors.red[100],
                    child: Icon(Icons.close, color: Colors.red[700], size: 28),
                  ),
                  // Undo button
                  FloatingActionButton(
                    onPressed: () {
                      controller.undo();
                    },
                    backgroundColor: Colors.yellow[100],
                    child: Icon(
                      Icons.undo,
                      color: Colors.orange[700],
                      size: 28,
                    ),
                  ),
                  // Connect button
                  FloatingActionButton(
                    onPressed: () {
                      controller.swipe(CardSwiperDirection.right);
                    },
                    backgroundColor: Colors.green[100],
                    child: Icon(
                      Icons.favorite,
                      color: Colors.green[700],
                      size: 28,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget cardBuilder(
    BuildContext context,
    int index,
    int horizontalThresholdPercentage,
    int verticalThresholdPercentage,
  ) {
    final friend = friends[index];

    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.white, Colors.grey[50]!],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile image section
            Expanded(
              flex: 3,
              child: Stack(
                children: [
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20),
                      ),
                      image: DecorationImage(
                        image: NetworkImage(friend['imageUrl']),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  // Online status indicator
                  if (friend['isOnline'])
                    Positioned(
                      top: 16,
                      right: 16,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.circle, color: Colors.white, size: 8),
                            SizedBox(width: 4),
                            Text(
                              'Online',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  // Distance indicator
                  Positioned(
                    bottom: 16,
                    left: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.location_on,
                            color: Colors.white,
                            size: 14,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            friend['distance'],
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Profile information section
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Name and age
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            '${friend['name']}, ${friend['age']}',
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        // Mutual friends
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(
                              255,
                              218,
                              0,
                              73,
                            ).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '${friend['mutualFriends']} mutual',
                            style: TextStyle(
                              color: const Color.fromARGB(255, 218, 0, 73),
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    // Location
                    Row(
                      children: [
                        Icon(
                          Icons.location_city,
                          color: Colors.grey[600],
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          friend['location'],
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    // Bio
                    Expanded(
                      child: Text(
                        friend['bio'],
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.4,
                          color: Colors.black87,
                        ),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Interests
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children:
                          friend['interests'].take(3).map<Widget>((interest) {
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.blue[50],
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(color: Colors.blue[200]!),
                              ),
                              child: Text(
                                interest,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.blue[700],
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            );
                          }).toList(),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  bool _onSwipe(
    int previousIndex,
    int? currentIndex,
    CardSwiperDirection direction,
  ) {
    final friend = friends[previousIndex];

    if (direction == CardSwiperDirection.right) {
      // Connected
      print('Connected with ${friend['name']}');
    } else if (direction == CardSwiperDirection.left) {
      // Passed
      print('Passed ${friend['name']}');
    }

    return true;
  }

  bool _onUndo(
    int? previousIndex,
    int currentIndex,
    CardSwiperDirection direction,
  ) {
    print('Undo from index $currentIndex to $previousIndex');
    return true;
  }
}
