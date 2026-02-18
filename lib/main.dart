import 'package:flutter/material.dart';
import 'package:okhi_flutter/okhi_flutter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String? _locationId;

  @override
  void initState() {
    super.initState();
    final config = OkHiAppConfiguration(
      branchId: "<my_branch_id>",
      clientKey: "<my_client_key_id>",
      env: OkHiEnv.prod,
    );
    
    final locationManagerConfig = OkHiLocationManagerConfiguration(
      color: "#029e52",
      appName: "OkHi Flutter Demo",
      logoUrl:
          "https://okhi.com/wp-content/uploads/2020/06/cropped-okhi-favicon-192x192.png",
      withAppBar: true,
      withCreateMode: true,
      withHomeAddressType: true,
      withWorkAddressType: true,
      withStreetView: true,
    );
    
    OkHi.login(config, user, locationManagerConfig).then((result) {
          // result is true if successful
    }).onError((error, stackTrace) {
      appDebugPrint("OkHi initialization error occured");
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('OkHi Flutter Demo'),
        ),
        body: _locationId == null ?? _renderCreateBody() : _renderVerifyBody(),
      ),
    );
  }

  _renderCreateBody() {
    return FullButton(
        title: "Create address",
        onPressed: () {
          OkHi.createAddress(
            onSuccess: (okhiUser, okhiLocation) {
              // An OkHiUser and OkHiLocation objects will be returned on success
              print("started verification for address:${okhiLocation.id} and user: ${okhiUser.firstName}");
              setState(){
                _locationId = response.location.id;
              }
            },
            onError: (error) {
              // handle OkHiException error
            },
          );
        },
      );
  } 
  
  _renderVerifyBody() {
    return FullButton(
        title: "Cerify created address",
        onPressed: () {
          OkHi.startDigitalVerification(
            locationId: _locationId,
            onSuccess: (okhiUser, okhiLocation) {
              // An OkHiUser and OkHiLocation objects will be returned on success
              print("started verification for address:${okhiLocation.id} and user: ${okhiUser.firstName}");
              setState(){
                _locationId = response.location.id;
              }
            },
            onError: (error) {
              // handle OkHiException error
            },
          );
        },
      );
  }

  OkHiUser _createOkHiUser() {
    return OkHiUser(
      phone: "+2547..",
      firstName: "John",
      lastName: "Doe",
      appUserId: "abcd1234",
      email: "john@okhi.co",
    );
  }
}
