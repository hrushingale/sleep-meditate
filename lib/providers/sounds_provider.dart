import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sleep/main.dart';
import 'package:sleep/model/MusicFile.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:sleep/providers/bottom_nav_provider.dart';
import 'package:sleep/providers/music_player_provider.dart';
import 'package:sleep/screens/player_screen.dart';



class SoundProvider extends ChangeNotifier{

  bool _isLoading=true;
  bool get isLoading=>_isLoading;


  List<MusicFile> musicFiles=[];


  DatabaseReference databaseReference=FirebaseDatabase.instance.ref();

  Future getFirebasePlaylists(BuildContext context)async{
    musicFiles.clear();
    await databaseReference.get().then((value) async {



      for(var element in value.children){

        for(var element in element.children){
          List<String> urls=[];

          for(var element in element.children){
            urls.add(element.value.toString());

          }

          musicFiles.add(
                MusicFile()
                  ..title=element.key!
                  ..img=urls[0]
                  ..url=urls[1]
            );


        }
      }
    });

    loadData(context);


    print("Music files list:"+musicFiles.toString());
    notifyListeners();


  }

  Future loadData(BuildContext context) async{

      _isLoading=true;


    await Future.wait(musicFiles.map((urlImage) => cacheImage(context,urlImage.img)).toList());


      _isLoading=false;

      notifyListeners();

  }

  Future cacheImage(BuildContext context,String urlImage){

    return precacheImage(CachedNetworkImageProvider(urlImage), context);

  }













  // void loadMusic(MusicFile musicFile,BuildContext context, int index){
  //   context.read<BottomNavProvider>().setPage(2);
  //   musicFileController.add(index);
  //
  // }


}