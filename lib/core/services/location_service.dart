import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:permission_handler/permission_handler.dart';

class LocationService {
  // Verificar si los permisos de ubicación están concedidos
  static Future<bool> checkLocationPermission() async {
    final status = await Permission.location.status;
    return status.isGranted;
  }

  // Solicitar permisos de ubicación
  static Future<bool> requestLocationPermission() async {
    final status = await Permission.location.request();
    
    if (status.isGranted) {
      return true;
    } else if (status.isDenied) {
      // El usuario denegó el permiso
      return false;
    } else if (status.isPermanentlyDenied) {
      // El usuario denegó permanentemente, redirigir a configuración
      await openAppSettings();
      return false;
    }
    
    return false;
  }

  // Obtener ubicación actual
  static Future<Position?> getCurrentLocation() async {
    try {
      // Verificar si los servicios de ubicación están habilitados
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw Exception('Los servicios de ubicación están deshabilitados');
      }

      // Verificar permisos
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          throw Exception('Permisos de ubicación denegados');
        }
      }

      if (permission == LocationPermission.deniedForever) {
        throw Exception('Los permisos de ubicación están denegados permanentemente. Por favor, habilítalos en Configuración.');
      }

      // Obtener ubicación
      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 10),
      );
    } catch (e) {
      throw Exception('Error al obtener ubicación: $e');
    }
  }

  // Convertir coordenadas a dirección
  static Future<String> getAddressFromCoordinates(double lat, double lng) async {
    try {
      final placemarks = await placemarkFromCoordinates(lat, lng);
      
      if (placemarks.isNotEmpty) {
        final placemark = placemarks.first;
        
        // Construir dirección legible
        String address = '';
        if (placemark.street != null && placemark.street!.isNotEmpty) {
          address += '${placemark.street}';
        }
        if (placemark.subLocality != null && placemark.subLocality!.isNotEmpty) {
          address += ', ${placemark.subLocality}';
        }
        if (placemark.locality != null && placemark.locality!.isNotEmpty) {
          address += ', ${placemark.locality}';
        }
        if (placemark.administrativeArea != null && placemark.administrativeArea!.isNotEmpty) {
          address += ', ${placemark.administrativeArea}';
        }
        
        return address.isNotEmpty ? address : 'Dirección no disponible';
      }
      
      return 'Dirección no disponible';
    } catch (e) {
      return 'Error al obtener dirección: $e';
    }
  }

  // Obtener ubicación completa con dirección
  static Future<Map<String, dynamic>?> getFullLocation() async {
    try {
      final position = await getCurrentLocation();
      if (position != null) {
        final address = await getAddressFromCoordinates(
          position.latitude, 
          position.longitude
        );

        return {
          'latitude': position.latitude,
          'longitude': position.longitude,
          'address': address,
          'timestamp': DateTime.now(),
        };
      }
      return null;
    } catch (e) {
      throw Exception('Error al obtener ubicación completa: $e');
    }
  }

  // Verificar si la ubicación está disponible
  static Future<bool> isLocationAvailable() async {
    try {
      final hasPermission = await checkLocationPermission();
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      return hasPermission && serviceEnabled;
    } catch (e) {
      return false;
    }
  }
}