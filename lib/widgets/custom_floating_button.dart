import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:provider/provider.dart';
import 'package:sleep/model/SleepJournalData.dart';
import 'package:sleep/providers/journal_provider.dart';
import 'package:sleep/screens/sleep_journal.dart';
import 'package:sleep/screens/voice_journal.dart';


class CustomFloatingButton extends StatefulWidget {

  Stream<bool> floatingStream;


  CustomFloatingButton({Key? key,required this.floatingStream}) : super(key: key);

  @override
  _CustomFloatingButtonState createState() => _CustomFloatingButtonState();
}

class _CustomFloatingButtonState extends State<CustomFloatingButton> with SingleTickerProviderStateMixin {

  bool isOpened = false;
  late AnimationController _animationController;
  late Animation<double> _animateIcon;
  late Animation<double> _translateButton;

  SleepJournalData sleepJournalData=SleepJournalData()
  ..notes=''
  ..dateTime=DateTime.now();





  double _fabHeight = 56.0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _animationController = AnimationController(
      vsync: this, // the SingleTickerProviderStateMixin
      duration: Duration(milliseconds: 400),
    )..addListener(() {
      setState(() {

      });
    });

    _animateIcon =
        Tween<double>(begin: 0.0, end: 1.0).animate(_animationController);

    _translateButton = Tween<double>(
      begin: _fabHeight,
      end: -14.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Interval(
        0.0,
        0.6,
        curve: Curves.easeOut,
      ),
    ));

    widget.floatingStream.listen((event) {
      setFloating(event);
    });
  }
  animate() {
    if (!isOpened) {
      _animationController.forward();


    } else {
      _animationController.reverse();



    }
    setState(() {

      isOpened = !isOpened;

    });




  }

  void setFloating(bool value){
    print("this");
    if(value){
      animate();

    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        AnimatedOpacity(
          opacity: isOpened?1:0,
          duration: Duration(milliseconds: 500),
          child: Transform(
              transform: Matrix4.translationValues(
                -21,
                _translateButton.value * 1,
                0.0,
              ),
              child: (isOpened)?floatingButtonMenu():Container()),
        ),
        Stack(
          alignment: Alignment.center,
          children:[
            Container(
              width: 55,
              height: 55,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                  color: HexColor("#000000")
              ),
            ),
            FloatingActionButton(

              backgroundColor: Colors.white.withOpacity(0.05),
              foregroundColor: HexColor("#D16835"),

              onPressed: animate,
              tooltip: 'Toggle',
              child: isOpened?Icon(Icons.close):Icon(Icons.add),
              shape: RoundedRectangleBorder(
                  side: BorderSide(color: HexColor("#D16835"),width: 1),
                  borderRadius: BorderRadius.circular(100)
              ),

            )
          ] ,
        ),
      ],
    );
  }
  Widget floatingButtonMenu()=>Container(
    width: MediaQuery.of(context).size.width*0.52,
    height: MediaQuery.of(context).size.height*0.18,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: HexColor("#D16835"),width: 1),
      color: HexColor("#191919"),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        GestureDetector(
            onTap: (){
              setState(() {
                isOpened=false;
              });

              showModalBottomSheet(
                  backgroundColor: Colors.transparent,
                  isScrollControlled: true,


                  context: context,
                  builder: (context) {

                    print("tapped");
                    return ChangeNotifierProvider(
                      child: Wrap(
                        children: <Widget>[
                          SleepJournal(card: sleepJournalData,)
                        ],
                      ),
                      create: (_)=>JournalProvider(),);
                  });

            },
            child: menuElement("images/floating_btn/sleep_journal.svg","Sleep journal")
        ),
        Divider(color: HexColor("#D16835"),thickness: 1),
        GestureDetector(

            onTap: (){
              setState(() {
                isOpened=false;
              });
              showModalBottomSheet<dynamic>(
                  backgroundColor: Colors.transparent,

                  context: context,
                  builder: (context) {

                    print("tapped");
                    return ChangeNotifierProvider(
                        child: VoiceJournal(),
                      create: (_)=>JournalProvider(),
                    );
                  });


            },
            child: menuElement("images/floating_btn/voice_journal.svg","Voice journal")

        ),

      ],
    ),
  );

  Widget menuElement(String icon,String title)=>Row(

    children: [
      Padding(
        padding: const EdgeInsets.only(left: 10.0,right: 10),
        child: SvgPicture.asset(icon),
      ),
      Text(
        title,
        style: GoogleFonts.inter(

            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: HexColor("#D16835")
        ),

      ),
    ],


  );
}
