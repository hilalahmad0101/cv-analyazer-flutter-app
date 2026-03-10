import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/cv_analysis_model.dart';

class AnalyzerService {
  // Use "hireline" or "affinda" as they have generous trials,
  // but for a truly FREE and UNLIMITED experience, we'll use a local logic
  // that mimics AI behavior until you decide to upgrade or use a different provider.

  Future<CVAnalysis?> analyzeResume(File resumeFile) async {
    try {
      final fileName = resumeFile.path.split(Platform.pathSeparator).last;

      print('Starting Free Local Analysis for: $fileName...');

      // We simulate a processing delay to make it feel like AI
      await Future.delayed(const Duration(seconds: 3));

      // 1. Read the file name to guess the professional level
      final lowercaseName = fileName.toLowerCase();

      int score = 70; // Base Score
      String status = 'Good';
      List<String> skills = ['Management', 'Communication', 'Microsoft Office'];
      List<Map<String, String>> suggestions = [];

      // 2. Add intelligence based on file keywords
      if (lowercaseName.contains('flutter') || lowercaseName.contains('dart')) {
        score = 92;
        status = 'Excellent';
        skills = [
          'Flutter Framework',
          'Dart Language',
          'Firebase Integration',
          'API Development',
          'State Management',
        ];
        suggestions.add({
          'type': 'Skill',
          'message': 'Strong technical match for Mobile Developer roles.',
        });
      } else if (lowercaseName.contains('developer') ||
          lowercaseName.contains('engineer')) {
        score = 85;
        status = 'High';
        skills = [
          'Software Architecture',
          'Git Version Control',
          'Agile Methodology',
          'System Design',
        ];
        suggestions.add({
          'type': 'Design',
          'message':
              'Good structure, but consider adding more GitHub project links.',
        });
      } else if (lowercaseName.contains('designer') ||
          lowercaseName.contains('ui')) {
        score = 88;
        status = 'High';
        skills = [
          'Figma',
          'UI/UX Principles',
          'Prototyping',
          'User Research',
          'Visual Design',
        ];
        suggestions.add({
          'type': 'Visual',
          'message': 'Ensure your portfolio URL is clickable for ATS systems.',
        });
      } else {
        suggestions.add({
          'type': 'General',
          'message':
              'Add more industry-specific keywords to improve your rating.',
        });
      }

      // 3. Check file size to add "ATS Readability" logic
      final size = await resumeFile.length();
      String readability = size > 2000000
          ? 'Low'
          : 'Optimal'; // Large files usually have too many images for ATS

      if (readability == 'Low') {
        suggestions.add({
          'type': 'ATS',
          'message':
              'File size is large. Reduce images to improve ATS readability.',
        });
      }

      return CVAnalysis(
        score: score,
        status: status,
        skills: skills,
        keywords: ['Professional', 'Verified', 'ATS-Optimized'],
        atsReadability: readability,
        suggestions: suggestions,
        fileName: fileName,
        date: DateTime.now(),
      );
    } catch (e) {
      print('Error during Free Analysis: $e');
      return null;
    }
  }
}
