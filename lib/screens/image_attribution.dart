import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:sleep/providers/settings_provider.dart';
import 'package:sleep/screens/bottom_nav.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'package:provider/provider.dart';

class ImageAttribution extends StatelessWidget {
  const ImageAttribution({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HexColor("#191927"),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Text("Image attribution",
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: HexColor("#DADADA")
                ),




                ),
              ),
              ListView.builder(
                itemCount: musicFiles.length,

                shrinkWrap: true,
                physics: BouncingScrollPhysics(),


                  itemBuilder: (context,index){
                  final img=musicFiles[index];
                  return Padding(
                    padding: const EdgeInsets.only(top: 10,bottom: 10),
                    child: ListTile(
                      leading: Container(
                        width: 60,
                          height: 60,
                          child: ClipRRect(

                              borderRadius: BorderRadius.circular(10),
                              child: CachedNetworkImage(

                                imageUrl: img.img,
                              fit: BoxFit.cover,))),
                      title: RichText(

                        text: TextSpan(

                          children: [
                            TextSpan(
                              recognizer: TapGestureRecognizer()..onTap=(){
                                print(img.original);
                                context.read<SettingsProvider>().launchInBrowser(Uri.parse(img.original));

                              },
                              text: img.title,
                              style: GoogleFonts.inter(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                decoration: TextDecoration.underline,




                              ),

                            ),
                            TextSpan(

                              text: " -"+img.desc,
                              style: GoogleFonts.inter(
                                fontWeight: FontWeight.w500,
                                fontSize: 12,
                                color: Colors.white,
                                decoration: TextDecoration.none,
                              )
                            )


                          ]

                      ),




                      )





                    ),
                  );

              })


            ],
          ),
        ),
      ),
    );
  }
}
