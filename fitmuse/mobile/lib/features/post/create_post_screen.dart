import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../models/post.dart';
import '../../services/analytics_service.dart';
import '../../services/api_client.dart';
import '../../widgets/async_button.dart';

class CreatePostScreen extends ConsumerStatefulWidget {
  const CreatePostScreen({super.key});

  @override
  ConsumerState<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends ConsumerState<CreatePostScreen> {
  final _caption = TextEditingController();
  File? _image;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: ImageSource.gallery, maxWidth: 1600);
    if (file != null) {
      setState(() => _image = File(file.path));
    }
  }

  Future<void> _submit() async {
    final api = ref.read(apiClientProvider);
    final analytics = ref.read(analyticsProvider);
    final payload = CreatePostPayload(caption: _caption.text, imageUrl: 'https://example.com/demo.jpg');
    await api.createPost(payload);
    await analytics.postCreated();
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create post')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _caption,
            maxLines: 3,
            decoration: const InputDecoration(labelText: 'Caption'),
          ),
          const SizedBox(height: 16),
          if (_image != null)
            Image.file(_image!, height: 200, fit: BoxFit.cover)
          else
            Container(
              height: 200,
              color: Colors.grey.shade200,
              child: const Center(child: Text('Select an image')),
            ),
          const SizedBox(height: 8),
          ElevatedButton(onPressed: _pickImage, child: const Text('Choose image')),
          const SizedBox(height: 24),
          AsyncButton(onPressed: _submit, child: const Text('Post')),
        ],
      ),
    );
  }
}
