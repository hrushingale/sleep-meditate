import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';

class OnboardingImage extends StatelessWidget {

  bool Svg;

  String url;
  String text1;
  String text2;

  OnboardingImage({Key? key,required this.Svg,required this.url,required this.text1,required this.text2}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            color: HexColor("#191927"),


            child: (Svg)?SvgPicture.asset(url,width: MediaQuery.of(context).size.width*0.75,):
            Image.asset(url,width: MediaQuery.of(context).size.width*0.75,),

          ),

          Padding(
            padding: const EdgeInsets.only(top: 15),
            child: Text(
              text1,
              style: GoogleFonts.inter(
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                  color: Colors.white

              ),
              textAlign: TextAlign.center,

            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(
              text2,
              style: GoogleFonts.inter(
                fontSize: 14,
                color: Colors.white
              ),
              textAlign: TextAlign.center,
            ),
          )

        ],
      ),
    );
  }
}
