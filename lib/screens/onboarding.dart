import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        itemCount: 3,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return  Stack(
          children: [
            Positioned.fill(child: Image.asset("assets/images/Onboarding - 1.png",fit: BoxFit.cover,)),
            Container(
              decoration: BoxDecoration(
                gradient:LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors:[
                  Color(0xff1C41A4).withValues(alpha: 0.4),
                  Color(0xff001652).withValues(alpha: 0.6),
                ] )
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 55,bottom: 50),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset("assets/icons/Vector_white.svg"),
                      const SizedBox(width: 4,),
                      Text("GlobeGlider",style: TextStyle(fontSize: 16.42,fontWeight: FontWeight.w400,color: Colors.white),)
                    ],
                  ),
                  Column(
                    children: [
                      Container(
                        width: 315,
                        height: 160,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child:ClipRRect(
                          borderRadius: BorderRadius.circular(25),
                          child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 10,sigmaY: 10),
                          child: Container(
                            padding: EdgeInsets.all(7),
                            color: Color(0xffFFF7F0).withValues(alpha: 0.2),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                const SizedBox(height: 17,),
                                Text("Welcome to GlobeGlider",style: TextStyle(fontSize: 24,fontWeight: FontWeight.w800,color: Colors.white),),
                                const SizedBox(height: 24,),
                                Text("Discover the World with GlobeGlider.\n Your passport to unforgettable\n adventures!",
                                style: TextStyle(fontSize: 14,fontWeight: FontWeight.w500,color: Colors.white,),textAlign: TextAlign.center,)
                              ],
                            ),
                          ),),
                        ),
                      ),
                      const SizedBox(height: 10,),  
                      IconButton(
                        style: IconButton.styleFrom(
                          fixedSize: Size(70,70),
                          backgroundColor: Color(0xff163C9F)
                        ),
                        onPressed: () {},
                        icon:Icon(Icons.arrow_forward,color: Colors.white,))
                    ],
                  )
                ],
              ),
            )
          ],
        );
        }
      ),
    );
  }
}