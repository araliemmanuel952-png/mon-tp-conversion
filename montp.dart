// Fonction Arabe -> Roma
String arabeRomain(int nombre) {
  List<int> valeurs = [
    1000, 900, 500, 400,
    100, 90, 50, 40,
    10, 9, 5, 4, 1
  ];

  List<String> symboles = [
    "M", "CM", "D", "CD",
    "C", "XC", "L", "XL",
    "X", "IX", "V", "IV", "I"
  ];

  String resultat = "";

  for (int i = 0; i < valeurs.length; i++) {
    while (nombre >= valeurs[i]) {
      resultat += symboles[i];
      nombre -= valeurs[i];
    }
  }

  return resultat;
}

// Fonction Romain -> Arabe
int romainArabe(String romain) {
  Map<String, int> valeurs = {
    "I": 1,
    "V": 5,
    "X": 10,
    "L": 50,
    "C": 100,
    "D": 500,
    "M": 1000
  };

  int total = 0;

  for (int i = 0; i < romain.length; i++) {
    int valeur = valeurs[romain[i]]!;

    if (i + 1 < romain.length &&
        valeur < valeurs[romain[i + 1]]!) {
      total -= valeur;
    } else {
      total += valeur;
    }
  }

  return total;
}

// Fonction main pour tester
void main() {
  int nombre = 100;

  // Test Arabe -> Romain
  String romain = arabeRomain(nombre);
  print("Nombre arabe : $nombre");
  print("En romain : $romain");

  // Test Romain -> Arabe
  int retour = romainArabe(romain);
  print("Retour en arabe : $retour");
}