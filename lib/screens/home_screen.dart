import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  File? _image;
  final TextEditingController _promptController = TextEditingController();
  String _suggestion = '';
  String _focalLength = '50mm';

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
        _generateSuggestions();
      });
    }
  }

  void _generateSuggestions() {
    // Demo suggestions in Michael Aldo's style
    setState(() {
      _suggestion = '''Suggested prompts in your style:\n\n1. Urban matte black and white cinematic. Soft clarity overall, extra definition on the dreadlocks. Strong vignette to center the light. Keep the jacket matte and grounded.\n\n2. Convert to cinematic monochrome with a plain textured grey wall. Add subtle 2009-style graffiti that feels quiet and poetic. Soft clarity, focused vignette.\n\n3. Keep the subject in matte black and white. Replace the background with a color-splashed Edo Japanese floral pattern mixed with graffiti energy. Soft overall clarity, strong dreadlock texture, cinematic vignette.\n\n4. More restrained version: soft matte black and white, minimal vignette, gentle texture on hair only.''';
    });
  }

  void _applyEdit() {
    // Placeholder for AI edit integration
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Applying edit with prompt: ${_promptController.text} | Focal: $_focalLength')),
    );
    // In production: call AI image API with the prompt and image
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Vocal Edit'),
        backgroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton.icon(
              onPressed: _pickImage,
              icon: const Icon(Icons.upload),
              label: const Text('Upload Photo'),
            ),
            const SizedBox(height: 16),
            if (_image != null)
              Image.file(_image!, height: 300, fit: BoxFit.contain),
            const SizedBox(height: 16),
            if (_suggestion.isNotEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(_suggestion, style: const TextStyle(fontSize: 14)),
                ),
              ),
            const SizedBox(height: 16),
            TextField(
              controller: _promptController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Edit Prompt (or speak)',
                hintText: 'e.g. Cinematic matte black and white monochrome, more clarity on dreadlocks, vignette to center light...',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const Text('Focal Length: '),
                DropdownButton<String>(
                  value: _focalLength,
                  items: ['50mm', '200mm'].map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      _focalLength = newValue!;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _applyEdit,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.grey.shade800),
              child: const Text('Apply Edit'),
            ),
            const SizedBox(height: 24),
            const Text(
              'Style Profile: Michael Aldo - Cinematic matte B&W, selective clarity on textures (dreadlocks), urban matte finishes, vignette focus, creative background rewrites.',
              style: TextStyle(fontStyle: FontStyle.italic, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
