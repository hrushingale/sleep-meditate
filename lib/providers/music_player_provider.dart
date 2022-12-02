

import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:sleep/model/Boxes.dart';
import 'package:sleep/model/MusicFile.dart';

final audioPlayer=AudioPlayer();


class MusicPlayerProvider extends ChangeNotifier{


  // final audioPlayer=AudioPlayer();

  // AudioPlayer get player=>_audioPlayer;
  // bool get isPlaying=>_audioPlayer.playing;



  bool _heartTapped=false;
  bool get heartTapped=>_heartTapped;



  void setHeart(){
    _heartTapped=!_heartTapped;
    notifyListeners();

  }

  void addFavorites(MusicFile musicFile){
    final box=Boxes.getMusicFiles();

    final elements=box.values.where((element) => element.title==musicFile.title);

    if(isPresent(musicFile)){
      final box=Boxes.getMusicFiles();
      final elements=box.values.where((element) => element.title==musicFile.title);

      elements.forEach((element) {element.delete();});

    }
    else{
      if(elements.length!=0){

        print("already present");
      }
      else{
        box.add(musicFile);
      }
    }

    notifyListeners();
  }

  bool isPresent(MusicFile musicFile){
    final box=Boxes.getMusicFiles();
    final elements=box.values.where((element) => element.title==musicFile.title);



    return (elements.length!=0)?true:false;


  }


  int _initial=0;

  int get initial=>_initial;

  Duration position=Duration();
  Duration duration=Duration();

  PageController pageController=PageController(initialPage: 0);


  int page=0;
  void setPage(int value){
    page=value;
    pageController=PageController(initialPage: page);
    notifyListeners();
  }
  void setAudio(MusicFile musicFile){
    // audioPlayer=AudioPlayer();
    audioPlayer.setAudioSource(
        AudioSource.uri(
            Uri.parse(musicFile.url),
            tag: MediaItem(
              title: musicFile.title,
              id: "1",
              artUri: Uri.parse('https://firebasestorage.googleapis.com/v0/b/sleep-app-cf889.appspot.com/o/sleep_art.png?alt=media&token=1e02dee2-07e5-491f-a7d9-3307dfaa2160'),
            )
        ));
    _initial=1;
    audioPlayer.durationStream.listen((event) {
      notifyListeners();
    });


    audioPlayer.positionStream.listen((event) {
      notifyListeners();

    });

    notifyListeners();
  }
  //
  // void setAudioFile(String path){
  //
  //   final file=File(path);
  //   audioPlayer.setAudioSource(AudioSource.uri(
  //       Uri.parse(file.path),
  //
  //
  //       tag: MediaItem(
  //         title: "Title",
  //         id: path,
  //         artUri: Uri.parse('$path'),
  //
  //       )
  //
  //   ));
  //   _initial=1;
  //   audioPlayer.durationStream.listen((event) {
  //     duration=event!;
  //     notifyListeners();
  //   });
  //
  //
  //   audioPlayer.positionStream.listen((event) {
  //     position=event;
  //     if(audioPlayer.position==audioPlayer.duration){
  //       print("clip ended");
  //
  //
  //       // audioPlayer.seek(Duration(seconds: 0));
  //       audioPlayer.stop();
  //
  //
  //     }
  //     notifyListeners();
  //
  //   });
  //
  //
  //   notifyListeners();
  //
  // }
  void pausePlayer(){
    audioPlayer.pause();
    notifyListeners();
  }
  void playPlayer(){
    audioPlayer.play();
    notifyListeners();

  }

  // void play(){
  //   _audioPlayer.play();
  //   notifyListeners();
  // }
  //
  // void pause(){
  //   _audioPlayer.pause();
  //   notifyListeners();
  // }
  //
  // void stop(){
  //   _audioPlayer.stop();
  //   notifyListeners();
  // }
  //
  // void mute(){
  //   _audioPlayer.setVolume(0);
  //   notifyListeners();
  // }
  //
  // void unmute(){
  //   _audioPlayer.setVolume(0.5);
  //   notifyListeners();
  // }
  //
  // void dispose(){
  //   _audioPlayer.dispose();
  //   notifyListeners();
  // }



}