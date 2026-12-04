import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

class ForecastDay {
  const ForecastDay(this.day, this.icon, this.temp);

  final String day;
  final IconData icon;
  final int temp;
}

/// GD 15 · Thẻ Thời tiết
class WeatherCard extends StatelessWidget {
  const WeatherCard({
    super.key,
    required this.city,
    required this.date,
    required this.temp,
    required this.feelsLike,
    required this.condition,
    required this.icon,
    required this.forecast,
    this.colors = const [Color(0xFF42A5F5), Color(0xFF1565C0)],
  });

  final String city;
  final String date;
  final int temp;
  final int feelsLike;
  final String condition;
  final IconData icon;
  final List<ForecastDay> forecast;
  final List<Color> colors;

  Color _white(double alpha) => Colors.white.withValues(alpha: alpha);

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ),
        borderRadius: BorderRadius.circular(AppSizes.radiusMedium + AppSizes.s4),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.s16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              city,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: AppSizes.fontSubtitle + 2,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(date, style: TextStyle(color: _white(0.8), fontSize: AppSizes.fontBody)),
            const SizedBox(height: AppSizes.s16),
            _CurrentRow(temp: temp, icon: icon),
            const SizedBox(height: AppSizes.s8),
            Text(
              '$condition • Cảm giác như $feelsLike°',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: _white(0.9), fontSize: AppSizes.fontBody),
            ),
            const SizedBox(height: AppSizes.s16),
            Divider(height: 1, color: _white(0.3)),
            const SizedBox(height: AppSizes.s16),
            Row(
              children: [
                for (final day in forecast) Expanded(child: _ForecastColumn(day: day)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CurrentRow extends StatelessWidget {
  const _CurrentRow({required this.temp, required this.icon});

  final int temp;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              '$temp°',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 72,
                fontWeight: FontWeight.bold,
                height: 1,
              ),
            ),
          ),
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.2),
            shape: BoxShape.circle,
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppSizes.s12),
            child: Icon(icon, size: 48, color: Colors.white),
          ),
        ),
      ],
    );
  }
}

class _ForecastColumn extends StatelessWidget {
  const _ForecastColumn({required this.day});

  final ForecastDay day;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          day.day,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.85),
            fontSize: AppSizes.fontBody,
          ),
        ),
        const SizedBox(height: AppSizes.s8),
        Icon(day.icon, color: Colors.white, size: 24),
        const SizedBox(height: AppSizes.s8),
        Text(
          '${day.temp}°',
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
