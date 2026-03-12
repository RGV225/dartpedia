const version = '0.0.1';

void main(List<String> arguments) {
  if (arguments.isEmpty) {
    // getHelp();
    print("Test");
  } else {
    if (arguments.length > 1) {
      var arg1 = arguments[0]; // Exemple -c
      var arg2 = arguments[1]; // 4
      var arg3 = arguments[2]; // Ex: google.com
      print(
          "Nous lancons un ping avec l'argument argument 1 : ${arg1}, argument 2: ${arg2} a l'adresse ${arg3}");
    } else {
      var arg = arguments.first;
      if (arg == 'version' || arg == '-v') {
        print("Application CLI $version");
      } else if (arg == '-h') {
        getHelp();
      } else {
        print("Nous lancons un ping a l'adresse ${arguments[0]}");
      }
    }
  }
}

void getHelp() {
  print(
      "-----Help-----.\nCLI Version ${version}\nCette application permet de faire un ping a une adresse donnee.");
  print(
      "Ex: dart bin/cli.dart 192.168.1.1 [ou 192.168.1.1 indique l'adresse a pinger]");
  print("-c n\t pour specifier le nombre de requete a envoye]");
  print("\tEx: dart bin/cli.dart -c 2 192.168.1.1]");
  print("-h \naffiche l'aide");
  print("-v ou version \naffiche la version de CLI");
  print("____ Fin de l'aide _______]");
}
