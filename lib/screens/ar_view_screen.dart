import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import '../models/furniture_item.dart';
import 'dart:async';
import 'package:camera/camera.dart';

class ARViewScreen extends StatefulWidget {
  final FurnitureItem furniture;
  final String selectedColor;

  const ARViewScreen({
    super.key,
    required this.furniture,
    required this.selectedColor,
  });

  @override
  State<ARViewScreen> createState() => _ARViewScreenState();
}

class _ARViewScreenState extends State<ARViewScreen> {
  bool _isLoading = true;
  String? _errorMessage;
  bool _cameraPermissionGranted = false;
  bool _arPlaced = false;

  CameraController? _cameraController;
  List<CameraDescription>? _cameras;

  double _scale = 1.0;
  double _baseScale = 1.0;
  Offset _position = Offset.zero;

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  Future<void> _initCamera() async {
    final status = await Permission.camera.request();

    if (!status.isGranted) {
      setState(() {
        _cameraPermissionGranted = false;
        _isLoading = false;
      });
      return;
    }
    _cameraPermissionGranted = true;

    _cameras = await availableCameras();
    _cameraController = CameraController(
      _cameras!.first,
      ResolutionPreset.high,
      enableAudio: false,
    );
    await _cameraController!.initialize();

    setState(() {
      _isLoading = false;
    });
    _showInstructions();
  }

  void _showInstructions() {
    Future.delayed(const Duration(milliseconds: 500), () {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Tap to place • Drag to move • Pinch to scale'),
          duration: Duration(seconds: 3),
          behavior: SnackBarBehavior.floating,
        ),
      );
    });
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text('AR View - ${widget.furniture.name}'),
        backgroundColor: Colors.black.withOpacity(0.5),
        elevation: 0,
        actions: [
          if (_arPlaced)
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () {
                setState(() {
                  _arPlaced = false;
                  _scale = 1.0;
                  _position = Offset.zero;
                });
              },
            ),
        ],
      ),
      extendBodyBehindAppBar: true,
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.white))
          : !_cameraPermissionGranted
              ? _permissionUI()
              : Stack(
                  children: [
                    /// 🔴 REAL CAMERA
                    if (_cameraController != null &&
                        _cameraController!.value.isInitialized)
                      CameraPreview(_cameraController!)
                    else
                      const Center(child: CircularProgressIndicator()),

                    /// GRID
                    CustomPaint(
                      size: Size.infinite,
                      painter: GridPainter(),
                    ),

                    /// FURNITURE
                    if (_arPlaced)
                      Positioned(
                        left: screenSize.width / 2 - 75 + _position.dx,
                        top: screenSize.height / 2 - 75 + _position.dy,
                        child: GestureDetector(
                          onScaleStart: (_) => _baseScale = _scale,
                          onScaleUpdate: (details) {
                            setState(() {
                              _position += details.focalPointDelta;
                              _scale =
                                  (_baseScale * details.scale).clamp(0.5, 3.0);
                            });
                          },
                          child: Transform.scale(
                            scale: _scale,
                            child: _furnitureWidget(),
                          ),
                        ),
                      ),

                    /// TAP TO PLACE
                    if (!_arPlaced)
                      GestureDetector(
                        onTapDown: (details) {
                          setState(() {
                            _arPlaced = true;
                            _position = details.localPosition -
                                Offset(
                                  screenSize.width / 2,
                                  screenSize.height / 2,
                                );
                          });
                        },
                        child: Container(
                          color: Colors.transparent,
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.touch_app,
                                    size: 60,
                                    color: Colors.white.withOpacity(0.7)),
                                const SizedBox(height: 16),
                                Text(
                                  'Tap anywhere to place',
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.white.withOpacity(0.7),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                    _infoCard(),
                  ],
                ),
    );
  }

  Widget _furnitureWidget() {
    return Container(
      width: 150,
      height: 150,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 20,
            spreadRadius: 5,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.network(
          widget.furniture.imageUrl,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => Container(
            color: Colors.grey.shade700,
            child: const Icon(Icons.chair, size: 80, color: Colors.white),
          ),
        ),
      ),
    );
  }

  Widget _infoCard() {
    return Positioned(
      bottom: 32,
      left: 16,
      right: 16,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.7),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.blue.withOpacity(0.3)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              widget.furniture.name,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Color: ${widget.selectedColor}',
              style: const TextStyle(color: Colors.white70, fontSize: 14),
            ),
            if (_arPlaced)
              const Padding(
                padding: EdgeInsets.only(top: 12),
                child: Text(
                  '✋ Drag • 🤏 Pinch',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _permissionUI() {
    return Center(
      child: ElevatedButton(
        onPressed: openAppSettings,
        child: const Text('Grant Camera Permission'),
      ),
    );
  }
}

/// ---------- GRID ----------
class GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.blue.withOpacity(0.2)
      ..strokeWidth = 1;

    const spacing = 50.0;

    for (double i = 0; i < size.width; i += spacing) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }
    for (double i = 0; i < size.height; i += spacing) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
    }
  }

  @override
  bool shouldRepaint(_) => false;
}
