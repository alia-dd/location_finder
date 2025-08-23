import 'dart:ui';
import 'package:location_finder/global/global_var.dart';
import 'package:flutter/material.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class poly {
  Future<Polyline> getRoutePolyline({
    required LatLng start,
    required LatLng finish,
    Color myColor = Colors.red,
    required String id,
    int width = 6,
  }) async {

    final polylinePoints = PolylinePoints(apiKey: directionkey);

    final List<LatLng> polylineCoordinates = [];

    final startPoint = PointLatLng(start.latitude, start.longitude);
    final finishPoint = PointLatLng(finish.latitude, finish.longitude);

    print("StartPoint: $startPoint");
    print("FinishPoint: $finishPoint");

    final result = await polylinePoints.getRouteBetweenCoordinatesV2(
      request: RoutesApiRequest(
        origin: startPoint,
        destination: finishPoint,
        travelMode: TravelMode.driving,
      ),
    );

    if (result.routes.isNotEmpty) {
      print("Route found, decoding points...");
      final route = result.routes.first;

      if (route.polylinePoints != null && route.polylinePoints!.isNotEmpty) {
        for (final p in route.polylinePoints!) {
          polylineCoordinates.add(LatLng(p.latitude, p.longitude));
        }
      }
      else if (route.polylineEncoded != null) {
        final decoded = PolylinePoints.decodePolyline(route.polylineEncoded!);
        for (final p in decoded) {
          polylineCoordinates.add(LatLng(p.latitude, p.longitude));
        }
      }
      else {
        print("Warning: route has neither polylinePoints nor encoded string");
      }
    } else {
      print("Route error: ${result.errorMessage}");
    }
    final polyline = Polyline(
      polylineId: PolylineId(id),
      color: myColor,
      points: polylineCoordinates,
      width: width,
    );

    return polyline;
  }
}
