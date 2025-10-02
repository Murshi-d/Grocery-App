import 'package:empapp/styles/colorsStyle.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:uicons/uicons.dart';
import '../styles/style.dart';
import 'delivery_address_input_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: DeliveryAddressPage());
  }
}

class DeliveryAddressPage extends StatefulWidget {
  const DeliveryAddressPage({super.key});

  @override
  State<DeliveryAddressPage> createState() => _DeliveryAddressPageState();
}

class _DeliveryAddressPageState extends State<DeliveryAddressPage> {
  int? selectedAddressIndex;

  final List<Map<String, String>> addresses = [];

  void _showLocationPicker() async {
    final result = await showDialog(
      context: context,
      builder: (BuildContext context) {
        return DeliveryAddressForm(
          onAddressAdded: (newAddress) {
            setState(() {
              addresses.add(newAddress);
            });
          },
        );
      },
    );
  }

  void _editAddress(int index) async {
    final result = await showDialog(
      context: context,
      builder: (BuildContext context) {
        return DeliveryAddressForm(
          initialData: addresses[index], // Pass existing address data
          onAddressAdded: (updatedAddress) {
            setState(() {
              addresses[index] = updatedAddress; // Update the address list
            });
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Select a delivery address',
          style: GoogleFonts.outfit(
            fontSize: 16,
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        leadingWidth: 70,
        toolbarHeight: 60,
        leading: IconButton(
          // style: ButtonStyle(
          //   backgroundColor: MaterialStateProperty.all(Colors.white),
          // ),
          icon: Icon(
            UIcons.regularRounded.angle_small_left,
            color: Colors.white,
            size: 25,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           // Padding(
           //   padding: const EdgeInsets.symmetric(horizontal: 15.0,vertical: 10),
           //   child: Text(
           //    'All addresses (${addresses.length})',
           //    style: GTextStyle.bodyMedium.copyWith(fontWeight: FontWeight.bold, fontSize: 18),
           //             ),
           // ),
          Expanded(
            child:
                addresses.isEmpty
                    ? Center(
                      child: Text(
                        'Please add an address',
                        style: GTextStyle.bodySmall.copyWith(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey,
                        ),
                      ),
                    )
                    : ListView.builder(
                      itemCount: addresses.length,
                      itemBuilder: (context, index) {
                        return Card(
                          elevation: 0,
                          margin: const EdgeInsets.symmetric(vertical: 8,horizontal: 15),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                RadioListTile<int>(
                                  value: index,
                                  groupValue: selectedAddressIndex,
                                  onChanged: (value) {
                                    setState(() {
                                      selectedAddressIndex = value;
                                    });
                                  },
                                  radioScaleFactor: 1.2,
                                  title: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        addresses[index]['name']!,
                                        style: GTextStyle.bodySmall.copyWith(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        [
                                          addresses[index]['place'] ?? '',
                                          addresses[index]['landmark'] ?? '',
                                          addresses[index]['address'] ?? ''
                                        ].where((e) => e.isNotEmpty).join(', '), // Join non-empty fields
                                        style: GTextStyle.bodySmall.copyWith(fontSize: 12),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        'PH : ${addresses[index]['phone']}',

                                        style: GTextStyle.bodySmall.copyWith(
                                          letterSpacing: 0.3,
                                          fontSize: 11,
                                        ),
                                      ),
                                    ],
                                  ),
                                  controlAffinity:
                                      ListTileControlAffinity.leading,
                                  activeColor:
                                      primaryColor, // Changes the selected color
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 1,
                                    vertical: 1,
                                  ),
                                  fillColor: MaterialStateProperty.resolveWith<
                                    Color
                                  >((states) {
                                    if (states.contains(
                                      MaterialState.selected,
                                    )) {
                                      return primaryColor; // Color when selected
                                    }
                                    return Colors
                                        .grey; // Color when not selected
                                  }),
                                ),
                                if (selectedAddressIndex == index)
                                  Column(
                                    children: [
                                      const SizedBox(height: 10),
                                      ElevatedButton(
                                        onPressed: () {
                                          // Handle delivery action
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                'Delivering to ${addresses[index]['address']}',
                                              ),
                                            ),
                                          );
                                        },
                                        style: ElevatedButton.styleFrom(
                                          foregroundColor: buttonColor,
                                          backgroundColor: primaryColor,
                                          minimumSize: const Size(
                                            double.infinity,
                                            40,
                                          ),
                                        ),
                                        child: Text(
                                          'Deliver to this address',
                                          style: GTextStyle.bodySmall
                                              .copyWith(fontSize: 13),
                                        ),
                                      ),
                                      SizedBox(height: 8),
                                      OutlinedButton(
                                        onPressed: () {
                                          _editAddress(
                                            index,
                                          ); // Pass index to edit
                                        },
                                        style: OutlinedButton.styleFrom(
                                          minimumSize: const Size(
                                            double.infinity,
                                            40,
                                          ),
                                        ),
                                        child: Text(
                                          'Edit address',
                                          style: GTextStyle.bodySmall
                                              .copyWith(
                                                color: Colors.black,
                                                fontSize: 13,
                                              ),
                                        ),
                                      ),
                                    ],
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
          ),
          Container(
            color: primaryColor.withOpacity(0.1),
            padding: EdgeInsets.symmetric(horizontal: 15,vertical: 10),
            child: OutlinedButton(
              onPressed: () {
                _showLocationPicker();
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.black,
                minimumSize:  Size(double.infinity, 40),
              ),
              child: Text(
                'Add a new delivery address',
                style: GTextStyle.bodySmall.copyWith(fontSize: 13),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
