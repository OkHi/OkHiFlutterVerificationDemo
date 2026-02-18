import 'package:flutter/material.dart';
import 'package:okhi_flutter/models/okhi_usage_type.dart';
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
  bool _launch = false;

  @override
  void initState() {
    super.initState();
     final config = OkHiAppConfiguration(
       branchId: "<my_branch_id>", // Replace with your OkHi branch ID
       clientKey: "<my_client_key_id>", // Replace with your OkHi Client Key
       env: OkHiEnv.prod,
     );
    final locationManagerConfig = OkHiLocationManagerConfiguration(
      color: "#029e52", // App primary theme color
      appName: "OkHi Flutter Demo", // App name
      logoUrl:
          "https://okhi.com/wp-content/uploads/2020/06/cropped-okhi-favicon-192x192.png", // App Logo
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
        body: _renderBody(),
      ),
    );
  }

  _renderBody() {
    return FullButton(
        title: "Start digital and physical address verification",
        onPressed: () {
          OkHi.startDigitalAndPhysicalAddressVerification(
            locationId: null, // if null a new address will be created
            onSuccess: (okhiUser, okhiLocation) {
              // An OkHiUser and OkHiLocation objects will be returned on success
              print("started verification for address:${okhiLocation.id} and user: ${okhiUser.firstName}");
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
