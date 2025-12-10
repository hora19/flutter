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
  bool isLoading = false;

  // Save QR using Android system file picker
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

  // Submit button action
  void submit() async {
    if (pickedScreenshot == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please upload a screenshot first.")),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    // Simulate upload delay
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      isLoading = false;
      pickedScreenshot = null;
      amountController.clear();
    });

    // Show success popup
    showDialog(
      // ignore: use_build_context_synchronously
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.check_circle, color: Colors.green, size: 60),
            SizedBox(height: 10),
            Text(
              "Sent Successfully",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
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
      body: Stack(
        children: [
          SingleChildScrollView(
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
                    "Make payment on this QR\nMake sure that amount should not be less than Rs. 10 and more than Rs. 1,00,000\nMake sure Enter Amount should equal to Transaction Amt",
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
                // Submit button
                SizedBox(
                  height: 50,
                  child: ElevatedButton(
                    onPressed: submit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                    child: const Text(
                      "Submit",
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
          if (isLoading)
            Container(
              // ignore: deprecated_member_use
              color: Colors.black.withOpacity(0.5),
              child: const Center(
                child: CircularProgressIndicator(color: Colors.white),
              ),
            ),
        ],
      ),
    );
  }
}
