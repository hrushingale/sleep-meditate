import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:sleep/main.dart';

class SortStatsDialog extends StatefulWidget {
  int selectIndex;
  SortStatsDialog({Key? key,required this.selectIndex}) : super(key: key);

  @override
  State<SortStatsDialog> createState() => _SortStatsDialogState();
}

class _SortStatsDialogState extends State<SortStatsDialog> {

  int selectedIndex=1;
  List<String> menuList=[
    "Sort by most recent",
    "Sort by oldest",
    "Sort by shortest",
    "Sort by longest"

  ];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
   selectedIndex=widget.selectIndex;
   setState(() {

   });
  }

  void setSelectIndex(int value){
    setState(() {
      selectedIndex=value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: MediaQuery.of(context).size.width*0.8,
          height: 220,
          decoration: BoxDecoration(
              color: HexColor("#222222"),
              borderRadius: BorderRadius.circular(10)
          ),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text("Sorting",

                    style: GoogleFonts.inter(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: Colors.white.withOpacity(0.9)
                    ),
                  ),
                  SizedBox(height: 10,),
                  ListView.builder(

                      itemCount: menuList.length,
                      shrinkWrap: true,

                      itemBuilder: (context, index) {

                        final menuItem=menuList[index];
                        return GestureDetector(
                          onTap: (){
                            setState(() {
                              selectedIndex=index;
                            });
                            statSortController.add(selectedIndex);
                            // Navigator.pop(context);
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(top: 5.0),
                            child: Container(
                              height: 30,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(menuItem,

                                    style: GoogleFonts.inter(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14,
                                        color: Colors.white.withOpacity(0.9)
                                    ),
                                  ),
                                  (selectedIndex==index)?Icon(
                                    Icons.check,
                                    color: Colors.white.withOpacity(0.9),
                                    size: 20,

                                  ):Container()
                                ],
                              ),
                            ),
                          ),
                        );




                      }),
                ]
            ),
          ),
        )
      ],
    );
  }
}
