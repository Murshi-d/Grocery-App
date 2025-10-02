import 'package:empapp/styles/style.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'dart:math' show asin, atan2, cos, sin, sqrt;
import 'package:geocoding/geocoding.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:uicons/uicons.dart';
import 'package:url_launcher/url_launcher.dart';

import '../styles/colorsStyle.dart';
import '../layoutPage.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DeliveryTrackingScreen(),
    );
  }
}

class DeliveryTrackingScreen extends StatefulWidget {
  @override
  _DeliveryTrackingScreenState createState() => _DeliveryTrackingScreenState();
}

class _DeliveryTrackingScreenState extends State<DeliveryTrackingScreen> {
  GoogleMapController? mapController;
  final LatLng _pickupLocation = LatLng(10.916403, 75.924720);
  final LatLng _deliveryLocation = LatLng(10.953850, 75.945097);
  List<LatLng> polylineCoordinates = [];
  String? distanceText;
  String? estimatedTime;
  Set<Polyline> _polylines = {};
  String pickupAddress = "Fetching...";
  String deliveryAddress = "Fetching...";

  final String phoneNumber = 'tel:+9544957003';  // Replace with the number you want to call

  Future<void> _makePhoneCall(String url) async {
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    } else {
      throw 'Could not launch $url';
    }
  }

  @override
  void initState() {
    super.initState();
    _requestLocationPermission();
    _calculateDistance();
    _getAddressFromLatLng();
  }

  @override
  void dispose() {
    mapController?.dispose();
    super.dispose();
  }

  Future<void> _requestLocationPermission() async {
    var status = await Permission.location.status;
    if (status.isDenied) {
      status = await Permission.location.request();
    }
    if (status.isGranted) {
      _getPolyline();
    } else {
      print('Location permission denied');
    }
  }

  Future<void> _getAddressFromLatLng() async {
    try {
      List<Placemark> pickupPlacemarks = await placemarkFromCoordinates(
          _pickupLocation.latitude, _pickupLocation.longitude);
      List<Placemark> deliveryPlacemarks = await placemarkFromCoordinates(
          _deliveryLocation.latitude, _deliveryLocation.longitude);

      setState(() {
        pickupAddress = pickupPlacemarks.isNotEmpty
            ? pickupPlacemarks[0].subLocality ?? pickupPlacemarks[0].locality ?? "Unknown"
            : "Unknown";

        deliveryAddress = deliveryPlacemarks.isNotEmpty
            ? deliveryPlacemarks[0].subLocality ?? deliveryPlacemarks[0].locality ?? "Unknown"
            : "Unknown";
      });
    } catch (e) {
      print("Error fetching address: $e");
      setState(() {
        pickupAddress = "Location not found";
        deliveryAddress = "Location not found";
      });
    }
  }


  void _getPolyline() async {
    PolylinePoints polylinePoints = PolylinePoints();
    try {
      PolylineResult result = await polylinePoints.getRouteBetweenCoordinates(
        googleApiKey: 'AIzaSyCulagEAzNyS7vtFTPu2I85vxWkY4-1FCI',
        request: PolylineRequest(
          origin: PointLatLng(_pickupLocation.latitude, _pickupLocation.longitude),
          destination: PointLatLng(_deliveryLocation.latitude, _deliveryLocation.longitude),
          mode: TravelMode.driving,
        ),
      );

      if (result.points.isNotEmpty) {
        setState(() {
          polylineCoordinates =
              result.points.map((point) => LatLng(point.latitude, point.longitude)).toList();
          _polylines.add(Polyline(
            polylineId: PolylineId("route"),
            points: polylineCoordinates,
            color: Colors.black,
            width: 10,
          ));
        });
      }
    } catch (e) {
      print("Error fetching route: $e");
    }
  }

  void _calculateDistance() {
    double distance = _haversine(
      _pickupLocation.latitude,
      _pickupLocation.longitude,
      _deliveryLocation.latitude,
      _deliveryLocation.longitude,
    );

    // Assume an average speed of 40 km/h
    double speed = 40.0;
    double timeInHours = distance / speed;
    int timeInMinutes = (timeInHours * 60).round();
    timeInMinutes += 5;

    setState(() {
      distanceText = "${distance.toStringAsFixed(2)} km";
      estimatedTime = "$timeInMinutes min";
    });
  }


  double _haversine(double lat1, double lon1, double lat2, double lon2) {
    const double R = 6371;
    double dLat = (lat2 - lat1) * (3.141592653589793 / 180);
    double dLon = (lon2 - lon1) * (3.141592653589793 / 180);
    double a = sin(dLat / 2) * sin(dLat / 2) +
        cos(lat1 * (3.141592653589793 / 180)) *
            cos(lat2 * (3.141592653589793 / 180)) *
            sin(dLon / 2) *
            sin(dLon / 2);
    double c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return R * c;
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final screenHeight = MediaQuery.sizeOf(context).height;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
        elevation: 0,
        leadingWidth: 78,
        leading: Padding(
          padding: EdgeInsets.symmetric(vertical: 5),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.black12,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: Icon(
                UIcons.regularRounded.angle_small_left,
                color: Colors.white,
                size: 25,
              ),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => LayoutPage(),
                  ),
                );
              },
            ),
          ),
        ),
      ),

      body: Stack(
        children: [
          GoogleMap(
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
            initialCameraPosition: CameraPosition(
              target: _pickupLocation,
              zoom: 13.0,
            ),
            markers: {
              Marker(markerId: MarkerId('pickup'), position: _pickupLocation),
              Marker(markerId: MarkerId('delivery'), position: _deliveryLocation),
            },
            polylines: _polylines,
            onMapCreated: (controller) => mapController = controller,
          ),
          DraggableScrollableSheet(
            initialChildSize: 0.27,
            minChildSize: 0.15,
            maxChildSize: 0.7,
            builder: (context, scrollController) {
              return Container(
                padding: EdgeInsets.fromLTRB(20,0,20,0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                  boxShadow: [
                    BoxShadow(color: Colors.black26, blurRadius: 10.0),
                  ],
                ),
                child: Column(
                  children: [
                    Center(
                      child: Container(
                        margin: EdgeInsets.symmetric(vertical: 10),
                        height: 5,
                        width: 50,
                        decoration: BoxDecoration(
                            color: Colors.grey.shade600,
                          borderRadius: BorderRadius.circular(30)
                        ),
                      ),
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        controller: scrollController,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Deliver Time", style: GTextStyle.bodySmall.copyWith(color: Colors.grey,fontSize: 12)),
                            Text(estimatedTime ?? "Calculating...", style: GTextStyle.bodyMedium.copyWith(fontSize: 24, fontWeight: FontWeight.bold)),
                            SizedBox(height: 5),
                            if (distanceText != null)
                              Text("Distance: $distanceText", style: GTextStyle.bodyMedium.copyWith (fontSize: 16, fontWeight: FontWeight.bold)),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 10,vertical: 15),
                              margin: EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade300,
                                borderRadius: BorderRadius.circular(10)
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    //color: Colors.red,
                                    width: screenWidth * 0.38,
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Text("Pickup ", style: GTextStyle.bodySmall.copyWith(fontSize: 10)),
                                        //Text("$pickupAddress", style: GTextStyle.bodyMedium.copyWith(fontWeight: FontWeight.bold)),
                                        Text("Tirur", style: GTextStyle.bodyMedium.copyWith(fontWeight: FontWeight.bold)),
                                      ],
                                    ),
                                  ),
                                  Icon(Icons.arrow_right_alt),
                                  Container(
                                    //color: Colors.blue,
                                    width: screenWidth * 0.38,
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Text("Delivery ", style: GTextStyle.bodySmall.copyWith(fontSize: 10)),
                                        //Text("$deliveryAddress", style: GTextStyle.bodyMedium.copyWith(fontWeight: FontWeight.bold)),
                                        Text("Vailathoor", style: GTextStyle.bodyMedium.copyWith(fontWeight: FontWeight.bold)),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text('Tracking Delivery', style: GTextStyle.bodySmall.copyWith(color: Colors.grey,fontSize: 12)),
                            _buildStatusTile("Order confirmed", "Your order has been received", true),
                            _buildStatusTile("Order prepared", "Your order has been prepared", false,isActive: true),
                            _buildStatusTile("Delivery in progress", "Hang on! Your food is on the way.", false, isActive: false),
                            _buildStatusTile("Delivered", "Thanks for the order 🖤", false, isActive: false),
                            Text('Delivery partner', style: GTextStyle.bodySmall.copyWith(color: Colors.grey,fontSize: 12)),
                            Container(
                              margin: EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                color : Colors.grey.shade100,
                                borderRadius: BorderRadius.circular(10)
                              ),
                              child: ListTile(
                                contentPadding: EdgeInsets.fromLTRB(10, 0, 5, 0),
                                minTileHeight: 20,
                                leading: CircleAvatar(
                                  backgroundColor: Colors.lightBlue.shade100,
                                  radius: 21,
                                    child: Icon(UIcons.solidRounded.man_head,color: Colors.black,size: 22,)),
                                title: Text("Safuwan ", style: GTextStyle.bodyBold.copyWith(),),
                                subtitle: Text('empair Delivery Partner', style: GTextStyle.bodyMedium.copyWith(fontSize: 10)),
                                trailing: IconButton(
                                    onPressed: () => _makePhoneCall(phoneNumber),
                                    icon: Icon(UIcons.regularRounded.phone_call,size: 15,),
                                  style: ButtonStyle(
                                    backgroundColor: MaterialStateProperty.all(lightRed),
                                  ),
                                ),

                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildStatusTile(String title, String subtitle, bool completed, {bool isActive = false}) {
    return ListTile(
      contentPadding: EdgeInsets.fromLTRB(10, 0, 0, 0),
      horizontalTitleGap: 20,
      leading: CircleAvatar(
        backgroundColor: completed ? Colors.green.shade100 : (isActive ? Colors.purple.shade100 : Colors.grey.shade100),
        child: Icon(
          completed ? Icons.check_circle : Icons.radio_button_checked,
          color: completed ? Colors.green : (isActive ? Colors.purple : Colors.grey),
          size: 20,
        ),
      ),
      title: Text(title, style: GTextStyle.bodyMedium.copyWith(fontWeight: FontWeight.bold,fontSize: 14)),
      subtitle: Text(subtitle ,style: GTextStyle.bodySmall.copyWith(fontSize: 11)),
    );
  }
}
