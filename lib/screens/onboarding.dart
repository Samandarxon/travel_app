import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:trevel_app/widgets/button_navbar.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
List<OnboardingModel> items = [
  OnboardingModel("assets/images/Onboarding - 1.png", "Welcome to GlobeGlider", "Discover the World with GlobeGlider. Your passport to unforgettable adventures!"),
  OnboardingModel("assets/images/Onboarding - 2.png", "Explore Exciting Features", "Plan trips, find the best deals, and create memorable itineraries with ease."),
  OnboardingModel("assets/images/Onboarding - 3.png", "Tailored Just for You", "Our app customizes travel suggestions based on your interests and preferences."),
];

int currentIndex = 0;
final PageController _controller = PageController();




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        itemCount: items.length,
        scrollDirection: Axis.horizontal,
        controller: _controller,
        onPageChanged: (value) {
          setState(() {
            currentIndex=value;
          });
        },
        itemBuilder: (context, index) {
          return  Stack(
          children: [
            Positioned.fill(child: Image.asset(items[index].image,fit: BoxFit.cover,)),
            Container(
              decoration: BoxDecoration(
                gradient:LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors:[
                  Color(0xff1C41A4).withValues(alpha: 0.5),
                  Color(0xff001652).withValues(alpha: 0.5),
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
                          child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 4,sigmaY: 4),
                          child: Container(
                            padding: EdgeInsets.all(7),
                            color: Color(0xffFFF7F0).withValues(alpha: 0.2),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                const SizedBox(height: 17,),
                                Text(items[index].title,style: TextStyle(fontSize: 24,fontWeight: FontWeight.w800,color: Colors.white),),
                                const SizedBox(height: 24,),
                                Text(items[index].decription,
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
                        onPressed: () {
                          if(currentIndex==items.length-1){
                            Navigator.push(context,MaterialPageRoute(builder: (context) {
                              return ButtonNavbar();
                            },));
                          }
                          _controller.nextPage(duration: Duration(milliseconds: 200), curve:Curves.linear);
                        },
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


class OnboardingModel{
  String image;
  String title;
  String decription;
  OnboardingModel(this.image,this.title,this.decription);
}