import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../models/profile.dart';
import '../../services/api_client.dart';
import '../../services/analytics_service.dart';
import '../../widgets/async_button.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _displayName = TextEditingController();
  final _height = TextEditingController(text: '168');
  final _weight = TextEditingController(text: '60');
  String _bodyShape = 'rectangle';
  final _cultures = <String>{'korean'};

  @override
  void dispose() {
    _displayName.dispose();
    _height.dispose();
    _weight.dispose();
    super.dispose();
  }

  Future<void> _complete() async {
    if (!_formKey.currentState!.validate()) return;
    final api = ref.read(apiClientProvider);
    final analytics = ref.read(analyticsProvider);
    final profile = Profile(
      userId: 'me',
      displayName: _displayName.text,
      heightCm: int.parse(_height.text),
      weightKg: double.parse(_weight.text),
      bodyShape: _bodyShape,
      favColors: const ['olive', 'cream'],
      baseStyles: const ['streetwear'],
      cultures: _cultures.toList(),
      avatarUrl: null,
      bio: null,
      skinTone: null,
    );
    await api.updateProfile(profile);
    await analytics.onboardingCompleted();
    if (mounted) {
      context.go('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tell us about you')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _displayName,
              decoration: const InputDecoration(labelText: 'Display name'),
              validator: (value) => value == null || value.isEmpty ? 'Required' : null,
            ),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _height,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Height (cm)'),
                    validator: (value) => value == null || value.isEmpty ? 'Required' : null,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    controller: _weight,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Weight (kg)'),
                    validator: (value) => value == null || value.isEmpty ? 'Required' : null,
                  ),
                ),
              ],
            ),
            DropdownButtonFormField<String>(
              value: _bodyShape,
              decoration: const InputDecoration(labelText: 'Body shape'),
              items: const [
                DropdownMenuItem(value: 'triangle', child: Text('Triangle')),
                DropdownMenuItem(value: 'inverted', child: Text('Inverted Triangle')),
                DropdownMenuItem(value: 'rectangle', child: Text('Rectangle')),
                DropdownMenuItem(value: 'oval', child: Text('Oval')),
                DropdownMenuItem(value: 'hourglass', child: Text('Hourglass')),
              ],
              onChanged: (value) => setState(() => _bodyShape = value ?? 'rectangle'),
            ),
            Wrap(
              spacing: 8,
              children: ['korean', 'american', 'japanese', 'french'].map((culture) {
                final selected = _cultures.contains(culture);
                return FilterChip(
                  label: Text(culture),
                  selected: selected,
                  onSelected: (value) {
                    setState(() {
                      if (value) {
                        _cultures.add(culture);
                      } else {
                        _cultures.remove(culture);
                      }
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            AsyncButton(onPressed: _complete, child: const Text('Continue')),
          ],
        ),
      ),
    );
  }
}
