import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:trevel_app/screens/onboarding.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
bool onOff  = true;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        reverse: true,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 82),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset("assets/images/Frame.png"),
                  Text(
                    "GlobeGlider",
                    style: TextStyle(fontSize: 17, color: Color(0xff163C9F)),
                  ),
                ],
              ),
              const SizedBox(height: 64),
              const Text(
                "Welcome Back!",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 24,
                  color: Color(0xff2E3E5C),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Please enter your account here",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff8189B0),
                ),
              ),
              const SizedBox(height: 40),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16),
                width: MediaQuery.of(context).size.width,
                height: 56,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Color(0xffF1F6FB),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(vertical: 20),
                    border: InputBorder.none,
                    hintText: "Email or phone number",
                    hintStyle: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff8189B0),
                    ),
                    prefixIcon: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: SvgPicture.asset("assets/icons/Group 1.svg"),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16),
                width: MediaQuery.of(context).size.width,
                height: 56,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Color(0xffF1F6FB),
                ),
                child: TextField(
                  obscureText: onOff,
                  // obscuringCharacter: "*",
                  decoration: InputDecoration(                  
                    contentPadding: EdgeInsets.symmetric(vertical: 20),
                    border: InputBorder.none,
                    hintText: "Password",
                    hintStyle: TextStyle( 
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff8189B0),
                    ),
                    prefixIcon: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: SvgPicture.asset("assets/icons/Lock.svg"),
                    ),
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          onOff=!onOff;
                        });
                      },
                      icon: onOff?SvgPicture.asset("assets/icons/Show.svg"):SvgPicture.asset("assets/icons/eye-off.svg"),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: Text(
                    "Forgot password?",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff163C9F),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => OnboardingScreen(),));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor:  Color(0xff163C9F),
                    fixedSize: Size(MediaQuery.of(context).size.width, 80),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(10)
                    )
                  ),
                  child:  Text("Log In",style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white
                      ),
                    ),
                  ),
              const SizedBox(height: 50,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don’t have any account?",
                    style: TextStyle(fontSize: 15,fontWeight: FontWeight.w500,color: Color(0xff2E3E5C)),
                  ), 
                  const SizedBox(width: 8,),
                  TextButton(onPressed: (){}, child:Text("Sign Up",style: TextStyle(fontSize: 15,fontWeight: FontWeight.w600,color: Color(0xff163C9F)),))
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
