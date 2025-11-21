import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'services/google_signin_service.dart';

// Import your screens
import 'screen/welcome.dart';
import 'screen/id_verification_selection_screen.dart';
import 'screen/home_screen.dart';
import 'screen/my_addresses_screen.dart';
import 'screen/select_location_screen.dart';
import 'screen/enter_address_detail_screen.dart';
import 'screen/service_request_screen.dart';
import 'screen/select_pet_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pet Connect',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: const WelcomeScreen(),

      // Define all application routes
      routes: {
        // ID Verification routes
        '/id-verification': (context) => const IDVerificationSelectionScreen(),
        '/malaysia-citizen': (context) => const MalaysiaCitizenVerificationScreen(),
        '/passport': (context) => const PassportVerificationScreen(),

        // Location management routes
        '/home': (context) => const HomeScreen(),
        '/my-addresses': (context) => const MyAddressesScreen(),
        '/select-location': (context) => const SelectLocationScreen(),
        '/enter-address-detail': (context) => const EnterAddressDetailScreen(initialAddress: ''),

        // Service request flow routes
        '/service-request': (context) => const ServiceRequestScreen(),
        '/select-pet': (context) => const SelectPetScreen(),
        '/pet-breed': (context) => const PetBreedScreen(),
      },
    );
  }
}

// Example usage of Google Sign-In
class SignInDemo extends StatefulWidget {
  const SignInDemo({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _SignInDemoState createState() => _SignInDemoState();
}

class _SignInDemoState extends State<SignInDemo> {
  User? _user;

  void _updateUser() {
    setState(() {
      _user = GoogleSignInService.getCurrentUser();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Google Sign-In Demo")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _user != null
                ? Text("Signed in as: ${_user!.email}")
                : const Text("Not signed in"),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                await GoogleSignInService.signInWithGoogle();
                _updateUser();
              },
              child: const Text("Sign in with Google"),
            ),
            ElevatedButton(
              onPressed: () async {
                await GoogleSignInService.signOut();
                _updateUser();
              },
              child: const Text("Sign out"),
            ),
          ],
        ),
      ),
    );
  }
}
