import 'package:flutter/material.dart';

class CustomRecentSearchBody extends StatelessWidget {
  const CustomRecentSearchBody(
      {super.key,
      required this.recentSearches,
      required this.onCitySelected,
      required this.removeCity,
      required this.openCity});
  final List<String> recentSearches;
  final Function(String) onCitySelected;
  final Function(String) removeCity;
  final Function(String) openCity;
  @override
  Widget build(BuildContext context) {
    if (recentSearches.isEmpty) {
      return const Center(child: Text('ابدأ البحث عن مكان'));
    }

    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      itemCount: recentSearches.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final city = recentSearches[index];

        return ListTile(
          leading: const Icon(Icons.history),
          title: Text(city),
          trailing: IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => removeCity(city),
          ),
          onTap: () => openCity(city),
        );
      },
    );
  }
}
