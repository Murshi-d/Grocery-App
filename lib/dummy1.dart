import 'package:empapp/styles/colorsStyle.dart';
import 'package:empapp/styles/style.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:geocoding/geocoding.dart';

class HomeLocationPickerDialog extends StatefulWidget {
  @override
  _HomeLocationPickerDialogState createState() =>
      _HomeLocationPickerDialogState();
}

class _HomeLocationPickerDialogState extends State<HomeLocationPickerDialog> {
  GoogleMapController? mapController;
  LatLng? homeLocation;
  Marker? homeMarker;
  String? address;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  void _onMapTapped(LatLng tappedPoint) async {
    setState(() {
      homeLocation = tappedPoint;
      homeMarker = Marker(
        markerId: MarkerId('home'),
        position: tappedPoint,
        infoWindow: InfoWindow(title: 'Selected Location'),
      );
    });

    // Get Address using Geocoding
    List<Placemark> placemarks =
    await placemarkFromCoordinates(tappedPoint.latitude, tappedPoint.longitude);

    if (placemarks.isNotEmpty) {
      Placemark place = placemarks.first;
      setState(() {
        address = [
          if (place.name != null && place.name!.isNotEmpty) place.name,
          if (place.subLocality != null && place.subLocality!.isNotEmpty)
            place.subLocality,
          if (place.locality != null && place.locality!.isNotEmpty) place.locality,
          if (place.subAdministrativeArea != null &&
              place.subAdministrativeArea!.isNotEmpty)
            place.subAdministrativeArea,
          if (place.administrativeArea != null &&
              place.administrativeArea!.isNotEmpty)
            place.administrativeArea,
          if (place.country != null && place.country!.isNotEmpty) place.country
        ].join(', ');
      });
    }

    print('Selected Address: $address');
  }

  Future<void> _getCurrentLocation() async {
    var status = await Permission.location.status;
    if (status.isDenied || status.isPermanentlyDenied) {
      await Permission.location.request();
    }

    if (await Permission.location.isGranted) {
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);

      homeLocation = LatLng(position.latitude, position.longitude);

      // Get Address using Geocoding
      List<Placemark> placemarks = await placemarkFromCoordinates(
          position.latitude, position.longitude);

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;
        address = [
          if (place.name != null) place.name,
          if (place.subLocality != null) place.subLocality,
          if (place.locality != null) place.locality,
          if (place.administrativeArea != null) place.administrativeArea,
          if (place.country != null) place.country
        ].where((element) => element!.isNotEmpty).join(', ');
      }

      setState(() {
        isLoading = false;
        homeMarker = Marker(
          markerId: MarkerId('home'),
          position: homeLocation!,
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
          infoWindow: InfoWindow(title: 'Home',),
        );
      });

      if (mapController != null) {
        mapController!.animateCamera(
          CameraUpdate.newLatLngZoom(homeLocation!, 16.0,),
        );
      }

    } else {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.all(20),
      child: Container(
        width: double.infinity,
        height: 450,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: Stack(
            children: [
              // Google Map
              Positioned.fill(
                child: isLoading
                    ? Container(
                     color: Colors.white ,
                     child: Center(child: Text('Loading...',style: GTextStyle.bodyBold,textAlign: TextAlign.center,)))
                    : GoogleMap(
                  zoomControlsEnabled: false,
                  myLocationButtonEnabled: false,
                  myLocationEnabled: true,
                  trafficEnabled: true,
                  buildingsEnabled: true,
                  initialCameraPosition: CameraPosition(
                    target: homeLocation ?? LatLng(20.5937, 78.9629), // Default to India
                    zoom: 15.0,
                  ),
                  markers: homeMarker != null ? {homeMarker!} : {},
                  onMapCreated: (GoogleMapController controller) {
                    mapController = controller;
                    if (homeLocation != null) {
                      mapController?.animateCamera(
                          CameraUpdate.newLatLng(homeLocation!));
                    }
                  },
                  onTap: _onMapTapped,
                ),
              ),
              // Address Display and Buttons
              Positioned(
                top: 20,
                  right: 20,
                  left: 20,
                  child: Column(
                    children: [
                      if (address != null)
                        Container(
                          padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                          decoration: BoxDecoration(
                            color: Colors.white70,
                            borderRadius: BorderRadius.circular(20),
                            // boxShadow: [
                            //   BoxShadow(
                            //     color: Colors.black26,
                            //     blurRadius: 5,
                            //     offset: Offset(0, 2),
                            //   ),
                            // ],
                          ),
                          child: Text(
                            address!,
                            textAlign: TextAlign.center,
                            style: GTextStyle.bodySmall.copyWith(fontWeight: FontWeight.w600,color: Colors.black),
                          ),
                        ),
                    ],
                  )
              ),
              Positioned(
                bottom: 60,
                  right: 20,
                  child: IconButton(
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.all(15),
                      elevation: 0,
                      backgroundColor: Colors.white70,
                      foregroundColor: Colors.blue,
                      //side: BorderSide(width: 2,color: Colors.black45)
                    ),
                    icon: Icon(Icons.my_location,size: 20,),
                    onPressed: () {
                      _getCurrentLocation();
                    },
                  ),
              ),
              Positioned(
                bottom: 10,
                left: 20,
                right: 20,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton(
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.zero,
                        elevation: 0,
                        minimumSize: Size(60, 35),
                        maximumSize: Size(70, 35),
                        backgroundColor: Colors.white70,
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: Text('Cancel',style: GTextStyle.bodyBold.copyWith(fontSize: 12, ),
                      ),
                    ),
                    SizedBox(width: 20),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.zero,
                        elevation: 0,
                        minimumSize: Size(60, 35),
                        maximumSize: Size(70, 35),
                        backgroundColor: Colors.white70,
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      onPressed: () {
                        if (homeLocation != null && address != null) {
                          Navigator.of(context).pop({
                            'location': homeLocation,
                            'address': address,
                          });
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                                content: Text('Please select a location')),
                          );
                        }
                      },
                      child: Text('Add',style: GTextStyle.bodyBold.copyWith(fontSize: 12,),
                      ),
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
}
