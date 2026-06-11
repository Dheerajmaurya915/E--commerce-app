import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../product/product_list_screen.dart';
import '../product/product_provider.dart';
import 'location_provider.dart';


class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();

    // Request location permission and fetch address when dashboard opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<LocationProvider>(
        context,
        listen: false,
      ).fetchCurrentAddress();
    });
  }

  void _openProductList() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ProductListScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final locationProvider = Provider.of<LocationProvider>(context);
    return Scaffold(
      backgroundColor: const Color(0xfff4f7f8),
      appBar: AppBar(
        title: const Text('Dashboard'),
        centerTitle: true,
        backgroundColor: const Color(0xff968F52),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome  test User',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'my current location is shown below.',
              style: TextStyle(fontSize: 15),
            ),

            const SizedBox(height: 20),

            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.location_on,
                      color: Color(0xff968F52),
                      size: 32,
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: locationProvider.isLoading
                          ? const Text(
                        'Fetching current location...',
                        style: TextStyle(fontSize: 15),
                      )
                          : Text(
                        locationProvider.address,
                        style: const TextStyle(fontSize: 15,color: Color(0xff968F52)),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 48,
              child: FilledButton.icon(
                onPressed: () {
                  Provider.of<LocationProvider>(
                    context,
                    listen: false,
                  ).fetchCurrentAddress();
                },

                icon: const Icon(Icons.refresh),
                label: const Text('Refresh Location'),

              ),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: _openProductList,
                icon: const Icon(Icons.shopping_cart),
                label: const Text(
                  'View Products',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}