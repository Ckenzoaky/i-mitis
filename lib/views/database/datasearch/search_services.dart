import 'package:flutter/material.dart';

// juste en appelons e.color ou e.image on pourra faire apparaitre des images ou couleur directement.
class SearchServices {
  final String image;
  final Color color;
  final String name;
  SearchServices({
    required this.image, 
    required this.color,
    required this.name,
    });
}

//Services List OF DATA
//La liste des images qui seront afficher dans services

List<SearchServices> searchservicesList = [
  SearchServices(
    image: "assets/icons/medicine-chest-svgrepo-com.svg",
    color: Color.fromARGB(192, 218, 250, 231),
    name: 'Comprimes'
  ),
  SearchServices(
    image: "assets/icons/capsule-svgrepo-com.svg",
    color: Color.fromARGB(192, 218, 250, 231),
    name: 'Gelulles'
  ),
  SearchServices(
    image: "assets/icons/infusion-svgrepo-com.svg",
    color: Color.fromARGB(192, 218, 250, 231),
    name: 'Glucos'
  ),
  SearchServices(
    image: "assets/icons/medicine-bottle-svgrepo-com.svg",
    color: Color.fromARGB(192, 218, 250, 231),
    name: 'Siro'
  ),
];
