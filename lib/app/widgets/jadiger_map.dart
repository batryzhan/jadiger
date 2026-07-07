import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import '../widgets/section_header.dart';

/// Карта исторических мест из `DESIGN.MD`-фичи «Географиялық контекст».
///
/// Из README: «Сұраққа жауап берілгеннен кейін, платформа Leaflet картасы
/// арқылы осы тарихи оқиға байланысты географиялық нүктені көрсетеді».
///
/// Использует `flutter_map` (open-source, без коммерческих API-ключей).
/// Тайлы — OSM (можно заменить на любой провайдер).
class JadigerMap extends StatelessWidget {
  const JadigerMap({
    super.key,
    required this.points,
    this.height = 220,
    this.initialZoom = 4,
  });

  /// Отображаемые гео-точки. Если одна — центрируется на ней.
  final List<GeoPointVM> points;
  final double height;
  final double initialZoom;

  @override
  Widget build(BuildContext context) {
    final center = points.isNotEmpty
        ? points.first.position
        : const LatLng(48.0, 50.0);

    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: SizedBox(
        height: height,
        child: FlutterMap(
          options: MapOptions(
            initialCenter: center,
            initialZoom: initialZoom,
            minZoom: 2,
            maxZoom: 12,
            interactionOptions: InteractionOptions(
              flags: InteractiveFlag.drag | InteractiveFlag.pinchZoom,
            ),
          ),
          children: [
            TileLayer(
              urlTemplate:
                  'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'kz.jadiger',
              retinaMode: true,
            ),
            MarkerLayer(
              markers: points
                  .map(
                    (p) => Marker(
                      point: p.position,
                      width: 40,
                      height: 40,
                      child: const _GoldMarker(),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

/// Виджет-модель для карты (отдельная от data-модели, чтобы не тянуть
/// домен во все экраны).
class GeoPointVM {
  const GeoPointVM({required this.name, required this.position, this.description});
  final String name;
  final LatLng position;
  final String? description;
}

/// Золотой маркер — единственный акцент дизайн-системы на карте.
class _GoldMarker extends StatelessWidget {
  const _GoldMarker();

  @override
  Widget build(BuildContext context) {
    return const Icon(
      Icons.location_on,
      color: AppColors.gold,
      size: 36,
      shadows: [
        Shadow(color: Color(0x661F1A13), blurRadius: 4, offset: Offset(0, 2)),
      ],
    );
  }
}

/// Карточка «Географиялық контекст» — заголовок + карта + подпись места.
class GeoContextCard extends StatelessWidget {
  const GeoContextCard({
    super.key,
    required this.point,
    this.eyebrow = 'Географиялық контекст',
    this.height = 220,
  });

  final GeoPointVM point;
  final String eyebrow;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(eyebrow: eyebrow, title: point.name),
        const SizedBox(height: 16),
        JadigerMap(points: [point], height: height),
        if (point.description != null) ...[
          const SizedBox(height: 12),
          Text(
            point.description!,
            style: AppTypography.bodySm().copyWith(color: AppColors.inkMuted),
          ),
        ],
      ],
    );
  }
}
