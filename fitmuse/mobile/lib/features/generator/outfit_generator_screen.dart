import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/generation_job.dart';
import '../../models/outfit_idea.dart';
import '../../services/analytics_service.dart';
import '../../services/api_client.dart';
import '../../widgets/async_button.dart';

class OutfitGeneratorScreen extends ConsumerStatefulWidget {
  const OutfitGeneratorScreen({super.key});

  @override
  ConsumerState<OutfitGeneratorScreen> createState() => _OutfitGeneratorScreenState();
}

class _OutfitGeneratorScreenState extends ConsumerState<OutfitGeneratorScreen> {
  final _occasion = TextEditingController(text: 'Weekend hangout');
  final _budget = ValueNotifier<String>('mid');
  List<OutfitIdea> _outfits = const [];
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _occasion.dispose();
    _budget.dispose();
    super.dispose();
  }

  Future<void> _generate() async {
    setState(() {
      _loading = true;
      _error = null;
      _outfits = const [];
    });

    final api = ref.read(apiClientProvider);
    final analytics = ref.read(analyticsProvider);
    await analytics.outfitRequested();

    try {
      final job = await api.suggestOutfits({
        'profile': {
          'height_cm': 168,
          'weight_kg': 60,
          'body_shape': 'rectangle',
          'fav_colors': ['olive', 'cream'],
          'base_styles': ['streetwear'],
          'cultures': ['korean']
        },
        'context': {
          'occasion': _occasion.text,
          'budget': _budget.value,
          'num': 6
        }
      });

      final outfits = await _pollJob(job.id);
      setState(() => _outfits = outfits);
      await analytics.outfitSuccess();
    } catch (e) {
      setState(() => _error = e.toString());
      await analytics.outfitFailed();
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  Future<List<OutfitIdea>> _pollJob(String id) async {
    final api = ref.read(apiClientProvider);
    for (var i = 0; i < 20; i++) {
      await Future.delayed(const Duration(seconds: 2));
      final job = await api.getJob(id);
      if (job.status == 'done') {
        return job.outfits;
      }
      if (job.status == 'error') {
        throw Exception(job.error ?? 'Generation failed');
      }
    }
    throw Exception('Timed out');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI Stylist')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _occasion,
            decoration: const InputDecoration(labelText: 'Occasion'),
          ),
          const SizedBox(height: 8),
          ValueListenableBuilder(
            valueListenable: _budget,
            builder: (context, value, child) => DropdownButtonFormField<String>(
              value: value,
              decoration: const InputDecoration(labelText: 'Budget'),
              items: const [
                DropdownMenuItem(value: 'low', child: Text('Low')),
                DropdownMenuItem(value: 'mid', child: Text('Mid')),
                DropdownMenuItem(value: 'high', child: Text('High')),
              ],
              onChanged: (v) => _budget.value = v ?? 'mid',
            ),
          ),
          const SizedBox(height: 16),
          AsyncButton(onPressed: _generate, child: const Text('Generate looks')),
          if (_loading) ...[
            const SizedBox(height: 24),
            const LinearProgressIndicator(),
          ],
          if (_error != null) ...[
            const SizedBox(height: 16),
            Text(_error!, style: const TextStyle(color: Colors.red)),
          ],
          const SizedBox(height: 16),
          for (final outfit in _outfits) _OutfitCard(outfit: outfit),
        ],
      ),
    );
  }
}

class _OutfitCard extends StatelessWidget {
  const _OutfitCard({required this.outfit});

  final OutfitIdea outfit;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(outfit.title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            CachedNetworkImage(
              imageUrl: outfit.imageUrl,
              placeholder: (context, url) => const SizedBox(height: 200, child: Center(child: CircularProgressIndicator())),
              errorWidget: (context, url, error) => const SizedBox(height: 200, child: Icon(Icons.broken_image)),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: outfit.items
                  .map((item) => Chip(label: Text('${item.fit} ${item.color} ${item.type}')))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
