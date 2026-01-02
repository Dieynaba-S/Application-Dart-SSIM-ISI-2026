import 'dart:vmservice_io';

import 'package:app1/models/enseignant.dart';
import 'package:app1/models/etudiant.dart';
import 'package:app1/models/services/api_services.dart';

void main() async {
  print("Bonjour le monde !");

  //instancier un objet de notre class
  //Etudiant e = Etudiant("Dieynaba", "SAMBE", 2044, 18.5);

  Etudiant e = Etudiant(
    prenom: "Dieynaba",
    nom: "SAMBE",
    matricule: 2044,
    note: 18.5,
  );

  print(e.prenom);
  print(e.nom);
  print(e.matricule);
  print(e.moyenne);
  print(e.note);

  print("-" * 100);

  print("${e.prenom} ${e.nom}  ${e.matricule}  ${e.moyenne} ${e.note}");

  const annee = 2026;
  print("L'année est : $annee");

  print("-" * 100);

  e.moyenne = 18.5;
  print(e.moyenne);
  print(e.toString());

  print("-" * 100);
  print(e);

  //Creation de Map: objet composé de clé valeur backend
  Map<String, dynamic> etudiant = {
    "prenom": "Abdoulaye",
    "nom": "DIENG",
    "matricule": 6800,
    "moyenne": 18,
    "note": 18.50,
  };
  print("-" * 100);
  print("Affichage du map");
  print(etudiant["prenom"]);
  print(etudiant["nom"]);
  print(etudiant["matricule"]);
  print(etudiant["moyenne"]);
  print(etudiant["note"]);

  //hydratation de l'objet
  Etudiant e2 = Etudiant(
    matricule: etudiant["matricule"],
    prenom: etudiant["prenom"],
    note: etudiant["note"],
    nom: etudiant["nom"],
  );

  print("-" * 100);
  print("La méthode FROM MAP");

  Etudiant e3 = Etudiant.fromMap(etudiant);

  e3.moyenne = 19;

  print(e3.toString());

  //Recupération des données de puis le backend
  List<Map<String, dynamic>> etudiants = [
    {
      "prenom": "Oumy",
      "nom": "SAMBE",
      "matricule": 1800,
      "moyenne": 16,
      "note": 17.50,
    },
    {
      "prenom": "El Hadji Malick",
      "nom": "FAYE",
      "matricule": 1700,
      "moyenne": 19,
      "note": 19.80,
    },
  ];

  print("-" * 100);
  //Deux méthodes

  print("Utilisation de FOREACH");

  etudiants.forEach((e) {
    // Etudiant et = Etudiant.fromMap(e);
    // print(et.toString());
    print(Etudiant.fromMap(e).toString());
  });

  print("-" * 100);
  print("Utilisation de FOR IN");

  var resultat;

  for (var e in etudiants) {
    print(Etudiant.fromMap(e).toString());
  }
  //comment recupérer les données depuis le backend

  final result = await ApiServices.getData(
    "https://jsonplaceholder.typicode.com/users",
  );
  List<Map<String, dynamic>> value = List<Map<String, dynamic>>.from(result);

  print("-" * 100);
  for (var e in value) {
    print("${e["name"]} ${e["username"]} ${e["email"]}");
  }

  Enseignant en = Enseignant(
    prenom: "Babacar",
    nom: "Sy",
    matricule: 3456,
    matiere: "Sécurité",
  );
  print("-" * 100);
  print("${en.prenom} ${en.nom} ${en.matricule} ${en.matiere}");
}
