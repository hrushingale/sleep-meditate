//
//
// import 'dart:async';
//
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:firebase_database/firebase_database.dart';
// import 'package:flutter/material.dart';
// import 'package:hexcolor/hexcolor.dart';
// import 'package:hive/hive.dart';
// import 'package:hive_flutter/hive_flutter.dart';
// import 'package:provider/provider.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:sleep/model/MusicCategory.dart';
// import 'package:sleep/model/MusicFile.dart';
// import 'package:sleep/providers/sounds_provider.dart';
// import 'package:sleep/screens/LoadingScreen.dart';
// import 'package:sleep/screens/player_screen.dart';
//
// import '../model/Boxes.dart';
// import '../providers/sounds_provider.dart';
// import '../widgets/music_element.dart';
//
//
//
// class SoundScreen extends StatefulWidget {
//
//
//
//   SoundScreen({Key? key}) : super(key: key);
//
//   @override
//   State<SoundScreen> createState() => _SoundScreenState();
// }
//
// class _SoundScreenState extends State<SoundScreen> {
//
//   List<MusicCategory> musicFiles=[];
//   bool isLoading=false;
//
//
//   DatabaseReference databaseReference=FirebaseDatabase.instance.ref();
//
//   // Future getFirebasePlaylists()async{
//   //   musicFiles.clear();
//   //   await databaseReference.get().then((value) async {
//   //
//   //
//   //
//   //     for(var element in value.children){
//   //
//   //       for(var element in element.children){
//   //         List<String> urls=[];
//   //
//   //         for(var element in element.children){
//   //           urls.add(element.value.toString());
//   //
//   //         }
//   //
//   //         musicFiles.add(
//   //             MusicFile()
//   //               ..title=element.key!
//   //               ..img=urls[0]
//   //               ..url=urls[1]
//   //         );
//   //
//   //
//   //       }
//   //     }
//   //   });
//   //   setState(() {
//   //
//   //   });
//   //
//   //   loadData(context);
//   //
//   //
//   //   print("Music files list:"+musicFiles.toString());
//   //
//   //
//   // }
//
//   Future getFirebasePlaylists()async{
//     int i=0;
//     await databaseReference.get().then((value) async {
//
//
//
//       for(var element in value.children){
//         print(element.key);
//         musicFiles.add(MusicCategory(musicPlaylist: [], categoryLabel: element.key.toString()));
//         await databaseReference.child(element.key.toString()).once().then((value) {
//           for(var element in value.snapshot.children){
//             print(element.key);
//
//             for(var element in element.children){
//               print("key:"+element.key.toString()+" value1:"+element.value.toString());
//
//               List<String> links=[];
//
//
//               for(var items in element.children){
//
//                 links.add(items.value.toString());
//
//               }
//
//
//
//               setState(() {
//                 i++;
//
//                 musicFiles.last.musicPlaylist.add(
//                     MusicFile()
//                       ..img=links[0]
//                       ..url=links[1]
//                       ..title=element.key.toString()
//                       );
//
//
//               });
//             }
//           }
//         });
//       }
//     });
//     print(musicFiles.last.musicPlaylist.last.title);
//     // loadData(context);
//
//   }
//
//   // Future loadData(BuildContext context) async{
//   //
//   //
//   //   isLoading=true;
//   //
//   //
//   //   await Future.wait(musicFiles.map((urlImage) => cacheImage(context,urlImage.musicPlaylist.img)).toList());
//   //
//   //
//   //   isLoading=false;
//   //
//   //   setState(() {
//   //
//   //   });
//   //
//   // }
//
//   Future cacheImage(BuildContext context,String urlImage){
//
//     return precacheImage(CachedNetworkImageProvider(urlImage), context);
//
//   }
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     getFirebasePlaylists();
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//
//
//     return Scaffold(
//       backgroundColor: HexColor("#191927"),
//       body: (isLoading)?LoadingScreen():SafeArea(
//         child: SingleChildScrollView(
//           physics: const BouncingScrollPhysics(),
//
//           child:Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.all(20.0),
//                     child: Text(
//                         "Sounds",
//                         style: GoogleFonts.rubik(
//                             fontSize: 20,
//                             fontWeight: FontWeight.w500,
//                             color: Colors.white
//                         )
//
//                     ),
//                   ),
//                   IconButton(onPressed: (){}, icon: Icon(Icons.search,color: Colors.white,))
//
//
//                 ],
//               ),
//           Padding(
//             padding: const EdgeInsets.all(20.0),
//             child: Text("Liked by you",
//             style: GoogleFonts.inter(
//               fontWeight: FontWeight.bold,
//               fontSize: 16,
//               color: Colors.white
//
//
//             ),),
//           ),
//           ValueListenableBuilder<Box<MusicFile>>(
//           valueListenable: Boxes.getMusicFiles().listenable(),
//           builder: (context,box,_){
//
//             final music=box.values.toList().cast<MusicFile>();
//
//             return (music.isNotEmpty)?Container(
//               height: 200,
//               child: ListView.builder(
//                 itemCount: music.length,
//                 physics: BouncingScrollPhysics(),
//                   scrollDirection: Axis.horizontal,
//                   shrinkWrap: true,
//
//
//                   itemBuilder: (context, index) => Padding(
//                     padding: const EdgeInsets.only(left: 10,right: 10),
//                     child: MusicElement(musicFile: music[index]),
//                   )
//               ),
//             ):Container();
//
//
//
//           }),
//               Padding(
//                 padding: const EdgeInsets.all(20.0),
//                 child: Text("Sounds",
//                   style: GoogleFonts.inter(
//                       fontWeight: FontWeight.bold,
//                       fontSize: 16,
//                       color: Colors.white
//
//
//                   ),),
//               ),
//
//               GridView.builder(
//                   itemCount: musicFiles.length,
//                   shrinkWrap: true,
//                   physics: const BouncingScrollPhysics(),
//                   itemBuilder: (context,index){
//                     final music=musicFiles[index];
//                     return GestureDetector(
//                       onTap: (){
//                         context.read<SoundProvider>().loadMusic(music, context, index);
//                       },
//                         child: MusicElement(musicFile: music));
//
//                   }, gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 2,
//                 childAspectRatio: 1,
//                 mainAxisSpacing: MediaQuery.of(context).size.height*0.08
//               ),
//
//
//               )
//
//
//
//
//             ],
//           ),
//         ),
//       ),
//
//
//
//     );
//   }
// }
