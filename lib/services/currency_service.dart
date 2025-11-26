import 'dart:convert';
import 'package:http/http.dart' as http;

class CurrencyService {
  // Fetch rates from INR to USD, EUR, GBP, INR
  static Future<Map<String, double>> fetchRates() async {
    final url = Uri.parse(
        'https://api.exchangerate.host/latest?base=INR&symbols=INR,USD,EUR,GBP');
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final Map<String, double> rates = {};
      (data['rates'] as Map<String, dynamic>).forEach((k, v) {
        rates[k] = (v as num).toDouble();
      });
      return rates;
    } else {
      throw Exception('Failed to fetch currency rates');
    }
  }

  static double convert(double amountInBase, Map<String, double> rates, String code) {
    if (!rates.containsKey(code)) return amountInBase;
    return amountInBase * rates[code]!;
  }
}
