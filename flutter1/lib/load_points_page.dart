import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:file_saver/file_saver.dart';

class LoadPointsPage extends StatefulWidget {
  const LoadPointsPage({super.key});

  @override
  State<LoadPointsPage> createState() => _LoadPointsPageState();
}

class _LoadPointsPageState extends State<LoadPointsPage> {
  final TextEditingController amountController = TextEditingController();
  File? pickedScreenshot;

  // Save QR using Android system file picker (works on Android 10-15)
  Future<void> downloadQR() async {
    try {
      final byteData = await rootBundle.load('assets/qr_code.png');
      final bytes = byteData.buffer.asUint8List();

      await FileSaver.instance.saveFile(
        name: "qr_code",
        bytes: bytes,
        ext: "png",
        mimeType: MimeType.png,
      );

      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('QR saved successfully!')),
      );
    } catch (e) {
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  // Pick screenshot from gallery
  Future<void> pickScreenshot() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        pickedScreenshot = File(image.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Load Points"),
        backgroundColor: const Color.fromARGB(255, 107, 32, 107),
        actions: const [
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Row(
              children: [
                Icon(Icons.add),
                SizedBox(width: 5),
                Text("0 Points"),
              ],
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
                "Make payment on this QR\nMake sure that amount should not be less than Rs. 10 and more than Rs. 1,00,000",
                style: TextStyle(color: Colors.black87),
              ),
            ),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.shade800,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
                "Total Won Points\nOnly won points can be withdrawn",
                style: TextStyle(color: Colors.white, fontSize: 16),
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 20),

            // QR container
            Container(
              height: 200,
              color: Colors.grey.shade300,
              child: Center(
                child: Image.asset('assets/qr_code.png', fit: BoxFit.contain),
              ),
            ),

            const SizedBox(height: 10),

            TextButton.icon(
              onPressed: downloadQR,
              icon: const Icon(Icons.download, color: Colors.pink),
              label: const Text(
                "Download QR",
                style: TextStyle(color: Colors.pink),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Enter Amount",
              ),
            ),

            const SizedBox(height: 20),

            // Screenshot upload container
            GestureDetector(
              onTap: pickScreenshot,
              child: Container(
                height: 100,
                color: Colors.grey.shade200,
                child: Center(
                  child: pickedScreenshot != null
                      ? Image.file(pickedScreenshot!, fit: BoxFit.cover)
                      : const Text("Upload Screenshot"),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purpleAccent,
                    ),
                    child: const Text("Load via Khatti"),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                    child: const Text("Load Points"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
