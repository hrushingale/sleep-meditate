import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:sleep/main.dart';
import 'package:sleep/model/MusicFile.dart';
import 'package:provider/provider.dart';
import 'package:sleep/providers/music_player_provider.dart';
import 'package:sleep/providers/sounds_provider.dart';
import 'package:sleep/screens/LoadingScreen.dart';
import 'package:sleep/screens/sound_screen.dart';

class MusicElement extends StatelessWidget {



  MusicFile musicFile;


  MusicElement({Key? key,required this.musicFile}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.only(left: 20.0),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.topRight,
            children:[
              CachedNetworkImage(


                imageUrl: musicFile.img,
                imageBuilder: (context, imageProvider) {
                  return Container(
                    width: MediaQuery.of(context).size.width*0.35,
                    height: MediaQuery.of(context).size.height*0.25,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        image: DecorationImage(
                            image: imageProvider,
                            fit: BoxFit.cover
                        )
                    ),
                  );
                },
                // placeholder: (context,url)=>LoadingScreen(),
              ),
              IconButton(

                  onPressed: (){
                    context.read<MusicPlayerProvider>().addFavorites(musicFile);
                    musicFileController.add(1);



                  },
                  icon: (context.read<MusicPlayerProvider>().isPresent(musicFile))?const Icon(
                    Icons.favorite_rounded,
                    color: Colors.red,

                  ):Icon(
                    Icons.favorite_border_rounded,
                    color: HexColor("#D16835"),

                  )

              ),
            ] ,
          ),

          SizedBox(height: 10,),
          Container(
            width: 100,
            child: Text(
              musicFile.title,
              style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.white
              ),
              textAlign: TextAlign.center,
            ),
          ),

        ],
      ),
    );
  }
}
