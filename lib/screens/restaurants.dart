import 'package:flutter/material.dart';

class RestaurantsPage extends StatefulWidget {
  const RestaurantsPage({super.key});

  @override
  State<RestaurantsPage> createState() => _RestaurantsPageState();
}

class _RestaurantsPageState extends State<RestaurantsPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  // Restaurant data
  final List<Map<String, dynamic>> restaurants = [
    {
      'name': 'Punjab Grill - Tappa',
      'cuisine': 'North Indian Restaurant',
      'city': 'New Delhi',
      'distance': '6.7 km',
      'address':
          'Worldmark 1, Ground Floor, Shop 03 (Aerocity), New Delhi 110037',
      'timing': 'Open Daily 00:00-00:30, 12:00-23:59',
      'isOpen': true,
      'imageUrl':
          'https://www.cubesnjuliennes.com/wp-content/uploads/2022/12/Tandoori-Chicken-1.jpg',
      'about':
          'Experience authentic North Indian cuisine with a modern twist. Famous for tandoori delicacies, rich curries, and traditional flavors. Perfect for business meetings and family gatherings.',
      'rating': '4.5',
      'priceRange': '₹₹₹',
    },
    {
      'name': 'Cafe Mocha',
      'cuisine': 'Italian Restaurant',
      'city': 'Mumbai',
      'distance': '2.3 km',
      'address': 'Shop 15, Phoenix Mall, Lower Parel, Mumbai 400013',
      'timing': 'Open Daily 08:00-23:00',
      'isOpen': true,
      'imageUrl':
          'https://images.unsplash.com/photo-1555396273-367ea4eb4db5?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=60',
      'about':
          'Cozy Italian cafe known for authentic pasta, wood-fired pizzas, and excellent coffee. A perfect spot for casual dining with friends and romantic dates.',
      'rating': '4.2',
      'priceRange': '₹₹',
    },
    {
      'name': 'Sushi Palace',
      'cuisine': 'Japanese Restaurant',
      'city': 'Bangalore',
      'distance': '4.1 km',
      'address':
          '3rd Floor, UB City Mall, Vittal Mallya Road, Bangalore 560001',
      'timing': 'Open Daily 12:00-22:30',
      'isOpen': false,
      'imageUrl':
          'https://plus.unsplash.com/premium_photo-1668146927669-f2edf6e86f6f?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
      'about':
          'Premium Japanese restaurant offering fresh sushi, sashimi, and traditional Japanese dishes. Features live sushi bar and authentic Japanese dining experience.',
      'rating': '4.7',
      'priceRange': '₹₹₹₹',
    },
    {
      'name': 'Spice Route',
      'cuisine': 'Thai Restaurant',
      'city': 'Chennai',
      'distance': '3.8 km',
      'address': '2nd Floor, Express Avenue Mall, Royapettah, Chennai 600014',
      'timing': 'Open Daily 11:00-23:00',
      'isOpen': true,
      'imageUrl':
          'https://www.sodhatravel.com/hs-fs/hubfs/Thali.jpg?width=900&name=Thali.jpg',
      'about':
          'Authentic Thai flavors with traditional recipes. Specializes in spicy curries, pad thai, and fresh seafood. Beautiful Thai-inspired ambiance with friendly service.',
      'rating': '4.3',
      'priceRange': '₹₹₹',
    },
    {
      'name': 'The Burger Joint',
      'cuisine': 'American Restaurant',
      'city': 'Hyderabad',
      'distance': '1.5 km',
      'address':
          'Ground Floor, Forum Sujana Mall, Kukatpally, Hyderabad 500072',
      'timing': 'Open Daily 10:00-23:30',
      'isOpen': true,
      'imageUrl':
          'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=60',
      'about':
          'Casual dining spot famous for gourmet burgers, crispy fries, and milkshakes. Uses fresh ingredients and offers both classic and innovative burger combinations.',
      'rating': '4.1',
      'priceRange': '₹₹',
    },
    {
      'name': 'Maharaja Thali',
      'cuisine': 'Rajasthani Restaurant',
      'city': 'Jaipur',
      'distance': '5.2 km',
      'address': 'C-Scheme, Ashok Nagar, Near MI Road, Jaipur 302001',
      'timing': 'Open Daily 12:00-22:00',
      'isOpen': false,
      'imageUrl':
          'https://media-cdn.tripadvisor.com/media/photo-s/03/04/09/1f/rajdhani-thali.jpg',
      'about':
          'Traditional Rajasthani cuisine served in authentic thali style. Experience royal flavors with dal bati churma, ker sangri, and other regional specialties in regal ambiance.',
      'rating': '4.4',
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
      body: Column(
        children: [
          // Page indicator
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                restaurants.length,
                (index) => Container(
                  width: 8.0,
                  height: 8.0,
                  margin: const EdgeInsets.symmetric(horizontal: 4.0),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color:
                        _currentPage == index
                            ? const Color.fromARGB(255, 218, 0, 73)
                            : Colors.grey[300],
                  ),
                ),
              ),
            ),
          ),
          // Swipeable restaurant cards
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: restaurants.length,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: _buildRestaurantCard(restaurants[index]),
                );
              },
            ),
          ),
          // Navigation buttons
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed:
                      _currentPage > 0
                          ? () {
                            _pageController.previousPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          }
                          : null,
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Previous'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[200],
                    foregroundColor: Colors.black,
                  ),
                ),
                ElevatedButton.icon(
                  onPressed:
                      _currentPage < restaurants.length - 1
                          ? () {
                            _pageController.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          }
                          : null,
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text('Next'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 218, 0, 73),
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRestaurantCard(Map<String, dynamic> restaurant) {
    return Center(
      child: SingleChildScrollView(
        child: Card(
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Image with overlays
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16),
                    ),
                    child: Image.network(
                      restaurant['imageUrl'],
                      height: 180,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: restaurant['isOpen'] ? Colors.green : Colors.red,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        restaurant['isOpen'] ? 'OPEN' : 'CLOSED',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.turn_right,
                            color: Colors.blue,
                            size: 16,
                          ),
                          const SizedBox(width: 4),
                          Text(restaurant['distance']),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              // Content below the image
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      restaurant['name'],
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        restaurant['cuisine'],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_city,
                          color: Colors.blue,
                          size: 18,
                        ),
                        const SizedBox(width: 6),
                        Text(restaurant['city']),
                        const SizedBox(width: 16),
                        const Icon(
                          Icons.location_on,
                          color: Colors.blue,
                          size: 18,
                        ),
                        const SizedBox(width: 6),
                        Text(restaurant['distance']),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.place, size: 16, color: Colors.red),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            restaurant['address'],
                            style: const TextStyle(
                              fontSize: 13,
                              color: Colors.black54,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Icon(
                          Icons.access_time,
                          size: 16,
                          color:
                              restaurant['isOpen'] ? Colors.green : Colors.red,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            restaurant['timing'],
                            style: TextStyle(
                              fontSize: 13,
                              color:
                                  restaurant['isOpen']
                                      ? Colors.green
                                      : Colors.red,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // About section
                    const Text(
                      'About',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      restaurant['about'],
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.black87,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Rating and Price section
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 18),
                        const SizedBox(width: 4),
                        Text(
                          restaurant['rating'],
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 16),
                        const Icon(
                          Icons.currency_rupee,
                          color: Colors.green,
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          restaurant['priceRange'],
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.green,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Action buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildActionButton(Icons.call, 'Call', Colors.green),
                        _buildActionButton(
                          Icons.language,
                          'Website',
                          Colors.blue,
                        ),
                        _buildActionButton(
                          Icons.directions,
                          'Directions',
                          Colors.orange,
                        ),
                        _buildActionButton(
                          Icons.favorite_border,
                          'Save',
                          Colors.red,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label, Color color) {
    return InkWell(
      onTap: () {
        // Handle button tap
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('$label pressed'),
            duration: const Duration(seconds: 1),
          ),
        );
      },
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 4),
            Text(label, style: TextStyle(fontSize: 12, color: color)),
          ],
        ),
      ),
    );
  }
}
