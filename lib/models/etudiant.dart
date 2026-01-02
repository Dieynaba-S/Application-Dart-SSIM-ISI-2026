class Etudiant {
  //late String prenom;
  //late String nom;
  //late int matricule;
  // attribut privée
  //late double _moyenne;

  //late : permet de déclarer une varieble ou cette derniere recoit obligatoirement une valeur avant son utilisation

  // final variable qui lorqu'elle recevra une valeur une seule fois on ne peut plus la changer.
  //final String prenom;
  //final String nom;
  //final int matricule;
  //double _moyenne = 0;

  //POUR UNE DECLARATION PLUS SIMPLE

  String prenom;
  String nom;
  int matricule;
  double _moyenne = 0;
  double note;

  // cretation constucteur argument positionnel
  //Etudiant(this.prenom, this.nom, this.matricule, this._moyenne);

  // Constructeur argumant nommé
  Etudiant({
    required this.prenom,
    required this.nom,
    required this.matricule,
    required this.note,
  });
  // Pour afficher un attribut privé il faut déclarer un getter et un setteur
  //double get moyenne => _moyenne;

  double get moyenne {
    return _moyenne;
  }

  set moyenne(double x) {
    if (x >= 0 && x <= 20) {
      _moyenne = x;
    } else {
      print("la moyenne doit etre comprise entre 0 et 20");
    }
  }

  // toString sert à afficher un objet en text
  @override
  String toString() {
    // TODO: implement toString
    return "Matricule : $matricule $prenom $nom $_moyenne de moyenne";
  }

  static fromMap(Map<String, dynamic> et) {
    return Etudiant(
      prenom: et["prenom"],
      nom: et["nom"],
      matricule: et["matricule"],
      note: et["note"],
    );
  }
}
