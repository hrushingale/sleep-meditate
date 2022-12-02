import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';

class LoadingScreen extends StatefulWidget {



  const LoadingScreen({Key? key}) : super(key: key);

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> with SingleTickerProviderStateMixin {




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HexColor("#191927"),


      body: SafeArea(
        child: Center(
          child: Column(

            children: [
              SvgPicture.asset("images/app_icon.svg"),
              CircularProgressIndicator(),
              SizedBox(height: 20,),
              Text(
                "Loading...",
              style: GoogleFonts.inter(
                fontWeight: FontWeight.bold,
                fontSize: 24,
                color: Colors.white
              ),

              )



            ],


          ),
        ),
      ),


    );
  }
}
