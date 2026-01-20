import 'package:flutter/material.dart';
import '../../../core/app_colors.dart';
import '../../../core/app_constants.dart';

class InTransitView extends StatelessWidget {
  const InTransitView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Illustration
              Stack(
                alignment: Alignment.center,
                children: [
                 const Icon(Icons.inventory, size: 120, color: Color(0xFFFFCC80)),
                 Positioned(
                   bottom: 10,
                   child: CircleAvatar(
                     backgroundColor: const Color(0xFF333333),
                     radius: 20,
                     child: const Icon(Icons.close, color: Colors.white),
                   ),
                 )
                ],
              ),
              const SizedBox(height: 24),
              const Text(
                AppConstants.noInTransitLoad,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                AppConstants.postLoadSubtitle,
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
         Padding(
           padding: const EdgeInsets.only(bottom: 20),
           child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.add_box, color: Colors.amber),
                  label: const Text(AppConstants.postLoadButton),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryBlue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                    textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                    elevation: 4,
                    shadowColor: AppColors.primaryBlue.withValues(alpha: 0.4),
                  ),
                ),
         ),

        // Bottom Card
        const LoadHistoryCard(),
        const SizedBox(height: 16),
      ],
    );
  }
}

class LoadHistoryCard extends StatelessWidget {
  const LoadHistoryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(32),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: const Row(
          children: [
            Icon(Icons.history, color: Colors.black87),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                AppConstants.viewHistory,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black87),
          ],
        ),
      ),
    );
  }
}
