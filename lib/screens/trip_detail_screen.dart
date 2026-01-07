import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/trip_model.dart';
import 'location_detail_screen.dart';

class TripDetailScreen extends StatefulWidget {
  final Trip trip;

  const TripDetailScreen({
    super.key,
    required this.trip,
  });

  @override
  State<TripDetailScreen> createState() => _TripDetailScreenState(); 
  }

 class _TripDetailScreenState extends State<TripDetailScreen> {
  final Map<String, PageController> _controllers = {};
  final Map<String, double> _progress = {};

  final List<String> _days = ['Day 1', 'Day 2', 'Day 3'];

  @override
  void initState() {
    super.initState();

    for (final day in _days) {
      _controllers[day] = PageController();
      _progress[day] = 1 / 3;
    }
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          children: [
            const SizedBox(height: 12),
            _searchBar(),
            const SizedBox(height: 16),
            _header(context),
            const SizedBox(height: 16),
            _heroImage(),
            const SizedBox(height: 16),
            _tripInfo(context),
            const SizedBox(height: 24),

            ..._days.map((day) => _daySection(day: day)).toList(),

            const SizedBox(height: 120),
          ],
        ),
      ),
    );
  }
 

  // ================= SEARCH =================
  Widget _searchBar() {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Cari destinasi...',
        prefixIcon: const Icon(Icons.search),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  // ================= HEADER =================
  Widget _header(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
        ),
        Text(
          widget.trip.title,
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  // ================= HERO IMAGE =================
  Widget _heroImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Image.network(
        widget.trip.image,
        height: 200,
        width: double.infinity,
        fit: BoxFit.cover,
      ),
    );
  }

  // ================= TRIP INFO =================
  Widget _tripInfo(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // LEFT
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.person, size: 16),
                const SizedBox(width: 4),
                Text(widget.trip.author),
              ],
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0096D6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('Set Plan'),
            ),
          ],
        ),

        // RIGHT
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '80%',
              style: const TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Rp.${widget.trip.price}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ================= DAY SECTION =================
  Widget _daySection({required String day}) {
  final controller = _controllers[day]!;
  final progress = _progress[day]!;

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        day,
        style: const TextStyle(
          fontFamily: 'Poppins',
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
      const SizedBox(height: 12),

      SizedBox(
        height: 320, 
        child: PageView.builder(
          controller: controller,
          itemCount: 3,
          onPageChanged: (index) {
            setState(() {
              _progress[day] = (index + 1) / 3;
            });
          },
          itemBuilder: (context, index) {
            return _locationCard(
              context,
              image: 'assets/images/location_${index + 1}.jpg',
              title: 'Location ${index + 1}',
              description:
                  'Beautiful destination with amazing views and unforgettable experiences.',
            );
          },
        ),
      ),

      const SizedBox(height: 12),

      LinearProgressIndicator(
        value: progress,
        backgroundColor: Colors.blue.withOpacity(0.15),
        valueColor: const AlwaysStoppedAnimation(Color(0xFF0096D6)),
      ),

      const SizedBox(height: 24),
    ],
  );
}

  // ================= LOCATION CARD =================
 Widget _locationCard(
  BuildContext context, {
  required String image,
  required String title,
  required String description,
}) {
  return Container(
    width: 260,
    margin: const EdgeInsets.only(right: 12),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Colors.grey.shade300),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(
            image,
            height: 120,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),

        const SizedBox(height: 8),

        Text(
          title,
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w600,
            fontSize: 14,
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

        Text(
          description,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.black87,
          ),
        ),

        const Spacer(),

        SizedBox(
          height: 40,
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => LocationDetailScreen(
                          title: title,
                          image: image,
                          description: description,
                        ),
                      ),
                    );
                  },
                  child: const Text('Details'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Location added to plan'),
                      ),
                    );
                  },
                  child: const Text('Add Plan'),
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