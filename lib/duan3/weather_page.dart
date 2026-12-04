import 'package:flutter/material.dart';
import 'constants/app_constants.dart';
import 'widgets/weather_card.dart';

/// GD 15 · Danh sách nhiều thẻ thời tiết để kiểm tra thẻ đẹp ở mọi dữ liệu.
class WeatherPage extends StatelessWidget {
  const WeatherPage({super.key});

  static const _week = ['T3', 'T4', 'T5', 'T6'];

  List<ForecastDay> _forecast(List<IconData> icons, List<int> temps) => [
        for (var i = 0; i < _week.length; i++) ForecastDay(_week[i], icons[i], temps[i]),
      ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundOf(context),
      appBar: AppBar(
        title: Text(
          'Thời tiết',
          style: TextStyle(
            color: AppColors.textPrimaryOf(context),
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        backgroundColor: AppColors.surfaceOf(context),
        surfaceTintColor: Colors.transparent,
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSizes.s16),
        children: [
          WeatherCard(
            city: 'Thành phố Huế',
            date: 'Thứ Hai, 28/09',
            temp: 32,
            feelsLike: 35,
            condition: 'Nắng nhẹ',
            icon: Icons.wb_sunny,
            forecast: _forecast(
              [Icons.wb_sunny, Icons.wb_cloudy, Icons.wb_sunny, Icons.grain],
              [28, 27, 29, 26],
            ),
          ),
          const SizedBox(height: AppSizes.s16),
          WeatherCard(
            city: 'Đà Nẵng',
            date: 'Thứ Hai, 28/09',
            temp: 29,
            feelsLike: 32,
            condition: 'Nhiều mây',
            icon: Icons.wb_cloudy,
            colors: const [Color(0xFF607D8B), Color(0xFF37474F)],
            forecast: _forecast(
              [Icons.wb_cloudy, Icons.grain, Icons.wb_cloudy, Icons.wb_sunny],
              [27, 26, 27, 28],
            ),
          ),
          const SizedBox(height: AppSizes.s16),
          WeatherCard(
            city: 'Hà Nội',
            date: 'Thứ Hai, 28/09',
            temp: 24,
            feelsLike: 25,
            condition: 'Mưa rào',
            icon: Icons.grain,
            colors: const [Color(0xFF5C6BC0), Color(0xFF283593)],
            forecast: _forecast(
              [Icons.grain, Icons.grain, Icons.wb_cloudy, Icons.wb_cloudy],
              [23, 22, 24, 25],
            ),
          ),
        ],
      ),
    );
  }
}
