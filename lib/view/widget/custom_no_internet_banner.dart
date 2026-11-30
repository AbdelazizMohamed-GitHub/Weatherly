import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weatherly/core/theme/app_style.dart';
import 'package:weatherly/cubits/current_weather_cubit/current_weather_cubit.dart';

class CustomNoInternetBanner extends StatefulWidget {
  const CustomNoInternetBanner({super.key});

  @override
  State<CustomNoInternetBanner> createState() => _CustomNoInternetBannerState();
}

class _CustomNoInternetBannerState extends State<CustomNoInternetBanner> {
  StreamSubscription<bool>? _subscription;
  bool? _isConnected;
  bool _showRestored = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _subscription ??= context
        .read<CurrentWeatherCubit>()
        .internetService
        .connectionChanges
        .listen(_onConnectionChanged);
  }

  void _onConnectionChanged(bool isConnected) {
    if (!mounted) {
      return;
    }

    setState(() {
      if (!isConnected) {
        _showRestored = false;
      } else if (_isConnected == false) {
        _showRestored = true;
      }
      _isConnected = isConnected;
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  void _reconnect() {
    setState(() => _showRestored = false);
    context.read<CurrentWeatherCubit>().getWeatherForCurrentLocation();
  }

  @override
  Widget build(BuildContext context) {
    if (_isConnected == false) {
      return const _ConnectionBanner(
        color: Color(0xFFB3261E),
        icon: Icons.wifi_off,
        message: 'مفيش نت',
      );
    }

    if (_showRestored) {
      return _ConnectionBanner(
        color: const Color(0xFF1B7F4E),
        icon: Icons.wifi,
        message: 'تم استعادة الاتصال',
        actionLabel: 'إعادة الاتصال',
        onAction: _reconnect,
      );
    }

    return const SizedBox.shrink();
  }
}

class _ConnectionBanner extends StatelessWidget {
  const _ConnectionBanner({
    required this.color,
    required this.icon,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  final Color color;
  final IconData icon;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: Colors.white, size: 18),
              const SizedBox(width: 8),
              Text(
                message,
                style:AppStyle.text14BoldWhite,
              ),
              if (actionLabel != null)
                TextButton(
                  onPressed: onAction,
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.white,
                    visualDensity: VisualDensity.compact,
                  ),
                  child: Text(actionLabel!),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
