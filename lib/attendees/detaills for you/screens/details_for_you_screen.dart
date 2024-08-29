import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spoto/coupons_screen.dart';
import 'package:spoto/utils/theme.dart';

class DetailsForYouScreen extends StatefulWidget {
  const DetailsForYouScreen({super.key});

  @override
  State<DetailsForYouScreen> createState() => _DetailsForYouScreenState();
}

class _DetailsForYouScreenState extends State<DetailsForYouScreen> {
  final TextEditingController phoneController = TextEditingController();
  Country selectedCountry = Country(
    phoneCode: "91",
    countryCode: "IN",
    e164Sc: 0,
    geographic: true,
    level: 1,
    name: "India",
    example: "India",
    displayName: "India",
    displayNameNoCountryCode: "IN",
    e164Key: "",
  );
  @override
  Widget build(BuildContext context) {
    final GlobalKey key = GlobalKey<FormState>();
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text("Personal Details",style: CustomTheme.theme.textTheme.displayMedium!.copyWith(fontSize: 18.sp),),
        centerTitle: true,
        leading: SizedBox(
          height: 30.h,
          width: 36.w,
          child: IconButton(
            onPressed: () {},
            icon: const Icon(Icons.arrow_left),
          ),
        ),),
        body: Center(
          child: Column(
            
            children: [
              SizedBox(height: 20.h,),
              Form(
                key: key,
                child: Column(
               
                  children: [
                    Container(
                      height: 56.h,
                      width: 345.w,
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      decoration:  BoxDecoration(
                        color: const Color.fromRGBO(55, 55,55,1),
                        borderRadius: BorderRadius.all(Radius.circular(10.r))
                      ),
                      child: TextFormField(
                        style: CustomTheme.theme.textTheme.displayMedium,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Name',
                          hintStyle: CustomTheme.theme.textTheme.displayMedium
                        ),
                      ),
                    ),
                    SizedBox(height: 10.h,),
                     Container(
                      height: 56.h,
                      width: 345.w,
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      decoration:  BoxDecoration(
                        color: const Color.fromRGBO(55, 55,55,1),
                        borderRadius: BorderRadius.all(Radius.circular(10.r))
                      ),
                      child: TextFormField(
                        style: CustomTheme.theme.textTheme.displayMedium,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Email',
                          hintStyle: CustomTheme.theme.textTheme.displayMedium
                        ),
                      ),
                    ),
                     SizedBox(height: 10.h,),
                     Container(
                      height: 56.h,
                      width: 345.w,
                      decoration:  BoxDecoration(
                        color: const Color.fromRGBO(55, 55,55,1),
                        borderRadius: BorderRadius.all(Radius.circular(10.r))
                      ),
                      child:  TextField(
                        controller: phoneController,
                        keyboardType: TextInputType.number,
                        style:
                            CustomTheme.theme.textTheme.headlineLarge?.copyWith(
                          color: const Color(0xFFFFFFFF),
                        ),
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: ' Enter mobile number',
                          hintStyle:
                              CustomTheme.theme.textTheme.displayMedium?.copyWith(
                            color: const Color(0xFFF7F7F7).withOpacity(0.8),
                          ),
                          prefixIcon: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8.w),
                                child: InkWell(
                                  onTap: () {
                                    showCountryPicker(
                                        context: context,
                                        countryListTheme:
                                            const CountryListThemeData(
                                          bottomSheetHeight: 550,
                                        ),
                                        onSelect: (value) {
                                          setState(() {
                                            selectedCountry = value;
                                          });
                                        });
                                  },
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(vertical: 4.h),
                                    child: Container(
                                      decoration: BoxDecoration(
                                          color: const Color(0xFF4C4C4C),
                                          borderRadius:
                                              BorderRadius.circular(6.r)),
                                      width: 70.w,
                                      child: Center(
                                        child: Padding(
                                          padding: EdgeInsets.symmetric(
                                              vertical: 10.h),
                                          child: Text(
                                            "${selectedCountry.flagEmoji}  +${selectedCountry.phoneCode}",
                                            style: CustomTheme
                                                .theme.textTheme.displaySmall
                                                ?.copyWith(),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 10.w, vertical: 18.h),
                          enabledBorder: OutlineInputBorder(
                            borderSide:
                                const BorderSide(color: Color(0xff373737)),
                            borderRadius: BorderRadius.circular(4.r),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide:
                                const BorderSide(color: Color(0xFF373737)),
                            borderRadius: BorderRadius.circular(4.r),
                          ),
                        ),
                      ),
                    ),
                  ],
                )),
                SizedBox(height: 40.h,),
                Container(
                    height: 56.h,
                  width: 345.w,
                  decoration:  BoxDecoration(
                    color: const Color.fromRGBO(166, 122,235,1),
                    borderRadius: BorderRadius.all(Radius.circular(10.r)),
          
                  ),
                  child: ElevatedButton(onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context){
                      return const CouponsScreen();
                    }));
                  }, child:  Text("Continue",style: CustomTheme.theme.textTheme.displayLarge,)),
          
            
                ),
                
            ],
          ),
        ),
    );
  }
}