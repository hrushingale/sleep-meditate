
import 'package:cached_network_image/cached_network_image.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:provider/provider.dart';
import 'package:sleep/main.dart';
import 'package:sleep/model/MusicFile.dart';
import 'package:sleep/providers/bottom_nav_provider.dart';
import 'package:sleep/providers/music_player_provider.dart';
import 'package:sleep/providers/settings_provider.dart';
import 'package:sleep/providers/table_calendar_provider.dart';
import 'package:sleep/providers/time_provider.dart';
import 'package:sleep/screens/JournalScreen.dart';
import 'package:sleep/screens/LoadingScreen.dart';
import 'package:sleep/screens/player_screen.dart';
import 'package:sleep/screens/settings_screen.dart';
import 'package:sleep/screens/sound_screen.dart';
import 'package:sleep/screens/stats_screen.dart';
import 'package:sleep/widgets/custom_floating_button.dart';

import '../model/MusicCategory.dart';


class BottomNav extends StatefulWidget {
  static const route='/bottomnav';
  BottomNav({Key? key}) : super(key: key);

  @override
  State<BottomNav> createState() => _BottomNavState();
}
List<MusicFile> musicFiles=[];
List<MusicCategory> musicCategories=[];
List<String> imgList=[];
List<String> imgURLList=[];
class _BottomNavState extends State<BottomNav> {


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getFirebasePlaylists();

  }

  DatabaseReference databaseReference=FirebaseDatabase.instance.ref();


  int i=0;
  int complete=0;
  // Future getFirebasePlaylists()async{
  //   complete=0;
  //   await databaseReference.get().then((value) async {
  //
  //     musicFiles.clear();
  //
  //
  //
  //     for(var element in value.children){
  //       print(element.key);
  //       await databaseReference.child(element.key.toString()).once().then((value) {
  //         for(var element in value.snapshot.children){
  //           print(element.key);
  //
  //           for(var element in element.children){
  //             print("key:"+element.key.toString()+" value1:"+element.value.toString());
  //
  //             List<String> links=[];
  //
  //
  //             for(var items in element.children){
  //
  //               links.add(items.value.toString());
  //
  //             }
  //
  //
  //
  //             musicFiles.add(MusicFile()
  //               ..index=i
  //               ..img=links[0]
  //               ..url=links[1]
  //               ..title=element.key.toString());
  //
  //             i++;
  //
  //
  //
  //           }
  //         }
  //       });
  //     }
  //   });
  //
  //   print("Music files list:"+musicFiles.toString());
  //
  //
  //
  //
  //
  //
  //
  //   print(musicFiles.last.title);
  //   setState(() {
  //     complete=1;
  //
  //   });
  //
  // }

  Future getFirebasePlaylists()async{

    complete=0;

    await databaseReference.get().then((value) async {



      for(var element in value.children){
        print(element.key);
        musicCategories.add(MusicCategory(musicPlaylist: [], categoryLabel: element.key.toString()));
        await databaseReference.child(element.key.toString()).once().then((value) {
          for(var element in value.snapshot.children){
            print(element.key);

            for(var element in element.children){
              print("key:"+element.key.toString()+" value1:"+element.value.toString());

              List<String> links=[];


              for(var items in element.children){

                links.add(items.value.toString());

              }
              print(links);




                print("last element:"+musicCategories.last.musicPlaylist.toString());
                // imgList.add(links[1]);
                // imgURLList.add(links[2]);

                // musicFiles.add(MusicFile()
                //   ..index=i
                //   ..img=links[0]
                //   ..desc=links[1]
                //   ..original=links[2]
                //   ..url=links[3]
                //   ..title=element.key.toString()
                // );

                musicCategories.last.musicPlaylist.add(
                    MusicFile()
                      ..index=i
                      ..img=links[0]
                      ..desc=links[1]
                      ..original=links[2]
                      ..url=links[3]
                      ..title=element.key.toString()
                );
                i++;

              setState(() {
              });
            }
          }
        });
      }
    });

    print("index:"+i.toString());
    // combinedList();

    musicCategories=musicCategories.reversed.toList();
    int newIndex=0;
    musicCategories.forEach((element) {
      element.musicPlaylist.forEach((element) {
        element.index=newIndex;
        musicFiles.add(element);
        newIndex++;
      });
    });


    print(musicCategories.last.musicPlaylist.last.title);
    loadData(context);
    // loadAllMusicFiles(context);


  }


  bool isLoading=true;
  Future loadData(BuildContext context) async{


    isLoading=true;

    musicCategories.forEach((element) async {
      await Future.wait(element.musicPlaylist.map((urlImage) => cacheImage(context,urlImage.img)).toList());

    });




    isLoading=false;

    setState(() {
      complete=1;

    });

  }

  Future loadAllMusicFiles(BuildContext context) async{


    isLoading=true;

    await Future.wait(musicFiles.map((urlImage) => cacheImage(context,urlImage.img)).toList());





    isLoading=false;

    setState(() {
      complete=1;

    });

  }


  Future cacheImage(BuildContext context,String urlImage){

    return precacheImage(CachedNetworkImageProvider(urlImage), context);

  }

  final screens=[

    const SettingsScreen(),
    JournalScreen(animationStream: animationController.stream),
    PlayerScreen(
      musicList: musicListController.stream,




    ),




    SoundScreen(favStream: musicFileController.stream,),
    StatsScreen(sortOption: statSortController.stream,),


  ];

  @override
  Widget build(BuildContext context) {
    var page=context.watch<BottomNavProvider>().page;



    return Scaffold(
      resizeToAvoidBottomInset: false,

      extendBody: true,
      backgroundColor: HexColor("#191927"),
      body: (complete==1)?Stack(
        alignment: Alignment.bottomCenter,

          children: [
            screens[page],
            CurvedNavigationBar(

              color: HexColor("#474747"),
              backgroundColor: Colors.transparent,
              buttonBackgroundColor: HexColor("#D16835"),
              animationCurve: Curves.easeInOut,
              animationDuration: Duration(milliseconds: 300),
              index: page,
              height: 60,
              items: [
                bottomNavElement("images/bottom_nav/settings.svg", "Settings" ),
                bottomNavElement("images/bottom_nav/journal.svg", "Journal" ),
                bottomNavElement("images/bottom_nav/sleep.svg", "Sleep" ),
                bottomNavElement("images/bottom_nav/sounds.svg", "Sounds" ),
                bottomNavElement("images/bottom_nav/stats.svg", "Stats" )


              ],
              onTap: (value){
                context.read<BottomNavProvider>().setPage(value);
                if(value==1){
                  context.read<TableCalendarProvider>().setDate(DateTime.now());

                }
                if(value==2){

                  context.read<MusicPlayerProvider>().setAudio(musicFiles[0]);
                  context.read<MusicPlayerProvider>().setPage(0);

                }
              },

            )
          ],
          ):LoadingScreen(),



    );
  }

  Widget bottomNavElement(String icon, String label)=>Column(
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      SvgPicture.asset(
        icon,


        color: HexColor("#DADADA"),
      ),
      Text(label,

        style: GoogleFonts.inter(

            fontWeight: FontWeight.bold,
            color: HexColor("#DADADA"),
            fontSize: 6.74

        ),
        textAlign: TextAlign.center,

      )
    ],
  );
}
