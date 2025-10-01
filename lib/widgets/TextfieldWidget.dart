import 'package:flutter/material.dart';
import 'package:flutter_after_sm/Consts/ImageConst.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

import '../Consts/ColorConst.dart';

class TextfieldWidget extends StatefulWidget {
  final String txthint;
  final String? emptyText;
  final bool isPassword;
  final bool isPhone;
  // final String? icon;
  final String txt; 
  final TextEditingController? controller;
  final Function(String)? onchanged;



  const TextfieldWidget({
    super.key,
    required this.txthint,
    this.isPassword = false,
    // this.icon,
    required this.txt,
    this.controller,
    this.emptyText, 
    this.onchanged, 
    this.isPhone=false,
 
    
  });

  

  @override
  State<TextfieldWidget> createState() => _TextfieldWidgetState();
}

class _TextfieldWidgetState extends State<TextfieldWidget> {
  late bool obscureTextState;

  @override
  void initState() {
    super.initState();

    obscureTextState = widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.only(bottom: 0),
        child: Container(
          margin: EdgeInsets.only(top:0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(4),
                child: Text(widget.txt,
                  style: TextStyle(
                    color: AppColors.black,
                    fontWeight: FontWeight.w500,
                    fontSize: 11,
                    
                  ),
                  
                  ),
              ),
          
          
              Container(
                margin: EdgeInsets.only(bottom:4),
                height:widget.isPhone ? 60 : 40,
                width: double.infinity,
                child: widget.isPhone
              ? IntlPhoneField(
                  controller: widget.controller,
                  initialCountryCode: 'UK', 
                  showDropdownIcon: true,
                  onChanged: (phone) {
                    if (widget.onchanged != null) widget.onchanged!(phone.completeNumber);
                  },
                  style: TextStyle(fontSize: 12,color: AppColors.black),
                  dropdownIcon: Icon(Icons.arrow_drop_down, size: 16),
                  dropdownTextStyle: TextStyle(fontSize: 12),
                  decoration: InputDecoration(
                    hintText: widget.txthint,
                    hintStyle: TextStyle(color: AppColors.brownRosy,fontSize: 12),
                    errorStyle: TextStyle(fontSize: 10, color: Colors.red,),
                    filled: true,
                    fillColor: AppColors.beige,
                    border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: AppColors.salmon),
                    ),
                  ),
                )
             
               : TextFormField(
                onChanged: widget.onchanged,
                controller: widget.controller,
                obscuringCharacter: '*',
                obscureText: obscureTextState,
                // maxLength: ,
                 style: 
                 TextStyle(fontSize: 12,
                 color:  Colors.black87,
                 fontWeight: FontWeight.w500),
                 validator: (value) {
                if (value!.isEmpty) {
                return "${widget.emptyText}";
                }
                 },
                 decoration: InputDecoration(
                
                 hintText: widget.txthint,
                 hintStyle: TextStyle(color:AppColors.brownRosy,fontWeight: FontWeight.bold,),
                 filled: true,
                 fillColor:  AppColors.beige,

                 suffixIcon: widget.isPassword
                  ? Padding(
                      padding: const EdgeInsets.all(4),
                      child: IconButton(
                        onPressed: (){
                          setState(() {
                           obscureTextState = !obscureTextState;
                          });
                        }
                        ,
                         icon: Icon(
                         obscureTextState
                          ? Icons.visibility_off
                        : Icons.visibility,
                         color: AppColors.brownRosy,
                          size: 24,
                        ),),
                      
                  
                      
                    )
                  : null,

                  
                  errorStyle: const TextStyle(
                    fontSize: 8,
                    height: 0.3,  
                    color: Colors.red,
                  ),
                        
                 border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  
                 ),
                
                 enabledBorder: OutlineInputBorder(
                   borderRadius: BorderRadius.circular(30),
                   borderSide: BorderSide(color: AppColors.beige,),
                 ),
                 
                 focusedBorder: OutlineInputBorder(
                   borderRadius: BorderRadius.circular(30),
                   borderSide: BorderSide(color: AppColors.beige, width: 1),
                 ),

                errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide(color: Colors.red, width: 1.5)),

                focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide(color: Colors.red, width: 1.5)),
                     ),
                    ),
              ),
            ],
          ),
        ),

     
    );
  }
}



//class _TextfieldWidgetState extends State<TextfieldWidget> {
//   late bool obscureTextState;

//   @override
//   void initState() {
//     super.initState();
//     obscureTextState = widget.isPassword;
//   }

//   InputDecoration get inputDecoration => InputDecoration(
//         hintText: widget.txthint,
//         hintStyle: TextStyle(color: AppColors.brownRosy, fontSize: 12),
//         errorStyle: TextStyle(fontSize: 10, color: Colors.red),
//         filled: true,
//         fillColor: AppColors.beige,
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(30),
//           borderSide: BorderSide(color: AppColors.salmon, width: 1),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(30),
//           borderSide: BorderSide(color: AppColors.salmon, width: 1.5),
//         ),
//         errorBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(30),
//           borderSide: BorderSide(color: Colors.red, width: 1),
//         ),
//         focusedErrorBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(30),
//           borderSide: BorderSide(color: Colors.red, width: 1.5),
//         ),
//         suffixIcon: widget.isPassword
//             ? Padding(
//                 padding: const EdgeInsets.all(4),
//                 child: IconButton(
//                   onPressed: () {
//                     setState(() {
//                       obscureTextState = !obscureTextState;
//                     });
//                   },
//                   icon: Icon(
//                     obscureTextState ? Icons.visibility_off : Icons.visibility,
//                     color: AppColors.brownRosy,
//                     size: 24,
//                   ),
//                 ),
//               )
//             : null,
//       );

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.only(bottom: 4),
//       height: widget.isPhone ? 60 : 40,
//       child: widget.isPhone
//           ? IntlPhoneField(
//               controller: widget.controller,
//               initialCountryCode: 'UK',
//               showDropdownIcon: true,
//               onChanged: (phone) {
//                 if (widget.onchanged != null)
//                   widget.onchanged!(phone.completeNumber);
//               },
//               style: TextStyle(fontSize: 12, color: AppColors.brownRosy),
//               dropdownIcon: Icon(Icons.arrow_drop_down, size: 16),
//               dropdownTextStyle: TextStyle(fontSize: 12),
//               decoration: inputDecoration,
//             )
//           : TextFormField(
//               onChanged: widget.onchanged,
//               controller: widget.controller,
//               obscureText: obscureTextState,
//               obscuringCharacter: '*',
//               style: TextStyle(
//                   fontSize: 12, color: Colors.black87, fontWeight: FontWeight.w500),
//               validator: (value) {
//                 if (value!.isEmpty) return "${widget.emptyText}";
//               },
//               decoration: inputDecoration,
//             ),
//     );
//   }
// }


