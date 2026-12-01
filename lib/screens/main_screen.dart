import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../data/mosques.dart';
import '../main.dart';
import '../models/mosque.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  final _mapController = MapController();

  void _showDetails(Mosque mosque) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                mosque.name,
                style: const TextStyle(
                  color: appDeepGreen,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(mosque.address),
              const SizedBox(height: 12),
              Text(mosque.description),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      ExploreMapPage(
        mapController: _mapController,
        onMosqueTap: _showDetails,
      ),
      MosqueListPage(onMosqueTap: _showDetails),
      const AboutPage(),
    ];

    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) =>
            setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.map_outlined),
            selectedIcon: Icon(Icons.map),
            label: 'Peta',
          ),
          NavigationDestination(
            icon: Icon(Icons.list_alt_outlined),
            selectedIcon: Icon(Icons.list_alt),
            label: 'Daftar',
          ),
          NavigationDestination(
            icon: Icon(Icons.info_outline),
            selectedIcon: Icon(Icons.info),
            label: 'Tentang',
          ),
        ],
      ),
    );
  }
}

class ExploreMapPage extends StatelessWidget {
  const ExploreMapPage({
    super.key,
    required this.mapController,
    required this.onMosqueTap,
  });

  final MapController mapController;
  final ValueChanged<Mosque> onMosqueTap;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Masjid di Bandung',
              style: TextStyle(
                color: appDeepGreen,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '${mosques.length} lokasi masjid',
              style: const TextStyle(color: Colors.blueGrey),
            ),
            const SizedBox(height: 14),
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: FlutterMap(
                  mapController: mapController,
                  options: const MapOptions(
                    initialCenter: LatLng(-6.9147, 107.6098),
                    initialZoom: 12,
                  ),
                  children: [
                    TileLayer(
                      urlTemplate:
                          'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'com.jelajahmasjid.jelajah_masjid',
                    ),
                    MarkerLayer(
                      markers: mosques
                          .map(
                            (mosque) => Marker(
                              point: mosque.coordinate,
                              width: 44,
                              height: 44,
                              child: GestureDetector(
                                onTap: () => onMosqueTap(mosque),
                                child: const Icon(
                                  Icons.location_on,
                                  color: appGreen,
                                  size: 40,
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                    const RichAttributionWidget(
                      attributions: [
                        TextSourceAttribution('© OpenStreetMap contributors'),
                      ],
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
}

class MosqueListPage extends StatelessWidget {
  const MosqueListPage({super.key, required this.onMosqueTap});

  final ValueChanged<Mosque> onMosqueTap;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Daftar Masjid',
            style: TextStyle(
              color: appDeepGreen,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Lokasi masjid di Kota Bandung',
            style: TextStyle(color: Colors.blueGrey),
          ),
          const SizedBox(height: 12),
          ...mosques.map(
            (mosque) => Card(
              color: Colors.white,
              child: ListTile(
                leading: const Icon(
                  Icons.mosque_outlined,
                  color: appGreen,
                ),
                title: Text(
                  mosque.name,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text(mosque.address),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => onMosqueTap(mosque),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Tentang Aplikasi',
              style: TextStyle(
                color: appDeepGreen,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Jelajah Masjid membantu menemukan lokasi masjid di Kota Bandung. '
              'Peta menggunakan OpenStreetMap.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const Spacer(),
            const Center(
              child: Text(
                'Copyright by Fadlika_Rahman_24552011389',
                style: TextStyle(color: appDeepGreen),
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
