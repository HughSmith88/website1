import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_core_platform_interface/firebase_core_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';

// A mock class for FirebasePlatform
class MockFirebasePlatform extends FirebasePlatform {
  @override
  Future<FirebaseAppPlatform> initializeApp({
    String? name,
    FirebaseOptions? options,
  }) async {
    return MockFirebaseApp(name: name, options: options);
  }

  @override
  FirebaseAppPlatform app([String name = defaultFirebaseAppName]) {
    return MockFirebaseApp(name: name);
  }
}

// A mock class for FirebaseAppPlatform
class MockFirebaseApp extends FirebaseAppPlatform {
  MockFirebaseApp({String? name, FirebaseOptions? options})
      : super(name ?? defaultFirebaseAppName, options ?? const FirebaseOptions(
          apiKey: 'testApiKey',
          appId: 'testAppId',
          messagingSenderId: 'testSenderId',
          projectId: 'testProjectId',
        ));
}

// The setup function
Future<void> setupFirebaseStorageMocks() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  FirebasePlatform.instance = MockFirebasePlatform();
}
