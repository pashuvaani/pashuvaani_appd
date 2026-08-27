import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/helpers.dart';

class VideoCallScreen extends StatefulWidget {
  const VideoCallScreen({super.key});

  @override
  State<VideoCallScreen> createState() => _VideoCallScreenState();
}

class _VideoCallScreenState extends State<VideoCallScreen> {
  bool _isMuted = false;
  bool _isCameraOff = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101820),
      body: SafeArea(
        child: Stack(
          children: [
            // Video Stream Viewport Simulation
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 110,
                    height: 110,
                    decoration: const BoxDecoration(
                      color: AppColors.primaryDeepGreen,
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: Text('👨‍⚕️', style: TextStyle(fontSize: 54)),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Dr. Ramesh Patel',
                    style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.primaryGreen,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text('Connecting Tele-Vet Video Stream...', style: TextStyle(color: Colors.white, fontSize: 12)),
                  ),
                ],
              ),
            ),
            // User Local Self View (Pip)
            Positioned(
              right: 16,
              top: 16,
              child: Container(
                width: 100,
                height: 140,
                decoration: BoxDecoration(
                  color: Colors.grey.shade900,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.brightAqua, width: 2),
                ),
                child: Center(
                  child: Text(
                    _isCameraOff ? '📷 Off' : '🐮 Gauri',
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ),
            ),
            // Action Control Bar
            Positioned(
              bottom: 30,
              left: 20,
              right: 20,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.8),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: AppColors.borderDivider.withValues(alpha: 0.2)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                      icon: Icon(_isMuted ? Icons.mic_off_rounded : Icons.mic_rounded, color: Colors.white),
                      onPressed: () => setState(() => _isMuted = !_isMuted),
                    ),
                    IconButton(
                      icon: Icon(_isCameraOff ? Icons.videocam_off_rounded : Icons.videocam_rounded, color: Colors.white),
                      onPressed: () => setState(() => _isCameraOff = !_isCameraOff),
                    ),
                    FloatingActionButton(
                      mini: true,
                      backgroundColor: AppColors.emergencyRed,
                      onPressed: () {
                        Helpers.showSnackBar(context, 'Consultation ended. Prescription generated in Health Records.');
                        Navigator.pop(context);
                      },
                      child: const Icon(Icons.call_end_rounded, color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
