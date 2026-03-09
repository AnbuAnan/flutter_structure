import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptionsProd {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError(
        'DefaultFirebaseOptions have not been configured for web - '
        'you can reconfigure this by running the FlutterFire CLI again.',
      );
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for macos - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.windows:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for windows - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyB5ih_sfnZm2q9QindAvzg05YQ0SF5vkro',
    appId: '1:96641103746:android:76d39b1cb1acc8428d019b',
    messagingSenderId: '96641103746',
    projectId: 'surgtest-edc7a',
    storageBucket: 'surgtest-edc7a.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
      apiKey: 'AIzaSyCJhVRaXBoY1SB8B5B8OuIOwIDXnkMNLVM',
      appId: '1:96641103746:ios:e1fb6d1d2e91a6668d019b',
      messagingSenderId: '96641103746',
      projectId: 'surgtest-edc7a',
      storageBucket: 'surgtest-edc7a.appspot.com',
      iosBundleId: 'tech.vgts.surgtest');
}
