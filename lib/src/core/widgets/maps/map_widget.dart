part of '../widgets.dart';

class MapWidget extends StatefulWidget {
  const MapWidget({
    required this.lat, required this.long, required this.allowedSpace, super.key,
  });

  final double lat; // circle center latitude
  final double long; // circle center longitude
  final double allowedSpace; // radius in meters

  @override
  State<MapWidget> createState() => _MapWidgetState();
}

class _MapWidgetState extends State<MapWidget> {
  final Completer<GoogleMapController> _controller =
      Completer<GoogleMapController>();

  LatLng? _currentPosition;
  Marker? _currentLocationMarker;
  Circle? _circle;

  @override
  void initState() {
    super.initState();
    _initMap();
  }

  Future<void> _initMap() async {
    final position = await _determinePosition();

    final currentLatLng = LatLng(position.latitude, position.longitude);
    final circleCenter = LatLng(widget.lat, widget.long);

    setState(() {
      _currentPosition = currentLatLng;

      _currentLocationMarker = Marker(
        markerId: const MarkerId('my_location'),
        position: currentLatLng,
        infoWindow: const InfoWindow(title: 'My Location'),
      );

      _circle = Circle(
        circleId: const CircleId('allowed_area'),
        center: circleCenter,
        radius: widget.allowedSpace,
        fillColor: const Color(0xFFD5D5F8),
        strokeColor: const Color(0xFF6B6CFF),
        strokeWidth: 2,
      );
    });

    // Move camera to current location
    final controller = await _controller.future;
    controller.animateCamera(CameraUpdate.newLatLngZoom(currentLatLng, 16));
  }

  Future<Position> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error(
        'Location permissions are permanently denied, we cannot request permissions.',
      );
    }

    return Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_currentPosition == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return GoogleMap(
      initialCameraPosition: CameraPosition(
        target: _currentPosition!,
        zoom: 16,
      ),
      markers: {if (_currentLocationMarker != null) _currentLocationMarker!},
      circles: _circle != null ? {_circle!} : {},
      compassEnabled: false,
      myLocationButtonEnabled: false,
      zoomGesturesEnabled: false,
      rotateGesturesEnabled: false,
      zoomControlsEnabled: false,
      onMapCreated: _controller.complete,
    );
  }
}
