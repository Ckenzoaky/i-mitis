class ProductMedicament {
  final String medicament; //Nom du medicament
  final String pharmacie; //Nom de la pharmacie
  final String localisation; //la localisation de la pharmacie
  final String prix; // Le prix du medicament avec l'assurance
  final String image; // L'image du medicament
  final String categorie; // Nom de l'assurance / CNAMGS ET AUTRE
  final String contact;
  ProductMedicament({
    required this.medicament,
    required this.pharmacie,
    required this.localisation,
    required this.prix,
    required this.image,
    required this.categorie,
    required this.contact,
  });
}
