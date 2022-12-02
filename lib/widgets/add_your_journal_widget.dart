

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';

class AddYourJournalWidget extends StatelessWidget {
  const AddYourJournalWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 25,right: 25,bottom: 25),
      child: Container(

        height: 74,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: HexColor("#222222"),

        ),
        padding: const EdgeInsets.all(10),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset("images/journal_screen/add_your_journal.svg"),
            SizedBox(width: 10,),
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(

              text: "How was your sleep last night?",
              style: GoogleFonts.inter(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: HexColor("#D16835"),


              ),
              children: [
                TextSpan(
                  text: "\nAdd your sleep journal",

                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: HexColor("#DADADA"),

                  ),

                )
              ],

            ),

            ),

          ],
        ),

      ),
    );
  }
}
