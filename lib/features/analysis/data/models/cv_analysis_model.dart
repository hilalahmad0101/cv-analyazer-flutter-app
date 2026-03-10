class CVAnalysis {
  final int score;
  final String status; // High, Medium, Low
  final List<String> skills;
  final List<String> keywords;
  final String atsReadability;
  final List<Map<String, String>> suggestions;
  final String? fileName;
  final DateTime? date;

  CVAnalysis({
    required this.score,
    required this.status,
    required this.skills,
    required this.keywords,
    required this.atsReadability,
    required this.suggestions,
    this.fileName,
    this.date,
  });

  factory CVAnalysis.fromJson(Map<String, dynamic> json) {
    return CVAnalysis(
      score: json['score'] ?? 0,
      status: json['status'] ?? 'Low',
      skills: List<String>.from(json['skills'] ?? []),
      keywords: List<String>.from(json['keywords'] ?? []),
      atsReadability: json['atsReadability'] ?? 'Not Checked',
      suggestions: List<Map<String, String>>.from(
        (json['suggestions'] ?? []).map((e) => Map<String, String>.from(e)),
      ),
      fileName: json['fileName'],
      date: json['date'] != null ? DateTime.parse(json['date']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'score': score,
      'status': status,
      'skills': skills,
      'keywords': keywords,
      'atsReadability': atsReadability,
      'suggestions': suggestions,
      'fileName': fileName,
      'date': date?.toIso8601String(),
    };
  }
}
