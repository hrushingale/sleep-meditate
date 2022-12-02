import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:numberpicker/numberpicker.dart';
import 'package:provider/provider.dart';
import 'package:sleep/model/MusicFile.dart';
import 'package:sleep/providers/music_player_provider.dart';
import 'package:sleep/providers/sounds_provider.dart';
import 'package:sleep/screens/LoadingScreen.dart';
import 'package:sleep/widgets/player_timer.dart';

import '../providers/bottom_nav_provider.dart';
import 'bottom_nav.dart';

class PlayerScreen extends StatefulWidget {
  // MusicFile musicFile;
  Stream<List<MusicFile>> musicList;
  // Stream<int> musicIndex;
  PlayerScreen({Key? key,required this.musicList}) : super(key: key);


  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> with WidgetsBindingObserver{
  int index=0;
  // List<MusicFile> musicFiles=[];
  Duration position=Duration();
  Duration duration=Duration();
  @override
  void initState() {
    // TODO: implement initState

    print("player screen:"+musicFiles.toString());

    // widget.musicList.listen((event) {
    //   print("list sent here:"+event.toString());
    // });

    // getFirebasePlaylists();
    // widget.musicIndex.listen((event) {
    //   print("music index tapped stream:"+event.toString());
    //   getFirebasePlaylists(event);
    // });


    super.initState();
    WidgetsBinding.instance.addObserver(this);

  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // TODO: implement didChangeAppLifecycleState
    super.didChangeAppLifecycleState(state);

    if(state==AppLifecycleState.inactive){
      print("inactive");
    }
    if(state==AppLifecycleState.detached){
      print("detached");
      audioPlayer.dispose();

    }
    if(state==AppLifecycleState.resumed){
      print("resumed");

    }
    if(state==AppLifecycleState.paused){
      print("paused");

    }
  }



  // void setIndex(int value){
  //   // setState(() {
  //     index=value;
  //   // });
  //   print("index is:"+index.toString());
  //     getFirebasePlaylists();
  //
  // }



  // DatabaseReference databaseReference=FirebaseDatabase.instance.ref();
  //
  // int i=0;
  // int complete=0;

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
  //               musicFiles.add(MusicFile()
  //               ..index=i
  //                 ..img=links[0]
  //                 ..url=links[1]
  //                 ..title=element.key.toString());
  //
  //               i++;
  //
  //
  //
  //           }
  //         }
  //       });
  //     }
  //   });
  //
  //     print("Music files list:"+musicFiles.toString());
  //
  //     context.read<MusicPlayerProvider>().setAudio(musicFiles[0]);
  //     context.read<MusicPlayerProvider>().setPage(0);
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

  bool loaded=false;


  //
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    audioPlayer.stop();
  }


  @override
  Widget build(BuildContext context) {

    var heartTapped=context.watch<MusicPlayerProvider>().heartTapped;
    var page=context.watch<BottomNavProvider>().page;
    final pageController=context.watch<MusicPlayerProvider>().pageController;
    // final musicFiles=context.watch<SoundProvider>().musicFiles;

    // print(musicFiles);



    return Scaffold(
      body: PageView.builder(
          onPageChanged: (index){
            print("page:"+pageController.page.toString());
            context.read<MusicPlayerProvider>().setPage(index);
            context.read<MusicPlayerProvider>().setAudio(musicFiles[index]);


          },
          controller: pageController,

          itemCount: musicFiles.length,


          itemBuilder: (context, index) {

            final element=musicFiles[index];

            return CachedNetworkImage(
              imageUrl: element.img,
              fit: BoxFit.contain,
              imageBuilder: ((context, imageProvider) {
                return Stack(
                  alignment: Alignment.bottomCenter,

                  children: [
                    Container(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height,
                    child: Image(image: imageProvider,fit: BoxFit.cover,)),
                    Positioned(
                      bottom: MediaQuery.of(context).size.height*0.2,
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Column(
                              children: [
                                Container(
                                  height: 42,
                                  width: 42,
                                  decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: HexColor("#4F4F4F")
                                  ),
                                  child: IconButton(
                                      onPressed: (){
                                        if(audioPlayer.volume==0){

                                          audioPlayer.setVolume(0.5);
                                        }
                                        else{
                                          audioPlayer.setVolume(0);
                                        }
                                      },
                                      icon:
                                      Icon(
                                        (audioPlayer.volume==0)?Icons.volume_off:Icons.volume_up_rounded,
                                        color: HexColor("#D16835"),
                                      )

                                  ),
                                ),
                                const SizedBox(height: 10,),
                                Container(
                                  width: 45,
                                  height: 14,
                                  decoration: BoxDecoration(
                                      color: HexColor("#4F4F4F"),
                                      borderRadius: BorderRadius.circular(5)

                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    (audioPlayer.volume==0)?"Unmute":"Mute",
                                    style: GoogleFonts.inter(

                                        color: HexColor("#C0C0C0"),
                                        fontSize: 10,
                                        fontWeight: FontWeight.w600
                                    ),
                                  ),
                                )
                              ],
                            ),
                            SizedBox(width: 20,),
                            Column(

                              children: [
                                Container(
                                  width: 76,
                                  height: 76,
                                  decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: HexColor("#D16835")

                                  ),
                                  child: IconButton(
                                    onPressed: (){


                                      if (audioPlayer.playing) {
                                        audioPlayer.stop();
                                      } else {
                                        audioPlayer.play();
                                      }





                                      print(audioPlayer.playing);


                                    },
                                    icon: Icon(
                                      audioPlayer.playing?Icons.pause:Icons.play_arrow_rounded,
                                      color: HexColor("#DADADA"),
                                      size: 36,

                                    ),
                                  ),
                                ),
                                SizedBox(height: 10,),

                                Container(
                                  width: 42,
                                  height: 14,
                                  decoration: BoxDecoration(
                                      color: HexColor("#4F4F4F"),
                                      borderRadius: BorderRadius.circular(5)

                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    audioPlayer.playing?"Pause":"Play",
                                    style: GoogleFonts.inter(

                                        color: HexColor("#C0C0C0"),
                                        fontSize: 10,
                                        fontWeight: FontWeight.w600
                                    ),
                                  ),
                                )
                              ],
                            ),
                            const SizedBox(width: 20,),
                            Column(

                                children: [
                                  Container(
                                      height: 42,
                                      width: 42,
                                      decoration: BoxDecoration(

                                          color: HexColor("#4F4F4F"),
                                          shape: BoxShape.circle

                                      ),
                                      child: IconButton(
                                          onPressed: (){
                                            audioPlayer.stop();




                                            showDialog(
                                                context: context,
                                                builder: (context)=>

                                                    PlayerTimer(audioPlayer: audioPlayer)

                                            );






                                          },
                                          icon:SvgPicture.asset("images/playerscreen/clock.svg",color: HexColor("#D16835"),width: 20,height: 20,))

                                  ),
                                  SizedBox(height: 10,),

                                  Container(
                                    width: 42,
                                    height: 14,
                                    decoration: BoxDecoration(
                                        color: HexColor("#4F4F4F"),
                                        borderRadius: BorderRadius.circular(5)

                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      "Timer",
                                      style: GoogleFonts.inter(
                                          color: HexColor("#C0C0C0"),
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600
                                      ),
                                    ),
                                  )])


                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: MediaQuery.of(context).size.height*0.82,
                      child: Container(
                        width: MediaQuery.of(context).size.width,
                        padding: EdgeInsets.all(20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              children: [

                                IconButton(

                                    onPressed: (){
                                      // context.read<PlayerProvider>().setFav(musicFile,taskText);
                                      context.read<MusicPlayerProvider>().addFavorites(element);


                                    },
                                    icon: Container(
                                      width: 40,
                                      height: 40,
                                      alignment: Alignment.center,

                                      decoration: BoxDecoration(
                                          color: HexColor("#4F4F4F"),
                                          shape: BoxShape.circle
                                      ),
                                      child: (context.read<MusicPlayerProvider>().isPresent(element))?Center(
                                        child: const Icon(
                                          Icons.favorite_rounded,
                                          color: Colors.red,

                                        ),
                                      ):Center(
                                        child: Icon(
                                          Icons.favorite_border_rounded,
                                          color: HexColor("#D16835"),

                                        ),
                                      ),
                                    )

                                ),
                              ],
                            )





                          ],
                        ),
                      ),
                    ),

                  ],
                );
              }),


              placeholder: (context, url) {
                return LoadingScreen();
              },

            );




          }),
    );




  }
}
