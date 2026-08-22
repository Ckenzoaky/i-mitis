import 'package:flutter/material.dart';

// juste en appelons e.color ou e.image on pourra faire apparaitre des images ou couleur directement.
class PharmacyServices {
  final String image;
  final Color color;
  final String name;
  PharmacyServices({
    required this.image, 
    required this.color,
    required this.name,
    });
}

//Services List OF DATA
//La liste des images qui seront afficher dans services

List<PharmacyServices> pharmacyservicesList = [
  PharmacyServices(
    image: "assets/icons/nurse-svgrepo-com.svg",
    color:   Color.fromARGB(192, 218, 250, 231),
    name: "Aide Online"
  ),
  PharmacyServices(
    image: "assets/icons/location-svgrepo-com.svg",
    color: Color.fromARGB(192, 218, 250, 231),
    name: "Localisation"
  ),
  PharmacyServices(
    image: "assets/icons/folder-svgrepo-com.svg",
    color: Color.fromARGB(192, 218, 250, 231),
    name: "Conseils"
  ),
  PharmacyServices(
    image: "assets/icons/wheelchair-svgrepo-com.svg",
    color: Color.fromARGB(192, 218, 250, 231),
    name: "Charge"
  ),
];

// Les rendez-vous a venir
//la liste des element de disponibilites des medecins

class Appointments {
  final String date;
  //final String time;
  final String title;
  final String subtitle;
  final Color color;

  Appointments({
    required this.color,
    required this.date,
    //required this.time,
    required this.title,
    required this.subtitle,
  });
}

// Liste du planning des medecins

List<Appointments> upcomingAppointmentsList = [
  Appointments(
    date: "12\ntue",
    // time: DateFormat('hh:mm a').format(DateTime.now()),
    title: "Dr. Min Akhter",
    subtitle: "Depression",
    color: const Color(0xff1C6BA4),
  ),
  Appointments(
    date: "12\ntue",
    //time: DateFormat('hh:mm a').format(DateTime.now()),
    title: "Dr. Min Akhter",
    subtitle: "Depression",
    color: const Color(0xff1C6BA4),
  ),
];
