import 'package:flutter/material.dart';

void main() {
  runApp(const SharedCabApp());
}

class SharedCabApp extends StatelessWidget {
  const SharedCabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Shared Cab',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int passengers = 1;

  final pickupController = TextEditingController();
  final destinationController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'SharedCab',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.account_circle_outlined),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 600,
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const SizedBox(height: 20),

                  const Text(
                    'Travel together.',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const Text(
                    'Save more. Travel smarter.',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Journey Card

                  
                    Container(
                     padding: const EdgeInsets.all(20),

                     decoration: BoxDecoration(
                     color: Colors.white,
                     borderRadius: BorderRadius.circular(20),
                     ),

                     child: Column(
                      children: [
                        // Pickup Location

                        TextField(
                          controller: pickupController,

                          decoration: const InputDecoration(
                            prefixIcon: Icon(
                              Icons.circle,
                              color: Colors.green,
                              size: 14,
                            ),

                            labelText: 'Pickup location',

                            hintText: 'Where are you starting?',
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Destination

                        TextField(
                          controller: destinationController,

                          decoration: const InputDecoration(
                            prefixIcon: Icon(
                              Icons.location_on,
                              color: Colors.red,
                            ),

                            labelText: 'Destination',

                            hintText: 'Where do you want to go?',
                          ),
                        ),

                        const SizedBox(height: 25),

                        // Passenger Counter

                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,

                          children: [

                            const Text(
                              'Passengers',
                              style: TextStyle(
                                fontSize: 16,
                              ),
                            ),

                            Row(
                              children: [

                                IconButton(
                                  onPressed: () {
                                    if (passengers > 1) {
                                      setState(() {
                                        passengers--;
                                      });
                                    }
                                  },

                                  icon: const Icon(
                                    Icons.remove_circle_outline,
                                  ),
                                ),

                                Text(
                                  '$passengers',
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                IconButton(
                                  onPressed: () {
                                    if (passengers < 4) {
                                      setState(() {
                                        passengers++;
                                      });
                                    }
                                  },

                                  icon: const Icon(
                                    Icons.add_circle_outline,
                                  ),
                                ),

                              ],
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        // Find Ride Button

                        SizedBox(
                          width: double.infinity,
                          height: 55,

                          child: ElevatedButton(
                            onPressed: () {

                           if (pickupController.text.trim().isEmpty ||
                             destinationController.text.trim().isEmpty) {

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                               content: Text('Please enter both locations'),
                         ),
               );

               return;
               }

                Navigator.push(
                  context,
                 MaterialPageRoute(
                   builder: (context) => MatchResultsScreen(
                    pickup: pickupController.text,
                      destination: destinationController.text,
                       passengers: passengers,
                   ),
                 ),
              );
            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                              foregroundColor: Colors.white,

                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(15),
                              ),
                            ),

                            child: const Text(
                              'Find a Shared Ride',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Features Section

                  const Text(
                    'Why SharedCab?',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  FeatureCard(
                    icon: Icons.people_outline,
                    title: 'Share your journey',
                    description:
                        'Find people travelling along similar routes.',
                  ),

                  FeatureCard(
                    icon: Icons.currency_rupee,
                    title: 'Split the fare',
                    description:
                        'Share the journey cost with other passengers.',
                  ),

                  FeatureCard(
                    icon: Icons.shield_outlined,
                    title: 'Travel with preferences',
                    description:
                        'Choose your comfort and travel preferences.',
                  ),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Feature Card Widget

class FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const FeatureCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),

      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),

      child: Row(
        children: [

          Icon(
            icon,
            size: 30,
            color: Colors.blue,
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  description,
                  style: const TextStyle(
                    color: Colors.grey,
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
class MatchResultsScreen extends StatelessWidget {
  final String pickup;
  final String destination;
  final int passengers;

  const MatchResultsScreen({
    super.key,
    required this.pickup,
    required this.destination,
    required this.passengers,
  });
  static const List<Map<String, dynamic>> rideGroups = [
  {
    'name': 'Ride Group 1',
    'passengers': 2,
    'totalFare': 360,
    'availableSeats': 2,
  },
  {
    'name': 'Ride Group 2',
    'passengers': 1,
    'totalFare': 450,
    'availableSeats': 3,
  },
  {
    'name': 'Ride Group 3',
    'passengers': 3,
    'totalFare': 540,
    'availableSeats': 1,
  },
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ride Matches'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: SingleChildScrollView(
           child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              'Your Journey',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Text('Pickup: $pickup'),

            const SizedBox(height: 10),

            Text('Destination: $destination'),

            const SizedBox(height: 10),

            Text('Passengers: $passengers'),

            const SizedBox(height: 30),

            const Text(
              'Available Matches',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

           ...rideGroups
             .where((ride) => ride['availableSeats'] >= passengers)
               .map((ride) {
  return Card(
    margin: const EdgeInsets.only(bottom: 15),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            ride['name'],
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          Text('${ride['passengers']} passengers already in this ride'),
          const SizedBox(height: 8),

          Text('${ride['availableSeats']} seats available'),

          const SizedBox(height: 10),

          Text(
            'Estimated fare: ₹${(ride['totalFare'] / (ride['passengers'] + passengers)).round()}/person',
          ),

          const SizedBox(height: 15),

          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => RideDetailsScreen(
                    pickup: pickup,
                    destination: destination,
                    passengers: passengers,
                  ),
                ),
              );
            },
            child: const Text('View Match'),
          ),
        ],
      ),
    ),
  );
  }),
                    ],
        ),
      ),
      ),
    );
  }
}
class RideDetailsScreen extends StatelessWidget {
  final String pickup;
  final String destination;
  final int passengers;

  const RideDetailsScreen({
    super.key,
    required this.pickup,
    required this.destination,
    required this.passengers,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ride Details'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const Text(
              'Your Shared Ride',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // Journey Details
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    const Text(
                      'Journey Details',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    Row(
                      children: [
                        const Icon(
                          Icons.location_on,
                          color: Colors.green,
                        ),

                        const SizedBox(width: 10),

                        Expanded(
                          child: Text(
                            pickup,
                            style: const TextStyle(
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    Row(
                      children: [
                        const Icon(
                          Icons.flag,
                          color: Colors.red,
                        ),

                        const SizedBox(width: 10),

                        Expanded(
                          child: Text(
                            destination,
                            style: const TextStyle(
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    Row(
                      children: [
                        const Icon(Icons.people),

                        const SizedBox(width: 10),

                        Text(
                          '$passengers passenger(s)',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Ride Information
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    const Text(
                      'Ride Information',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                   Row(
                        children: [
                                     const Icon(Icons.people_alt),
                                      const SizedBox(width: 10),
                                        Text('$passengers passengers in this ride'),
                                   ],
                      ),

                    const SizedBox(height: 15),

                    Row(
                         children: [
                                    const Icon(Icons.currency_rupee),
                                     const SizedBox(width: 10),
                                      Text(
                                            'Estimated fare: ₹${(360 / passengers).round()}/person',
                                          ),
                                  ],
                       ),
                    const SizedBox(height: 15),

                    const Row(
                      children: [
                        Icon(Icons.verified_user),

                        SizedBox(width: 10),

                        Text('Demo verification status'),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const Spacer(),

            // Join Ride Button
            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                onPressed: () {

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Ride request sent successfully!',
                      ),
                    ),
                  );

                },

                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(16),
                ),

                child: const Text(
                  'Request to Join Ride',
                  style: TextStyle(
                    fontSize: 16,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            const Center(
              child: Text(
                'Prototype demonstration only',
                style: TextStyle(
                  color: Colors.grey,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}