import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'match_data.dart';

class UploadResultPage extends StatefulWidget {
  final MatchData match;
  final VoidCallback onUploadComplete; // notify Pending Room
  const UploadResultPage({super.key, required this.match, required this.onUploadComplete});

  @override
  State<UploadResultPage> createState() => _UploadResultPageState();
}

class _UploadResultPageState extends State<UploadResultPage> {
  final ImagePicker _picker = ImagePicker();
  List<XFile> selectedImages = [];

  Future<void> _pickImages() async {
    final List<XFile>? images = await _picker.pickMultiImage();
    if (images != null) {
      if (images.length > 3) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("You can select only 3 images.")),
        );
      }

      setState(() {
        selectedImages = images.take(3).toList();
      });
    }
  }

  void _submitResult() {
    if (selectedImages.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select images first.")),
      );
      return;
    }

    // Mark match as uploaded to remove Upload button in Pending Room
    setState(() {
      widget.match.hasUploaded = true;
    });

    // Call callback to update Pending Room UI
    widget.onUploadComplete();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Result uploaded successfully!")),
    );

    // Close the page after upload
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Upload Result")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Uploading result for Room ${widget.match.inGameName}",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.green[200],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                "🎉 Congrats on your win!",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 20),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Upload these Assets",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text("1. Upload Screenshot Created Room or Joined Room by You. (${widget.match.inGameName})"),
                  const SizedBox(height: 5),
                  const Text(
                      "2. Upload Screenshot including victory and round wins by You and Opponent."),
                  const SizedBox(height: 5),
                  const Text("3. Upload screenshot from history."),
                  const SizedBox(height: 15),

                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.yellow[200],
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: const Text(
                      "⚠️ Uploading fake Screenshot may lead to player points deduction and bans.",
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: const Text(
                      "Giving Real and Honest Result (If you lose and press Lose, may lead to better response from app).",
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                  const SizedBox(height: 20),

                  if (selectedImages.isNotEmpty)
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: selectedImages
                          .map((img) => Image.file(
                                File(img.path),
                                width: 100,
                                height: 100,
                                fit: BoxFit.cover,
                              ))
                          .toList(),
                    ),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.upload_file),
                  label: const Text("Pick Images"),
                  onPressed: widget.match.hasUploaded ? null : _pickImages,
                ),
              ),
              const SizedBox(width: 10),
              if (selectedImages.isNotEmpty)
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.check),
                    label: const Text("Submit Result"),
                    onPressed: _submitResult,
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
