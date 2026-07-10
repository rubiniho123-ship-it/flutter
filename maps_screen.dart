import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong2.dart';

// RECUERDA: Debes crear tu cuenta en Mapbox.com y generar tu propio Token
const String mapboxAccessToken = 'TU_MAPBOX_ACCESS_TOKEN_AQUÍ';

class MapsScreen extends StatelessWidget {
  const MapsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Coordenadas fijas usadas de ejemplo en el tutorial (Lima, Perú)
    final LatLng myPosition = LatLng(-12.046374, -77.042793); 

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mapbox en Flutter'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: FlutterMap(
        options: MapOptions(
          center: myPosition,
          zoom: 13.0,
          minZoom: 5.0,
          maxZoom: 18.0,
        ),
        nonRotatedChildren: [
          TileLayer(
            urlTemplate: 'https://api.mapbox.com/styles/v1/{id}/tiles/{z}/{x}/{y}?access_token={accessToken}',
            additionalOptions: const {
              'accessToken': mapboxAccessToken,
              'id': 'mapbox/streets-v12', // Estilos disponibles: 'mapbox/dark-v11', 'mapbox/light-v11', 'mapbox/satellite-v9'
            },
          ),
          MarkerLayer(
            markers: [
              Marker(
                point: myPosition,
                width: 40.0,
                height: 40.0,
                builder: (context) => const Icon(
                  Icons.location_on,
                  color: Colors.red,
                  size: 40,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
