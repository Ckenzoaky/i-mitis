import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mitis/views/components/styles/style.dart';

const maincolor = Color(0xff107838);
const bgdcolor = Color(0xffFFFFFF);
const columuncolor = Color.fromRGBO(255, 255, 255, 1.0);

class Utilisateur extends StatefulWidget {
  const Utilisateur({super.key});

  @override
  State<Utilisateur> createState() => _UtilisateurState();
}

class _UtilisateurState extends State<Utilisateur> {
  bool isObscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: maincolor,
        title: Text(
          'Profil',
          style: GoogleFonts.nunito(
            color: Color(0xffFFFFFF),
            fontSize: 22.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Center(
            child: SvgPicture.asset(
              AppStyle.backIcon,
              color: Color(0xffFFFFFF),
              height: 50.h,
            ),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.settings, color: Color(0xffFFFFFF), size: 20.h),
            onPressed: () {},
          ),
        ],
      ),
      body: Container(
        //padding: EdgeInsets.fromLTRB(15, 0, 15, 0),
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          //Mise ne place du conteneur pour la photo de profile
          child: ListView(
            children: [
              Center(
                //conteneur photo
                child: Container(
                  height: 165.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: maincolor,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(30.0.r),
                      bottomRight: Radius.circular(30.0.r),
                    ),
                  ),
                  child: Stack(
                    children: [
                      Center(
                        child: Container(
                          width: 130.w,
                          height: 130.h,
                          decoration: BoxDecoration(
                            border: Border.all(
                              width: 4.w,
                              color: Color.fromARGB(192, 218, 250, 231),
                            ),
                            boxShadow: [
                              BoxShadow(
                                spreadRadius: 2,
                                blurRadius: 10,
                                color: Colors.black54,
                              ),
                            ],
                            //appel de la photo de profil
                            shape: BoxShape.circle,
                            image: DecorationImage(
                              fit: BoxFit.cover,
                              image: AssetImage('assets/images/chris.jpg'),
                            ),
                          ),
                        ),
                      ),
                      //Mise en place du modificateur de la photo
                      Positioned(
                        bottom: 20.h,
                        right: 110.h,
                        child: Container(
                          height: 36.h,
                          width: 36.w,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(width: 2, color: bgdcolor),
                            color: maincolor,
                          ),
                          child: GestureDetector(
                            onTap:
                                () => Navigator.pushNamed(
                                  context,
                                  '/MyDiscussionPage',
                                ),
                            child: Icon(Icons.photo_camera, color: bgdcolor),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              //Mise en place des infomations de l'utilisateur
              buildTextField("Votre name", "Chris CkenzoAki", false),
              buildTextField("Email", "ckenzoaki@gmail.com", false),
              buildTextField("Mot de passe", "123456789", true),
              buildTextField("Localisation", "Gabon / Oyem", false),
              buildTextField("Numero", "076 54 90 49", true),
              SizedBox(height: 20.h),
              //Mise en place des boutons annuler te enregistrer
              //conteneur
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  //Bouton annuler
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(horizontal: 30.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20.0.r),
                      ),
                    ),
                    child: Text(
                      'Annuler',
                      style: Theme.of(context).textTheme.titleLarge!.copyWith(
                        fontWeight: FontWeight.w800,
                        fontSize: 20.sp,
                      ),
                    ),
                  ),
                  //separation des deux boutons
                  //Boudon de validation
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: maincolor,
                      padding: EdgeInsets.symmetric(horizontal: 30.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20.0.r),
                      ),
                    ),
                    child: Text(
                      'Valider',
                      style: Theme.of(context).textTheme.titleLarge!.copyWith(
                        fontWeight: FontWeight.w800,
                        fontSize: 20.sp,
                        color: bgdcolor,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

//Mise en place des infomation relative a l'utilisateur.
Widget buildTextField(
  String labelText,
  String placeholder,
  bool isPasswordTextField,
) {
  return Padding(
    padding: const EdgeInsets.all(15),
    child: TextField(
      obscureText: isPasswordTextField ? true : false,
      decoration: InputDecoration(
        suffixIcon:
            isPasswordTextField
                ? IconButton(
                  icon: Icon(Icons.remove_red_eye, color: maincolor),
                  onPressed: () {},
                )
                : null,
        contentPadding: EdgeInsets.only(bottom: 5),
        labelText: labelText,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        hintText: placeholder,
        hintStyle: TextStyle(
          fontSize: 18.sp,
          fontWeight: FontWeight.w700,
          color: Colors.black,
        ),
      ),
    ),
  );
}
