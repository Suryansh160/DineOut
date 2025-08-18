import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';

class friendsPage extends StatefulWidget {
  const friendsPage({super.key});

  @override
  State<friendsPage> createState() => _friendspageState();
}

class _friendspageState extends State<friendsPage> {
  final CardSwiperController controller = CardSwiperController();

  // Restaurant data
  final List<Map<String, dynamic>> restaurants = [
    {
      'name': 'Spice Garden',
      'cuisine': 'Indian',
      'location': 'Connaught Place, Delhi',
      'distance': '2.3 km',
      'description':
          'Authentic North Indian cuisine with a modern twist. Famous for their butter chicken and tandoori specialties.',
      'specialties': ['Butter Chicken', 'Tandoori', 'Naan'],
      'imageUrl':
          'https://images.unsplash.com/photo-1585937421612-70a008356fbe?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=60',
      'rating': '4.5',
      'isOpen': true,
      'priceRange': '₹₹',
    },
    {
      'name': 'Ocean Breeze',
      'cuisine': 'Seafood',
      'location': 'Marine Drive, Mumbai',
      'distance': '5.7 km',
      'description':
          'Fresh seafood restaurant with stunning ocean views. Specializes in coastal cuisine and grilled fish.',
      'specialties': ['Grilled Fish', 'Prawns', 'Crab Curry'],
      'imageUrl':
          'https://images.unsplash.com/photo-1544148103-0773bf10d330?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=60',
      'rating': '4.2',
      'isOpen': false,
      'priceRange': '₹₹₹',
    },
    {
      'name': 'Green Bowl',
      'cuisine': 'Vegetarian',
      'location': 'Koramangala, Bangalore',
      'distance': '1.2 km',
      'description':
          'Farm-to-table vegetarian restaurant serving organic, healthy meals with innovative plant-based dishes.',
      'specialties': ['Quinoa Bowls', 'Smoothies', 'Vegan Pasta'],
      'imageUrl':
          'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=60',
      'rating': '4.7',
      'isOpen': true,
      'priceRange': '₹₹',
    },
    {
      'name': 'Fusion Kitchen',
      'cuisine': 'Continental',
      'location': 'T. Nagar, Chennai',
      'distance': '3.8 km',
      'description':
          'Contemporary restaurant offering fusion cuisine with Mediterranean and Asian influences. Chef-owned establishment.',
      'specialties': ['Pasta', 'Sushi', 'Steaks'],
      'imageUrl':
          'https://images.unsplash.com/photo-1414235077428-338989a2e8c0?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=60',
      'rating': '4.3',
      'isOpen': true,
      'priceRange': '₹₹₹',
    },
    {
      'name': 'Sweet Dreams Cafe',
      'cuisine': 'Desserts & Coffee',
      'location': 'Banjara Hills, Hyderabad',
      'distance': '7.1 km',
      'description':
          'Cozy cafe specializing in artisanal desserts and specialty coffee. Perfect for sweet cravings and casual meetings.',
      'specialties': ['Tiramisu', 'Cheesecake', 'Cappuccino'],
      'imageUrl':
          'https://images.unsplash.com/photo-1551024506-0bccd828d307?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=60',
      'rating': '4.6',
      'isOpen': false,
      'priceRange': '₹₹',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Restaurants",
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
                'Swipe right to save, left to skip',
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
                cardsCount: restaurants.length,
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
                  // Skip button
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
                  // Save button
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
    final restaurant = restaurants[index];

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
            // Restaurant image section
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
                        image: NetworkImage(restaurant['imageUrl']),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  // Open status indicator
                  if (restaurant['isOpen'])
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
                              'Open',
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
                            restaurant['distance'],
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
                  // Rating indicator
                  Positioned(
                    top: 16,
                    left: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.orange,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.star, color: Colors.white, size: 12),
                          const SizedBox(width: 4),
                          Text(
                            restaurant['rating'],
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
            // Restaurant information section
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Name and cuisine
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            '${restaurant['name']}',
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        // Price range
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
                            restaurant['priceRange'],
                            style: const TextStyle(
                              color: Color.fromARGB(255, 218, 0, 73),
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    // Cuisine type
                    Text(
                      restaurant['cuisine'],
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[700],
                        fontWeight: FontWeight.w500,
                      ),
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
                        Expanded(
                          child: Text(
                            restaurant['location'],
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    // Description
                    Expanded(
                      child: Text(
                        restaurant['description'],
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
                    // Specialties
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children:
                          restaurant['specialties'].take(3).map<Widget>((specialty) {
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
                                specialty,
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
    final restaurant = restaurants[previousIndex];

    if (direction == CardSwiperDirection.right) {
      // Saved restaurant
      print('Saved ${restaurant['name']}');
    } else if (direction == CardSwiperDirection.left) {
      // Skipped restaurant
      print('Skipped ${restaurant['name']}');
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