
import '../../../core/config/app_secrets.dart';
import '../../../core/network/base_api_client.dart';
import '../models/weather_model.dart';
import 'service_get.dart';

/// Implementación concreta de [WeatherService].
///
/// Esta clase es la única que conoce los detalles de la red (endpoints, parámetros, etc.).
/// Su única responsabilidad es obtener los datos crudos (JSON) de la API
/// y convertirlos en un [WeatherModel].
class WeatherServiceImpl implements WeatherService {
  final BaseApiClient _apiClient;

  WeatherServiceImpl({required BaseApiClient apiClient}) : _apiClient = apiClient;

  @override
  Future<WeatherModel> fetchCurrentWeather(double latitude, double longitude) async {
    final String baseUrl = AppSecrets.openMeteoBaseUrl;
    const String path = 'forecast';

    // Parámetros de la petición GET
    final Map<String, dynamic> queryParameters = {
      'latitude': latitude.toString(),
      'longitude': longitude.toString(),
      'current_weather': 'true', // Parámetro para obtener el clima actual
    };

    try {
      final jsonResponse = await _apiClient.get(
        baseUrl: baseUrl,
        path: path,
        params: queryParameters,
      );

      // El modelo se crea directamente desde la respuesta JSON.
      return WeatherModel.fromJson(jsonResponse);
    } catch (e) {
      // Relanzamos la excepción para que sea manejada por la capa del repositorio.
      rethrow;
    }
  }
}