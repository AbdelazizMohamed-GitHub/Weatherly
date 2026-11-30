import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weatherly/cubits/city_weather_cubit/city_weather_cubit.dart';

class CustomSearchScreenBody extends StatelessWidget {
  const CustomSearchScreenBody({super.key, required this.onCitySelected});
  final Function(String) onCitySelected;

  @override
  build(BuildContext context) {
    return BlocBuilder<CityWeatherCubit, CityWeatherState>(
      builder: (context, state) {
        if (state is FetchRecommendedLocationLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is FetchRecommendedLocationError) {
          return Center(child: Text(state.error));
        }

        if (state is FetchRecommendedLocationSuccess &&
            state.suggestedPlaces.isNotEmpty) {
          return ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            itemCount: state.suggestedPlaces.length,
            itemBuilder: (context, index) {
              final place = state.suggestedPlaces[index];

              return ListTile(
                title: Text(place),
                onTap: () => onCitySelected(place),
              );
            },
          );
        }

        return const Center(child: Text('اكمل البحث'));
      },
    );
  }
}
