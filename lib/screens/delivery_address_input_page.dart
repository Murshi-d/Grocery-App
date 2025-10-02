import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:uicons/uicons.dart';

import '../dummy1.dart';
import '../styles/style.dart';
import '../widgets/TextInputField.dart';

class DeliveryAddressForm extends StatefulWidget {
  final Map<String, String>? initialData;
  final Function(Map<String, String>)? onAddressAdded;

  DeliveryAddressForm({Key? key, this.initialData, this.onAddressAdded})
      : super(key: key);

  @override
  _DeliveryAddressFormState createState() => _DeliveryAddressFormState();
}


class _DeliveryAddressFormState extends State<DeliveryAddressForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _mobileController = TextEditingController();
  final _placeController = TextEditingController();
  final _landmarkController = TextEditingController();
  final _addressController = TextEditingController();

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      String name = _nameController.text;
      String mobile = _mobileController.text;
      String place = _placeController.text;
      String landmark = _landmarkController.text;
      String address = _addressController.text;

      // Example: Printing values to console
      print('Name: $name');
      print('Mobile: $mobile');
      print('Place: $place');
      print('Landmark: $landmark');
      print('Address: $address');

      widget.onAddressAdded?.call({
        'name': name,
        'phone': mobile,
        'place' : place,
        'landmark': landmark,
        'address': address,
      });

      Navigator.of(context).pop();
    }
  }

  @override
  void initState() {
    super.initState();
    if (widget.initialData != null) {
      _nameController.text = widget.initialData!['name'] ?? '';
      _mobileController.text = widget.initialData!['phone'] ?? '';
      _placeController.text = widget.initialData!['place']?? '';
      _landmarkController.text = widget.initialData!['landmark']?? '';
      _addressController.text = widget.initialData!['address']?? '';
    }
  }

  void _showLocationPicker() async {
    final result = await showDialog(
      context: context,
      builder: (BuildContext context) {
        return HomeLocationPickerDialog();
      },
    );

    if (result != null) {
      String selectedAddress = result['address'];
      _placeController.text = selectedAddress; // Set selected address to place field

      // ScaffoldMessenger.of(context).showSnackBar(
      //   SnackBar(content: Text('Address: ${result['address']}, ${result['location']}')),
      // );
    }
  }


  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
        title: Center(
          child: Text(
          'Add Delivery Address',
          style: GoogleFonts.outfit(
          fontSize: 16,
          color: Colors.black,
          fontWeight: FontWeight.w700,),),
        ),
    content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // User Name Field
              TextInputField(
                controller: _nameController,
                labelText: 'User Name',
                textSize: 12,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter user name';
                  }
                  return null;
                },
                borderside: BorderSide(width: 1 , color: Colors.black),
                borderRadius: 10,
              ),
              SizedBox(height: 12),

              TextInputField(
                controller: _mobileController,
                labelText: 'Mobile Number',
                textSize: 12,
                keyboardType: TextInputType.phone,
                //maxLength: 10,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter mobile number';
                  } else if (value.length != 10) {
                    return 'Mobile number must be 10 digits';
                  }
                  return null;
                },
                borderside: BorderSide(width: 1 , color: Colors.black),
                borderRadius: 10,
              ),
              SizedBox(height: 12),

              // Place Field
              TextInputField(
                controller: _placeController,
                labelText: 'Place',
                hintText: 'Click location button',
                hintStyle: GTextStyle.bodySmall.copyWith(fontSize: 12,color: Colors.grey,letterSpacing: 0.5),
                textSize: 12,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter place';
                  }
                  return null;
                },
                suffixIcon: IconButton(
                    onPressed: _showLocationPicker,
                    style: ButtonStyle(
                      overlayColor: MaterialStateProperty.all(Colors.transparent),
                    ),
                    icon: Icon(PhosphorIconsFill.mapPinArea)
                ),
                readOnly: true,
                borderside: BorderSide(width: 1 , color: Colors.black),
                borderRadius: 10,
              ),

              SizedBox(height: 12),
              // Landmark Field
              TextInputField(
                controller: _landmarkController,
                labelText: 'Landmark',
                textSize: 12,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter landmark';
                  }
                  return null;
                },
                borderside: BorderSide(width: 1 , color: Colors.black),
                borderRadius: 10,
              ),

              SizedBox(height: 12),

              // Address Field
              TextInputField(
                controller: _addressController,
                labelText: 'Address',
                textSize: 12,
                minLines: 1,
                maxLines: 10,
                //expands: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter address';
                  }
                  return null;
                },
                borderside: BorderSide(width: 1 , color: Colors.black),
                borderRadius: 10,
              ),
              SizedBox(height: 20),

              // Add Button
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        overlayColor: Colors.transparent,
                        padding: EdgeInsets.zero,
                        elevation: 0,
                        minimumSize: Size(60, 35),
                        maximumSize: Size(70, 35),
                        backgroundColor: Colors.black12,
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: Text('Cancel',style: GTextStyle.bodyBold.copyWith(fontSize: 12, )),
                    ),
                  ),
                  SizedBox(width: 10,),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _submitForm,
                      style: ElevatedButton.styleFrom(
                        overlayColor: Colors.transparent,
                        padding: EdgeInsets.zero,
                        elevation: 0,
                        minimumSize: Size(60, 35),
                        maximumSize: Size(70, 35),
                        backgroundColor: Colors.black12,
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: Text('Add',style: GTextStyle.bodyBold.copyWith(fontSize: 12, )),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(
    home: DeliveryAddressForm(),
  ));
}
