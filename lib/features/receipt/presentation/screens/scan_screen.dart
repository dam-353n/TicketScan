import 'dart:io';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:permission_handler/permission_handler.dart';
import '../providers/receipts_controller.dart';

class ScanScreen extends ConsumerStatefulWidget {
  const ScanScreen({super.key});

  @override
  ConsumerState<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends ConsumerState<ScanScreen> {
  final _picker = ImagePicker();
  bool _busy = false;

  Future<void> _process(File file) async {
    setState(() => _busy = true);
    try {
      final id = await ref.read(receiptsControllerProvider.notifier).scanAndAdd(file);
   
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Ticket agregado')));
      context.pop(id);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error OCR: $e')));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _scanFromCamera() async {
    await ensureMediaPermissions();
    final img = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 90,
    );
    if (img == null) return;
    await _process(File(img.path));
  }

  Future<void> _scanFromGallery() async {
    await ensureMediaPermissions();
    final img = await _picker.pickImage(source: ImageSource.gallery);
    if (img == null) return;
    await _process(File(img.path));
  }

  Future<void> ensureMediaPermissions() async {
    // Cámara
    final cam = await Permission.camera.request();
    if (!cam.isGranted) {
      throw 'Permiso de cámara denegado';
    }

    // Galería / Fotos
    if (Platform.isAndroid) {
      // En Android 13+ el plugin mapea READ_MEDIA_IMAGES a Permission.photos.
      final photos = await Permission.photos.request(); // API 33+
      // Para compatibilidad con <= 32:
      final storage = await Permission.storage.request(); // API 32-
      if (!photos.isGranted && !storage.isGranted) {
        throw 'Permiso para leer fotos/almacenamiento denegado';
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Escanear ticket')),
      body: Center(
        child: _busy
            ? const CircularProgressIndicator()
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed: _scanFromCamera,
                    icon: const Icon(Icons.photo_camera),
                    label: const Text('Tomar foto'),
                  ),
                  const SizedBox(height: 16),
                  OutlinedButton.icon(
                    onPressed: _scanFromGallery,
                    icon: const Icon(Icons.photo_library),
                    label: const Text('Seleccionar de galería'),
                  ),
                ],
              ),
      ),
    );
  }
}
