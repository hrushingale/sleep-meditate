import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:provider/provider.dart';
import 'package:sleep/model/SleepJournalData.dart';
import 'package:sleep/providers/journal_provider.dart';

class SleepJournalEdit extends StatefulWidget {
  SleepJournalEdit({Key? key,required this.card}) : super(key: key);

  SleepJournalData card;

  @override
  State<SleepJournalEdit> createState() => _SleepJournalEditState();
}

class _SleepJournalEditState extends State<SleepJournalEdit> {

  TextEditingController notes=TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    notes.text=widget.card.notes;
  }

  @override
  Widget build(BuildContext context) {


    return Container(

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: HexColor("#121212"),
      ),
      padding: EdgeInsets.all(25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(

            "Sleep journal",
            style: GoogleFonts.inter(

                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Colors.white

            ),



          ),
          const SizedBox(height: 20,),
          Padding(
            padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom),
            child: TextField(

              keyboardType: TextInputType.multiline,
              controller: notes,
              maxLines: 5,


              cursorColor: HexColor("#DADADA"),
              style: GoogleFonts.inter(
                  color: HexColor("#DADADA")
              ),
              decoration: InputDecoration(

                hintText: 'Notes',


                hintStyle: GoogleFonts.inter(
                    color: HexColor("#DADADA").withOpacity(0.5),
                    fontSize: 16
                ),
                focusColor: HexColor("#DADADA"),
                focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: HexColor("#DADADA"))
                ),
                enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: HexColor("#DADADA"))
                ),



                suffixIcon:
                Padding(
                  padding: const EdgeInsets.only(bottom: 80.0),
                  child: IconButton(
                    icon:SvgPicture.asset("images/journal_screen/menu_arrow_circle.svg"),
                    onPressed: (){notes.clear();},
                  ),
                ),




                border: OutlineInputBorder(),

              ),

            ),
          ),
          SizedBox(height: 40,),
          Container(

            width: MediaQuery.of(context).size.width,
            height: 48,
            child: ElevatedButton(
              onPressed: (){
                setState(() {

                  widget.card.notes=notes.text;
                });

                widget.card.save();




                Fluttertoast.showToast(
                    msg: "Note Added!",
                    toastLength: Toast.LENGTH_SHORT,
                    gravity: ToastGravity.BOTTOM,
                    timeInSecForIosWeb: 1,
                    backgroundColor: Colors.black38,
                    textColor: HexColor("#DADADA"),
                    fontSize: 16.0
                );

                // context.read<JournalProvider>().setEditFlag(false);




                Navigator.pop(context);
              },
              child: Text("Save",style: GoogleFonts.inter(textStyle: TextStyle(fontSize: 18,color: HexColor("#474747"),fontWeight: FontWeight.bold)),),
              style: ElevatedButton.styleFrom(
                  primary: HexColor("#D16835"),

                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5)
                  )
              ),

            ),
          )
        ],
      ),


    );
  }
}
