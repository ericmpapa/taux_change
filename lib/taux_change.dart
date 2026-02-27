import 'dart:convert';

import 'package:http/http.dart' as http;

class Devise {
  final String code;
  final double taux;
  Devise({this.code = "", this.taux = 0.0});

  @override
  String toString() => "$code:\t$taux";
}

Future<List<Devise>> obtenirDevise(String base) async {
  final resultat = <Devise>[];
  final client = http.Client();
  try {
    final param1 = "base_currency=$base";
    final dev1 = "currencies[]=USD";
    final dev2 = "currencies[]=EUR";
    final dev3 = "currencies[]=CDF";
    final dev4 = "currencies[]=CNY";
    final cle = "cur_live_wrE4EHu73lPpSn00Tcv7HARczrhVpX2YUwfIyAmd";
    final uri = "https://api.currencyapi.com/v3/latest";
    final url = "$uri?$param1&$dev1&$dev2&$dev3&$dev4";

    final reponse = await client.get(Uri.parse(url), headers: {'apikey': cle});
    final json = jsonDecode(utf8.decode(reponse.bodyBytes)) as Map;

    final jsonUSD = json["data"]["USD"] as Map;
    final jsonEUR = json["data"]["EUR"] as Map;
    final jsonCDF = json["data"]["CDF"] as Map;
    final jsonCNY = json["data"]["CNY"] as Map;

    resultat.add(
      Devise(
        code: jsonUSD["code"] as String,
        taux: double.parse(jsonUSD["value"].toString()),
      ),
    );
    resultat.add(
      Devise(
        code: jsonEUR["code"] as String,
        taux: double.parse(jsonEUR["value"].toString()),
      ),
    );
    resultat.add(
      Devise(
        code: jsonCDF["code"] as String,
        taux: double.parse(jsonCDF["value"].toString()),
      ),
    );
    resultat.add(
      Devise(
        code: jsonCNY["code"] as String,
        taux: double.parse(jsonCNY["value"].toString()),
      ),
    );
  } catch (e) {
    print(
      "[ERREUR]: Une erreur s'est produite lors du traitement de la requête",
    );
  }
  return resultat;
}
