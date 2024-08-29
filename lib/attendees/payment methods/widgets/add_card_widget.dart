// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/attendees/organiser/model/organiser_model.dart';
import 'package:spoto/attendees/organiser/screens/organiser_page.dart';
import 'package:spoto/utils/theme.dart';

class AddCardWidget extends StatelessWidget {
  final String image;
  final String title;
 final bool first;
 final bool  last;
  const AddCardWidget({
    super.key,
    required this.image,
    required this.title,
    required this.first,
    required this.last,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 66.h,
      width: 361.w,
      decoration:   BoxDecoration(
        color: const Color.fromRGBO(22, 22, 22, 1),
        borderRadius: BorderRadius.vertical(top:first ==true ?  Radius.circular(10.r) :Radius.circular(0.r) 
        ,
        bottom: last ==true ?  Radius.circular(10.r) :Radius.circular(0.r)) 
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              height:38.h ,
              width: 66.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(4.r)),
                border: Border.all(width: 1.w,color: const Color.fromRGBO(208,208, 208, 1))
              ),
              child: Image.network(image,fit: BoxFit.cover,)),
        
              
                  Text(title,style: CustomTheme.theme.textTheme.headlineLarge,),
              
              TextButton(onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context){
                  return  OrganiserPage(organiserModel: OrganiserModel(events: 30,image: 'https://s3-alpha-sig.figma.com/img/d0e9/da8b/c5555d6c6b9a8275190501a43012c85c?Expires=1725235200&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=dwjAT9Qb-Rp0TrcmoE1XZmwyO5ADqqD-b62rji2X11l6N0SOYC9akUjZuVoCjQn9UFrFRCrlkoM0iU62QaBkM1YNMBi7zaToLXCOL87~dWhWiSQWKzqELa055aepWRWKUEf1xlHvAa4mEj67vMUR3bwUbWMTTAVHlN-lbpMZvcpkdD7ED8uofLJxiz6xdlUMEl7x9IQKzc~DyvEmwLOzlNpGxlG9-oyNoDR0LN16aAjhgDTYPFQ5eBQufXOAk-62lYd7DZaOBWKbIVenEmOKKhtn2DUA0OgOZ~wC418H6VuKwQckd0LaB7qznKt3hp34Lh~itmA7muJDhacSu6nDnA__',name: 'ICLUB NYC',followers: 2,ratings: 4.9,socialLinks: [
            './assets/auth/icons8-apple-music-48.png','./assets/auth/icons8-facebook-48.png',
            './assets/auth/icons8-instagram-48.png','./assets/auth/icons8-spotify-48.png'
          ]));
                }));
              }, child: Text("ADD",style: CustomTheme.theme.textTheme.titleLarge!.copyWith(
                color: const Color.fromRGBO(250,35,59,1)
              ),),)
          ],
        ),
      ),
    );
  }
}
