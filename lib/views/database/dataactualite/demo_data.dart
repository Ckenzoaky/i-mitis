// ICI J'APPELLE LA LISTE DES VARIABLE QUE J'AI ECRIS DANS MENU.ITEM.MODEL.DART
// JE FAIS UNE LISTE DES DONNER DE CHAQUE MEDECIN PAR RAPPORT A SON PROFIL, LES DONNEES POURRONT ETRE MODIFIER ET CHANGER DIRECTEMENT ICI.

import 'package:mitis/views/database/dataactualite/menu_item_models.dart';

// mise en place de la liste des medicaments pour l'actualite des medicaments, on va faire une liste de menu item models pour afficher les informations des medicaments dans la page actualite des medicaments et la description.
final List<MenuItemModels> demoData1 = [
  MenuItemModels(
    name: 'Sirop sans sucre',
    image: "assets/images/sirop sans sucre.png",
    description: "A prendre matin soir",
    details: "effervescent uniquement...",
    price: " 5 000 FCFA",
    source: "",
    localisation: "",
    statut: "",
    names: "",
  ),
  MenuItemModels(
    name: 'Vermox en sirop',
    image: "assets/images/vermox.png",
    description: "A prendre une fois par jour",
    details: "effervescent uniquement...",
    price: " 1 500 FCFA",
    source: "",
    localisation: "",
    statut: "",
    names: "",
  ),
  MenuItemModels(
    name: 'Vermox 100mg',
    image: "assets/images/sirop sans sucre.png",
    description: "A prendre une fois par jour",
    details: "effervescent uniquement...",
    price: " 1 000 FCFA",
    source: "",
    localisation: "",
    statut: "",
    names: "",
  ),
  MenuItemModels(
    name: 'Doliprane 100mg',
    image: "assets/images/doliprane100.png",
    description: "A prendre matin soir",
    details: "effervescent uniquement...",
    price: " 1 500 FCFA",
    source: "",
    localisation: "",
    statut: "",
    names: "",
  ),
];
