import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import '../secrets.dart';
import 'privacy_policy.dart';
import 'terms_conditions.dart';

class Weather extends StatefulWidget {
  const Weather({super.key});

  @override
  State<Weather> createState() => _WeatherState();
}

class _WeatherState extends State<Weather> {
  final TextEditingController _cityController = TextEditingController();
  final PageController _pageController = PageController(viewportFraction: 0.86);
  bool _loading = false;
  String _city = 'Paris';
  Map<String, dynamic> _current = {};
  List<Map<String, dynamic>> _week = [];
  int _pageIndex = 0;

  @override
  void initState() {
    super.initState();
    _cityController.text = _city;
    _fetchWeather(_city);
  }

  @override
  void dispose() {
    _cityController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _fetchWeather(String city) async {
    setState(() {
      _loading = true;
    });

    try {
      final apiKey = OPENWEATHER_API_KEY;
      if (apiKey.isEmpty || apiKey.contains('VOTRE_CLE')) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Veuillez configurer votre clé OpenWeather dans lib/secrets.dart',
            ),
            backgroundColor: Colors.red,
          ),
        );
        setState(() => _loading = false);
        return;
      }

      final qUrl = Uri.parse(
        'https://api.openweathermap.org/data/2.5/weather?q=${Uri.encodeComponent(city)}&appid=$apiKey&units=metric&lang=fr',
      );
      final qResp = await http.get(qUrl).timeout(Duration(seconds: 30));

      if (qResp.statusCode != 200) {
        final msg = jsonDecode(qResp.body);
        final err = msg['message'] ?? 'Ville introuvable';
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erreur : $err'), backgroundColor: Colors.red),
        );
        setState(() => _loading = false);
        return;
      }

      final qJson = jsonDecode(qResp.body);
      final lat = qJson['coord']['lat'];
      final lon = qJson['coord']['lon'];

      final oneUrl = Uri.parse(
        'https://api.openweathermap.org/data/2.5/onecall?lat=$lat&lon=$lon&exclude=minutely,hourly,alerts&appid=$apiKey&units=metric&lang=fr',
      );
      final oneResp = await http.get(oneUrl).timeout(Duration(seconds: 8));

      if (oneResp.statusCode != 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Impossible de charger les données météo.'),
            backgroundColor: Colors.red,
          ),
        );
        setState(() => _loading = false);
        return;
      }

      final oneJson = jsonDecode(oneResp.body);

      // current
      final cur = oneJson['current'];
      _current = {
        'city': qJson['name'] ?? city,
        'temp': (cur['temp'] as num).round(),
        'condition': (cur['weather'] != null && cur['weather'].isNotEmpty)
            ? (cur['weather'][0]['description'] ?? '')
            : '',
        'desc': (cur['weather'] != null && cur['weather'].isNotEmpty)
            ? (cur['weather'][0]['main'] ?? '')
            : '',
      };

      // week
      final List d = oneJson['daily'] ?? [];
      _week = List.generate(d.length < 7 ? d.length : 7, (i) {
        final day = d[i];
        final dt = DateTime.fromMillisecondsSinceEpoch(
          (day['dt'] as int) * 1000,
        );
        final dayName = DateFormat.E(
          'fr_FR',
        ).format(dt); // Mon, Tue -> Lun, Mar
        final min = (day['temp']['min'] as num).round();
        final max = (day['temp']['max'] as num).round();
        final cond = (day['weather'] != null && day['weather'].isNotEmpty)
            ? (day['weather'][0]['main'] ?? '')
            : '';
        return {'day': dayName, 'min': min, 'max': max, 'cond': cond};
      });

      setState(() {
        _loading = false;
        _pageIndex = 0;
        _city = city;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur réseau ou timeout'),
          backgroundColor: Colors.red,
        ),
      );
      setState(() => _loading = false);
    }
  }

  Widget _buildCurrentCard() {
    final color = const Color.fromARGB(255, 74, 135, 185);
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _current['city'] ?? '',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  _current['desc'] ?? '',
                  style: TextStyle(fontSize: 14, color: Colors.black87),
                ),
              ],
            ),
          ),
          SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${_current['temp'] ?? '--'}°C',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 6),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  _current['condition'] ?? '',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _emptyState() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32),
      child: Column(
        children: [
          Icon(Icons.cloud_off, size: 64, color: Colors.white24),
          SizedBox(height: 12),
          Text(
            'Aucune donnée météo disponible',
            style: TextStyle(color: Colors.white70, fontSize: 16),
          ),
          SizedBox(height: 8),
          Text(
            'Erreur réseau ou timeout. Réessayez ou changez de ville.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white54),
          ),
          SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 74, 135, 185),
                ),
                onPressed: () => _fetchWeather(_city),
                child: Text('Réessayer'),
              ),
              SizedBox(width: 12),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white24,
                ),
                onPressed: () => _fetchWeather('Bukavu'),
                child: Text('Ville par défaut'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDayCard(Map<String, dynamic> day) {
    final bg = Colors.white;
    final textColor = Colors.black87;
    IconData icon;
    final condStr = (day['cond'] ?? '').toString().toLowerCase();
    if (condStr.contains('clear') ||
        condStr.contains('ensole') ||
        condStr.contains('sun')) {
      icon = Icons.wb_sunny;
    } else if (condStr.contains('cloud') || condStr.contains('nuage')) {
      icon = Icons.cloud;
    } else if (condStr.contains('rain') || condStr.contains('pluv')) {
      icon = Icons.grain; // rainy-ish
    } else if (condStr.contains('snow')) {
      icon = Icons.ac_unit;
    } else if (condStr.contains('wind') || condStr.contains('venteux')) {
      icon = Icons.air;
    } else {
      icon = Icons.wb_cloudy;
    }

    return Container(
      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 6),
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3)),
        ],
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                day['day'],
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
              SizedBox(height: 6),
              Row(
                children: [
                  Icon(icon, color: Colors.orangeAccent),
                  SizedBox(width: 6),
                  Text(day['cond'], style: TextStyle(color: Colors.grey[700])),
                ],
              ),
            ],
          ),
          Spacer(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${day['max']}°',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Min ${day['min']}°',
                style: TextStyle(color: Colors.grey[700]),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 0, 16, 39),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 74, 135, 185),
        title: Row(
          children: [Text('Météo', style: TextStyle(color: Colors.black))],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 14),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _cityController,
                        style: TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.white.withOpacity(0.06),
                          hintText: 'Tapez une ville (ex: Paris)',
                          hintStyle: TextStyle(color: Colors.white70),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none,
                          ),
                          prefixIcon: Icon(Icons.search, color: Colors.white70),
                        ),
                        onSubmitted: (v) {
                          _city = v.trim().isEmpty ? _city : v.trim();
                          _fetchWeather(_city);
                        },
                      ),
                    ),
                    SizedBox(width: 10),
                    Container(
                      height: 48,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(
                            255,
                            74,
                            135,
                            185,
                          ),
                        ),
                        onPressed: () {
                          final v = _cityController.text.trim();
                          if (v.isNotEmpty) {
                            _city = v;
                            _fetchWeather(_city);
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Entrez une ville'),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        },
                        child: _loading
                            ? SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : Icon(Icons.location_searching),
                      ),
                    ),
                  ],
                ),
              ),
              // Current weather or empty/error state
              if (_loading)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 32.0),
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (_current.isEmpty)
                _emptyState()
              else ...[
                _buildCurrentCard(),

                // 7-day carousel
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6.0,
                          vertical: 6,
                        ),
                        child: Text(
                          'Prévisions 7 jours',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 130,
                        child: _week.isEmpty
                            ? Center(
                                child: Text(
                                  'Aucune prévision',
                                  style: TextStyle(color: Colors.white54),
                                ),
                              )
                            : PageView.builder(
                                controller: _pageController,
                                itemCount: _week.length,
                                onPageChanged: (i) =>
                                    setState(() => _pageIndex = i),
                                itemBuilder: (context, index) {
                                  final day = _week[index];
                                  return _buildDayCard(day);
                                },
                              ),
                      ),
                      SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          _week.length,
                          (i) => _dot(i == _pageIndex),
                        ),
                      ),
                      SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Text(
                          'Conseil',
                          style: TextStyle(
                            color: Colors.white70,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16.0,
                          vertical: 8,
                        ),
                        child: Text(
                          _current['desc'] ??
                              'Entrez une ville pour voir la météo.',
                          style: TextStyle(color: Colors.white60),
                        ),
                      ),
                      SizedBox(height: 20),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _dot(bool active) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      margin: EdgeInsets.symmetric(horizontal: 4),
      width: active ? 14 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: active ? Colors.blueAccent : Colors.white24,
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }
}
