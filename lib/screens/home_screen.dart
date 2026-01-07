import 'package:flutter/material.dart';
import 'package:flutter_marilali/screens/explore_screen.dart';
import 'package:provider/provider.dart';
import '../providers/trip_provider.dart';
import '../models/trip_model.dart';
import '../providers/itinerary_provider.dart'; // Ensure this is the correct path to ItineraryProvider
import 'location_detail_screen.dart';
import 'trip_detail_screen.dart';
import '../providers/navigation_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  // void initState() {
  //   super.initState();
  //   Future.microtask(() {
  //     context.read<TripProvider>().fetchTrips();
  //   });
  // }

  
  void initState() {
  super.initState();
  context.read<TripProvider>().loadDummyTrips();
  context.read<ItineraryProvider>().loadDummyItinerary();

  _heroController = PageController();
  _startHeroAutoSlide();
}

late PageController _heroController;
int _heroIndex = 0;

final List<String> _heroImages = [
  'assets/images/hero.jpg',
  'assets/images/explore_1.jpg',
  'assets/images/explore_2.jpg',
];


 @override
Widget build(BuildContext context) {
  final tripProvider = context.watch<TripProvider>();

  return SafeArea(
    child: ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        const SizedBox(height: 12),
        _searchBar(),
        const SizedBox(height: 16),
        _heroCard(),
        const SizedBox(height: 20),

        _currentItineraryCard(),

        const SizedBox(height: 20),
        const Text(
          'Explore',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),

        _tripVertical(tripProvider.trips),

        _morePlanSection(),
        _moreLocationSection(),

        // ⬇️ SPACING AMAN UNTUK FAB
        const SizedBox(height: 120),
      ],
    ),
  );
}

///itinerary card
Widget _currentItineraryCard() {
  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Colors.grey.shade300),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Current itinerary',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text('08:00 - 10:00\nKebun Raya'),
            Text('12:00 - 15:00\nTirta Empul'),
            Text('17:00 - 19:00\nTanah Lot'),
          ],
        ),

        const SizedBox(height: 12),
        const LinearProgressIndicator(value: 0.6),

        const SizedBox(height: 12),
        Row(
          children: [
            OutlinedButton(
              onPressed: null,
              child: Text('New Plan'),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              onPressed: null,
              child: Text('Next Day'),
            ),
          ],
        ),
      ],
    ),
  );
}


  // ================= SEARCH =================
  Widget _searchBar() {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Search destination',
        prefixIcon: const Icon(Icons.search),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  // ================= HERO =================
  
  
  Widget _heroCard() {
  return ClipRRect(
    borderRadius: BorderRadius.circular(16),
    child: Stack(
      children: [
        SizedBox(
          height: 180,
          width: double.infinity,
          child: PageView.builder(
            controller: _heroController,
            itemCount: _heroImages.length,
            itemBuilder: (context, index) {
              return Image.asset(
                _heroImages[index],
                fit: BoxFit.cover,
              );
            },
          ),
        ),


        Positioned(
          left: 16,
          bottom: 16,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                'Explore Bali Finest',
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'Poppins',
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                'Your Warmest Trip Planner',
                style: TextStyle(
                  color: Colors.white70,
                  fontFamily: 'Poppins',
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

void _startHeroAutoSlide() async {
  while (mounted) {
    await Future.delayed(const Duration(seconds: 4));
    _heroIndex = (_heroIndex + 1) % _heroImages.length;

    _heroController.animateToPage(
      _heroIndex,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }
}

@override
void dispose() {
  _heroController.dispose();
  super.dispose();
}

  // ================= HORIZONTAL LIST =================
  Widget _tripVertical(List<Trip> trips) {
  return ListView.separated(
    physics: const NeverScrollableScrollPhysics(), // penting karena sudah di SingleChildScrollView
    shrinkWrap: true,
    itemCount: trips.length,
    separatorBuilder: (_, __) => const SizedBox(height: 12),
    itemBuilder: (context, index) {
      final trip = trips[index];
      return _tripCard(context, trip);
    },
  );
}


 Widget _tripCard(BuildContext context, Trip trip) {
  return Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Colors.grey.shade300),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // IMAGE
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(
            trip.image,
            width: 100,
            height: 100,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(width: 12),

        // CONTENT
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                trip.title,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 6),

              Row(
                children: [
                  const Icon(Icons.person, size: 14),
                  const SizedBox(width: 4),
                  Text(trip.author),
                  const SizedBox(width: 12),
                  const Icon(Icons.group, size: 14),
                  const SizedBox(width: 4),
                  Text('${trip.participants}'),
                ],
              ),

              const SizedBox(height: 6),

              Row(
                children: [
                  const Icon(Icons.location_on, size: 14),
                  const SizedBox(width: 4),
                  Expanded(child: Text(trip.location)),
                ],
              ),

              const SizedBox(height: 4),
              Text(
                trip.category,
                style: const TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 6),

              Row(
                children: [
                  Text(
                    '${trip.rating}/10',
                    style: const TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text('(${trip.reviewCount})'),
                  const Spacer(),
                  Text(
                    'Rp.${trip.price}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              Row(
                children: [
                  OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                        context, MaterialPageRoute(builder: (_) => TripDetailScreen(trip: trip),
                        ),
                        );
                    },
                    child: const Text('Details'),
                  ),
                  const SizedBox(width: 8),
                  OutlinedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Trip added to plan'),
                        ),
                      );
                    },
                    child: const Text('Add Plan'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

  ///================= MORE PLAN SECTION =================



Widget _morePlanSection() {
  return Column(
    children: [
      const SizedBox(height: 24),

      ////title
    ElevatedButton(
  onPressed: () {
    context.read<NavigationProvider>().setIndex(1);
  },
  style: ElevatedButton.styleFrom(
    backgroundColor: const Color(0xFF0099D5), // biru (samakan dengan Figma)
    foregroundColor: Colors.white,            // warna teks
    minimumSize: const Size(double.infinity, 48), // full width
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
    textStyle: const TextStyle(
      fontFamily: 'Poppins',
      fontWeight: FontWeight.w600,
      fontSize: 14,
    ),
  ),
  child: const Text('More Plan'),
),
  
      const SizedBox(height: 12),
      // ===== DIVIDER =====
      Container(
        height: 1,
        width: double.infinity,
        color: Colors.grey.shade300,
      ),

      const SizedBox(height: 16),

      // ===== BACKGROUND + 3 IMAGES =====
      ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            // BACKGROUND IMAGE
            Image.asset(
              'assets/images/hero.jpg',
              height: 160,
              width: double.infinity,
              fit: BoxFit.cover,
            ),

            // DARK OVERLAY
            Container(
              height: 160,
              color: Colors.black.withOpacity(0.3),
            ),

            // 3 IMAGES ON TOP
            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(3, (index) {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        'assets/images/explore_${index + 1}.jpg',
                        width: 100,
                        height: 120,
                        fit: BoxFit.cover,
                      ),
                    );
                  }),
                ),
              ),
            ),
          ],
        ),
      ),
    ],
  );
}
  ///================= MORE LOCATION SECTION =================  

Widget _moreLocationSection() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const SizedBox(height: 24),

      const Text(
        'More Location',
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),

      const SizedBox(height: 12),

      _locationCard(
        image: 'assets/images/location_1.jpg',
        title: 'Location 1',
      ),
      _locationCard(
        image: 'assets/images/location_2.jpg',
        title: 'Location 2',
      ),
      _locationCard(
        image: 'assets/images/location_3.jpg',
        title: 'Location 3',
      ),
    ],
  );
}

Widget _locationCard({
  required String image,
  required String title,
}) {
  return Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Colors.grey.shade300),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(
            image,
            width: 90,
            height: 90,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(width: 12),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 4),

              Row(
                children: List.generate(
                  5,
                  (index) => Icon(
                    index < 4 ? Icons.star : Icons.star_border,
                    size: 16,
                    color: Colors.amber,
                  ),
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                'Lorem ipsum dolor sit amet, consectetur adipiscing elit...',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 12),
              ),

              const SizedBox(height: 8),

              Row(
                children: [
                  OutlinedButton(
                    onPressed: () {
                      Navigator.push(context
                      , MaterialPageRoute(
                        builder: (_) => LocationDetailScreen(
                          title: title,
                          image: image,
                        ),
                        ),
                        );
                    },
                    child: const Text('Details'),
                  ),
                  const SizedBox(width: 8),
                  OutlinedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Trip added to plan')
                          ),
                      );
                    },
                    child: const Text('Add Plan'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );
}


}