import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';

class SettingsRow extends StatelessWidget {
  String text;
  String icon;
  SettingsRow({Key? key,required this.text,required this.icon}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10.0,bottom: 10),
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height*0.09,
        decoration: BoxDecoration(
            border: Border.all(color: HexColor("#DADADA"),width: 1),
            borderRadius: BorderRadius.circular(10)
        ),

        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20,right: 20),
              child: SvgPicture.asset(icon),
            ),
            Text(
              text,
              style: GoogleFonts.inter(
                  color: HexColor("#DADADA"),
                  fontSize: 14,
                  fontWeight: FontWeight.w500
              ),

            )
          ],
        ),

      ),
    );
  }
}
