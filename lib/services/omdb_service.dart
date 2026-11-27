import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/filme.dart';

class OmdbService {
  //final String apiKey = 'SUA_CHAVE';
  final String apiKey = '40440b85';

  Future<List<Filme>> buscarFilmes(String nomeFilme) async {
    List<Filme> listaFilmes = [];

    final urlBusca =
        'https://omdbapi.com';

    final responseBusca =
        await http.get(Uri.parse(urlBusca));

    final dadosBusca =
        json.decode(responseBusca.body);

    if (dadosBusca['Search'] != null) {
      for (var item in dadosBusca['Search']) {
        final imdbID = item['imdbID'];

        final urlDetalhes =
            'https://omdbapi.com';

        final responseDetalhes =
            await http.get(Uri.parse(urlDetalhes));

        final dadosDetalhes =
            json.decode(responseDetalhes.body);

        listaFilmes.add(
          Filme.fromJson(dadosDetalhes),
        );
      }
    }
    return listaFilmes;
  }
}
