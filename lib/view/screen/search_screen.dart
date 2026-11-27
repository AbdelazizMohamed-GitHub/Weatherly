import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weatherly/core/service/recent_search_service.dart';
import 'package:weatherly/core/service/setuplocator.dart';
import 'package:weatherly/core/service/weather_service.dart';
import 'package:weatherly/cubits/city_weather_cubit/city_weather_cubit.dart';
import 'package:weatherly/view/screen/search_result_screen.dart';
import 'package:weatherly/view/widget/custom_search.dart';
import 'package:weatherly/view/widget/customrecentsearchbody.dart';
import 'package:weatherly/view/widget/customsearchscreenbody.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  static const Duration _debounceDuration = Duration(milliseconds: 400);

  final RecentSearchService _recentSearchService = getIt<RecentSearchService>();
  final CityWeatherCubit _cityWeatherCubit =
      CityWeatherCubit(weatherService: getIt<WeatherService>());

  Timer? _debounce;
  String _query = '';
  List<String> _recentSearches = [];
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _recentSearches = _recentSearchService.getRecentSearches();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _cityWeatherCubit.close();
    _controller.dispose();
    super.dispose();
  }

  void _onQueryChanged(String value) {
    setState(() => _query = value);

    _debounce?.cancel();
    _debounce = Timer(_debounceDuration, () {
      if (!mounted) return;
      _cityWeatherCubit.getRecommendedPlace(cityName: value);
    });
  }

  void _reloadRecentSearches() {
    setState(() {
      _recentSearches = _recentSearchService.getRecentSearches();
    });
  }

  Future<void> _openCity(String cityName) async {
    final selectedCity = cityName.trim();
    if (selectedCity.isEmpty) return;

    FocusScope.of(context).unfocus();
    await _recentSearchService.addSearch(selectedCity);
    if (!mounted) return;

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SearchResultScreen(city: selectedCity),
      ),
    );
    if (!mounted) return;

    _reloadRecentSearches();
  }

  Future<void> _removeCity(String cityName) async {
    await _recentSearchService.removeSearch(cityName);
    if (!mounted) return;

    _reloadRecentSearches();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider.value(
        value: _cityWeatherCubit,
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: SafeArea(
            child: Column(
              children: [
                CustomSearch(
                  controller: _controller,
                  onChanged: _onQueryChanged,
                  onSubmitted: _openCity,
                ),
                Expanded(
                  child: _query.trim().isEmpty
                      ? CustomRecentSearchBody(
                          recentSearches: _recentSearches,
                          onCitySelected: _openCity,
                          removeCity: _removeCity,
                          openCity: _openCity)
                      : CustomSearchScreenBody(onCitySelected: _openCity),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
