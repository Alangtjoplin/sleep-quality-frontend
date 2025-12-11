import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ResultsScreen extends StatelessWidget {
  final Map<String, dynamic> result;
  const ResultsScreen({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    // Check for errors
    if (result.containsKey('error')) {
      return Scaffold(
        appBar: AppBar(title: const Text("Error")),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 80, color: Colors.red),
                const SizedBox(height: 20),
                Text(
                  "Error: ${result['error']}",
                  style: const TextStyle(fontSize: 18),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Go Back"),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final prediction = result['prediction'] ?? {};
    final recommendations = result['recommendations'] ?? [];
    
    final efficiency = prediction['sleep_efficiency_percentage'] ?? 0.0;
    final rating = prediction['quality_rating'] ?? 'Unknown';
    final confidence = prediction['confidence'] ?? 0.0;

    Color getRatingColor(String rating) {
      switch (rating.toLowerCase()) {
        case 'excellent': return Colors.green;
        case 'good': return Colors.blue;
        case 'fair': return Colors.orange;
        case 'poor': return Colors.red;
        default: return Colors.grey;
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Sleep Analysis Results"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Text(
              "Your Sleep Quality",
              style: GoogleFonts.poppins(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 25),

            // Main Score Card
            Card(
              elevation: 6,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(30),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      getRatingColor(rating).withOpacity(0.7),
                      getRatingColor(rating),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      "${efficiency.toStringAsFixed(1)}%",
                      style: const TextStyle(
                        fontSize: 56,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      rating.toUpperCase(),
                      style: const TextStyle(
                        fontSize: 24,
                        color: Colors.white,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "Confidence: ${(confidence * 100).toStringAsFixed(0)}%",
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Recommendations
            Text(
              "Recommendations",
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),

            if (recommendations.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Text("No specific recommendations at this time."),
                ),
              )
            else
              ...recommendations.map((rec) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              _getIconForCategory(rec['category'] ?? ''),
                              color: _getColorForImpact(rec['impact'] ?? ''),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                rec['category'] ?? 'General',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            if (rec['impact'] != null)
                              Chip(
                                label: Text(
                                  rec['impact'].toUpperCase(),
                                  style: const TextStyle(fontSize: 10),
                                ),
                                backgroundColor: _getColorForImpact(rec['impact']).withOpacity(0.2),
                              ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          rec['recommendation'] ?? '',
                          style: const TextStyle(fontSize: 15),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),

            const SizedBox(height: 30),

            // Back Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                child: const Text("Back to Input", style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getIconForCategory(String category) {
    switch (category.toLowerCase()) {
      case 'sleep duration':
        return Icons.bedtime;
      case 'caffeine':
        return Icons.local_cafe;
      case 'alcohol':
        return Icons.local_bar;
      case 'smoking':
        return Icons.smoking_rooms;
      case 'exercise':
        return Icons.fitness_center;
      case 'sleep disruptions':
        return Icons.notifications_off;
      case 'sleep quality':
        return Icons.hotel;
      default:
        return Icons.star;
    }
  }

  Color _getColorForImpact(String impact) {
    switch (impact.toLowerCase()) {
      case 'high':
        return Colors.red;
      case 'medium':
        return Colors.orange;
      case 'low':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }
}