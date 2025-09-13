import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:trevel_app/screens/home_screen.dart';

class ButtonNavbar extends StatefulWidget {
  const ButtonNavbar({super.key});

  @override
  State<ButtonNavbar> createState() => _ButtonNavbarState();
}

class _ButtonNavbarState extends State<ButtonNavbar> {
  List pages = [
    Center(child: Text("Notification"),),
    Center(child: Text("Profile"),),
    HomeScreen(),
    Center(child: Text("Activity"),),
    Center(child: Text("Discovery"),),
  ];

int index = 2;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[index],
      bottomNavigationBar: Container(
        width: MediaQuery.of(context).size.width,
        height: 92,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          color: Color(0xffFAFCFF),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              offset: Offset(2, -4),
              blurRadius: 14
            )
          ]
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          child: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            currentIndex: index,
            onTap: (value) {
              setState(() {
                index=value;
              });
            },
            items: [
            BottomNavigationBarItem(
              icon:  Column(
              children: [
                SvgPicture.asset("assets/icons/Notification.svg", colorFilter:ColorFilter.mode(index == 0 ?Color(0xff163C9F):Colors.grey, BlendMode.srcIn),),
                const SizedBox(height:6),
                if(index==0)
                Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: Color(0xff163C9F)
                  ),
                )
              ],
            ) ,label: ""),
            BottomNavigationBarItem(
              icon:  Column(
              children: [
                SvgPicture.asset("assets/icons/Profile.svg", color: index == 1 ?Color(0xff163C9F):Colors.grey,),
                const SizedBox(height:6),
                if(index==1)
                Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: Color(0xff163C9F)
                  ),
                )
              ],
            ) ,label: ""),
            BottomNavigationBarItem( icon:  Column(
              children: [
                SvgPicture.asset("assets/icons/Home.svg", color: index == 2 ?Color(0xff163C9F):Colors.grey,),
                const SizedBox(height:6),
                if(index==2)
                Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: Color(0xff163C9F)
                  ),
                )
              ],
            ) ,label: ""),
            BottomNavigationBarItem( icon:  Column(
              children: [
                SvgPicture.asset("assets/icons/Activity.svg", color: index == 3 ?Color(0xff163C9F):Colors.grey,),
                const SizedBox(height:6),
                if(index==3)
                Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: Color(0xff163C9F)
                  ),
                )
              ],
            ) ,label: ""),
            BottomNavigationBarItem( icon:  Column(
              children: [
                SvgPicture.asset("assets/icons/Discovery.svg", color: index == 4 ?Color(0xff163C9F):Colors.grey,),
                const SizedBox(height:6),
                if(index==4)
                Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: Color(0xff163C9F)
                  ),
                )
              ],
            ) ,label: ""),
          ]),
        ),
      ),
    );
  }
}