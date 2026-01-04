import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_google/Screens/home/home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

signInWithGoogle() async {
  try {
    GoogleSignIn SignIn = GoogleSignIn.instance;
    await SignIn.initialize(
      //serverClientId: , it is web client id from google cloud console
      //client ids of android and ios with condition condition is platform.isAndroid ? [android client id]:[ios client id]
    );
    GoogleSignInAccount account= await SignIn.authenticate();
    String idToken = account.authentication.idToken??'';
    final authorization = await account.authorizationClient.authorizationForScopes(['email','profile'])?? await account.authorizationClient.authorizeScopes(['email','profile']);
    final result = await supabase.auth.SignInWithIdToken(
      provider: OAuthProvider.google,
      idToken:idToken,
      accessToken: authorization?.accessToken;
    );
    if (result.user!=null && result.session != null) {
      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(
        builder: (context) => HomeScreen(),
        ),(context) => false);
        
    }
  } catch (e) {
    print(e);
  }
}

class _LoginScreenState extends State<LoginScreen> {

  //connect this app with supabase and enable google sign in in supabase
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
      ),
      body: Center(
  child: GestureDetector(
    onTap: () async {
      await signInWithGoogle();
    },
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            'assets/google_logo.png',
            height: 24,
          ),
          const SizedBox(width: 12),
          const Text(
            'Sign in with Google',
            style: TextStyle(
              fontSize: 16,
              color: Colors.black87,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    ),
  ),
),

    );
  }
}