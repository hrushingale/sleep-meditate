

import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sleep/model/MusicCategory.dart';
import 'package:sleep/model/MusicFile.dart';
import 'package:sleep/providers/sounds_provider.dart';
import 'package:sleep/screens/LoadingScreen.dart';
import 'package:sleep/screens/bottom_nav.dart';
import 'package:sleep/screens/player_screen.dart';

import '../model/Boxes.dart';
import '../providers/bottom_nav_provider.dart';
import '../providers/music_player_provider.dart';
import '../providers/sounds_provider.dart';
import '../widgets/music_element.dart';



class SoundScreen extends StatefulWidget {
  Stream<int> favStream;



  SoundScreen({Key? key,required this.favStream}) : super(key: key);

  @override
  State<SoundScreen> createState() => _SoundScreenState();
}

class _SoundScreenState extends State<SoundScreen> {

  int i=0;



  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    widget.favStream.listen((event) {
      setState(() {

      });

    });

  }
  TextEditingController searchController=TextEditingController(text: "");
  FocusNode searchNode=FocusNode();
  bool searchTapped=false;
  List search=[];

  @override
  Widget build(BuildContext context) {


    return Scaffold(
      backgroundColor: HexColor("#191927"),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),

          child:Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Text(
                        "Sounds",
                        style: GoogleFonts.rubik(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            color: Colors.white
                        )

                    ),
                  ),
                  IconButton(onPressed: (){

                    setState(() {
                      searchTapped=!searchTapped;
                    });

                  }, icon: Icon(Icons.search,color: Colors.white,))


                ],
              ),
              searchTapped?TextField(

                focusNode: searchNode,
                autofocus: true,
                controller: searchController,
                style: GoogleFonts.inter(
                    fontWeight: FontWeight.w600,
                    color:HexColor("#DADADA")
                ),


                decoration: InputDecoration(



                    fillColor: HexColor("#222222"),
                    filled: true,

                    contentPadding: EdgeInsets.symmetric(vertical: MediaQuery.of(context).size.height*0.02,horizontal: 5),
                    prefixIcon: Container(
                        margin: const EdgeInsets.only(left: 10,right: 10),
                        child: Icon(Icons.search,color: HexColor("#D16835"),)),


                    prefixIconConstraints: const BoxConstraints(),
                    focusedBorder: OutlineInputBorder(
                      borderSide: const BorderSide(color: Colors.transparent),
                      borderRadius: BorderRadius.circular(20),
                    ),


                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: const BorderSide(width: 0,style: BorderStyle.none),
                    ),
                    hintText: "Search...",
                    hintStyle: GoogleFonts.roboto(
                        fontSize: 16,
                        color: HexColor("#DADADA").withOpacity(0.5)
                    )




                ),

                onChanged: (value){
                  setState(() {

                    searchSound(value);
                  });

                },
              ):Container(),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text("Liked by you",
            style: GoogleFonts.inter(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Colors.white


            ),),
          ),
          ValueListenableBuilder<Box<MusicFile>>(
          valueListenable: Boxes.getMusicFiles().listenable(),
          builder: (context,box,_){

            final music=box.values.toList().cast<MusicFile>();

            return (music.isNotEmpty)?Container(
              height: MediaQuery.of(context).size.height*0.33,
              child: ListView.builder(
                itemCount: music.length,
                physics: BouncingScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  shrinkWrap: true,


                  itemBuilder: (context, index) => GestureDetector(

                    onTap: (){
                      context.read<BottomNavProvider>().setPage(2);

                      context.read<MusicPlayerProvider>().setAudio(musicFiles[music[index].index]);
                      context.read<MusicPlayerProvider>().setPage(music[index].index);
                    },

                      child: MusicElement(musicFile: music[index]))
              ),
            ):
            Center(
                child:
                Padding(
                  padding: const EdgeInsets.only(left: 20,right: 20,bottom: 20),
                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    height: 74,
                    decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.05),
                        border: Border.all(color: HexColor("#D16835"),width: 2),
                        borderRadius: BorderRadius.circular(10)
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(

                            width:50,
                            height: 50,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: HexColor("#2A2A2A"),
                            ),

                            child: Icon(Icons.favorite_border_rounded,color: HexColor("#D16835"),)

                        ),
                        SizedBox(width: 10,),
                        Text(
                          "Add sounds you like",
                          style: GoogleFonts.inter(
                              fontWeight: FontWeight.bold,
                              color: HexColor("#DADADA"),
                              fontSize: 14
                          ),
                        )
                      ],
                    ),
                  ),
                )

            );



          }),


              ListView.builder(

                itemCount: (searchCategory.isEmpty)?musicCategories.length:searchCategory.length,
                  shrinkWrap: true,
                  physics: BouncingScrollPhysics(),
                  scrollDirection: Axis.vertical,



                  itemBuilder: (context, index) {

                  final musicPlaylist=(searchCategory.isEmpty)?musicCategories[index]:searchCategory[index];

                  return Column(
                    children: [
                      Container(
                        alignment:Alignment.centerLeft,
                        padding: EdgeInsets.only(left: 20,bottom: 20),
                        child: Text(
                            musicPlaylist.categoryLabel,
                          style: GoogleFonts.inter(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Colors.white
                          ),
                        ),
                      ),
                      Container(
                        alignment:Alignment.centerLeft,
                        height:(musicPlaylist.musicPlaylist.length!=0)?MediaQuery.of(context).size.height*0.35:0,
                        child: ListView.builder(
                          itemCount: musicPlaylist.musicPlaylist.length,
                            shrinkWrap: true,
                            scrollDirection: Axis.horizontal,
                            physics: BouncingScrollPhysics(),
                            itemBuilder: (context, index) {
                            final element=musicPlaylist.musicPlaylist[index];
                            return GestureDetector(
                                onTap: (){
                                  print("music tapped index:"+element.index.toString());
                                    context.read<BottomNavProvider>().setPage(2);

                                  context.read<MusicPlayerProvider>().setAudio(musicFiles[element.index]);
                                  context.read<MusicPlayerProvider>().setPage(element.index);
                                  // context.read<SoundProvider>().loadMusic(element, context, element.index);
                                },
                                child: MusicElement(musicFile: element));



                          }),
                      ),
                    ],
                  );




              }),

              SizedBox(height: 100,)






            ],
          ),
        ),
      ),



    );

  }

  List<MusicCategory> searchCategory=[];

  void searchSound(String query){
    print(query);
    searchCategory.clear();

    if(query==""){
      searchCategory=[];
      setState(() {

      });
    }
    else{
      musicCategories.forEach((element) {
        searchCategory.add(MusicCategory(musicPlaylist: [], categoryLabel: element.categoryLabel));
        final elements=element.musicPlaylist.where(
                (element) {
              final soundTitle=element.title.toLowerCase();
              final input=query.toLowerCase();


              return soundTitle.contains(input);
            }


        ).toList();

        searchCategory.last.musicPlaylist=elements;
        setState(() {

        });

      });
      print(searchCategory.first.musicPlaylist.length);
    }




    //
    // final pureSoundsSearch=pureSounds.where((element) {
    //
    //   final soundTitle=element.title.toLowerCase();
    //   final input=query.toLowerCase();
    //
    //
    //   return soundTitle.contains(input);
    // }).toList();
    // final deepFocusSearch=deepFocus.where((element) {
    //
    //   final soundTitle=element.title.toLowerCase();
    //   final input=query.toLowerCase();
    //
    //
    //   return soundTitle.contains(input);
    // }).toList();
    // final natureSoundsSearch=natureSounds.where((element) {
    //
    //   final soundTitle=element.title.toLowerCase();
    //   final input=query.toLowerCase();
    //
    //
    //   return soundTitle.contains(input);
    // }).toList();
    //
    // setState(() {
    //   pureSounds=pureSoundsSearch;
    //   deepFocus=deepFocusSearch;
    //   natureSounds=natureSoundsSearch;
    //
    // });
  }
}
