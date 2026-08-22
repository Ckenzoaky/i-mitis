import 'package:flutter/material.dart';

// juste en appelons e.color ou e.image on pourra faire apparaitre des images ou couleur directement.
class Services {
  final String image;
  final Color color;
  final String name;
  Services({required this.image, required this.color, required this.name});
}

//Services List OF DATA
//La liste des images qui seront afficher dans services

List<Services> servicesList = [
  Services(
    image: "assets/icons/doctor-svgrepo-com.svg",
    color: Color.fromARGB(192, 218, 250, 231),
    name: "Docteur",
  ),
  Services(
    image: "assets/icons/clinic-building-svgrepo-com.svg",
    color: Colors.grey[300]!,
    name: "Pharmacies",
  ),
  Services(
    image: "assets/icons/clinic-building-svgrepo-com.svg",
    color: Colors.grey[300]!,
    name: "De garde",
  ),
  Services(
    image: "assets/icons/ambulance-svgrepo-com.svg",
    color: Colors.grey[300]!,
    name: "Urgence",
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
