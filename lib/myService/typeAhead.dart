import 'dart:math';

class BackendService {
  static Future<List<Map<String,dynamic>>> getSuggestions(String query) async {
    await Future.delayed(Duration(seconds: 1));

    return List.generate(3, (index) {
      return {'id': query + index.toString(), 'name': Random().nextInt(100)};
    });
  }
}

// class CitiesService {
//   static final List<String> cities = [
//     'Beirut',
//     'Damascus',
//     'San Fransisco',
//     'Rome',
//     'Los Angeles',
//     'Madrid',
//     'Bali',
//     'Barcelona',
//     'Paris',
//     'Bucharest',
//     'New York City',
//     'Philadelphia',
//     'Sydney',
//   ];
//
//   // static List<String> getSuggestions(String query) {
//   //   List<String> matches = [];
//   //   matches.addAll(cities);
//   //
//   //   matches.retainWhere((s) => s.toLowerCase().contains(query.toLowerCase()));
//   //   return matches;
//   // }
// }