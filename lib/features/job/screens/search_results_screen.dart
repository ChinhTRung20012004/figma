import 'package:flutter/material.dart';

import 'package:app_dart/features/job/screens/job_detail_screen.dart';
import 'package:app_dart/core/models/job_model.dart';
import 'package:app_dart/features/job/services/job_service.dart';

class SearchResultsScreen extends StatefulWidget {
  final String query;
  final String? location;
  final String? salary;
  final String? category;
  final String? experience;
  final String? employmentTypes;
  final double? minSalary;
  final double? maxSalary;

  const SearchResultsScreen({
    Key? key,
    required this.query,
    this.location,
    this.salary,
    this.category,
    this.experience,
    this.employmentTypes,
    this.minSalary,
    this.maxSalary,
  }) : super(key: key);

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen> {
  late Future<List<JobData>> _futureJobs;
  late Future<List<JobData>> _suggestedJobs;

  @override
  void initState() {
    super.initState();
    _futureJobs = _loadFilteredJobs();
    _suggestedJobs = _loadSuggestedJobs();
  }

  Future<List<JobData>> _loadFilteredJobs() async {
    final jobs = await JobService.fetchJobs();
    return jobs.where(_matchesFilters).toList();
  }

  Future<List<JobData>> _loadSuggestedJobs() async {
    final jobs = await JobService.fetchJobs();
    final scored = jobs
        .map((job) => MapEntry(job, _scoreJob(job)))
        .where((entry) => entry.value > 0)
        .toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return scored.map((entry) => entry.key).take(5).toList();
  }

  String _normalizeSearchText(String value) {
    final text = value.toLowerCase().trim();
    if (text.isEmpty) return '';

    const replacements = <String, String>{
      'à': 'a',
      'á': 'a',
      'ạ': 'a',
      'ả': 'a',
      'ã': 'a',
      'â': 'a',
      'ầ': 'a',
      'ấ': 'a',
      'ậ': 'a',
      'ẩ': 'a',
      'ẫ': 'a',
      'ă': 'a',
      'ằ': 'a',
      'ắ': 'a',
      'ặ': 'a',
      'ẳ': 'a',
      'ẵ': 'a',
      'è': 'e',
      'é': 'e',
      'ẹ': 'e',
      'ẻ': 'e',
      'ẽ': 'e',
      'ê': 'e',
      'ề': 'e',
      'ế': 'e',
      'ệ': 'e',
      'ể': 'e',
      'ễ': 'e',
      'ì': 'i',
      'í': 'i',
      'ị': 'i',
      'ỉ': 'i',
      'ĩ': 'i',
      'ò': 'o',
      'ó': 'o',
      'ọ': 'o',
      'ỏ': 'o',
      'õ': 'o',
      'ô': 'o',
      'ồ': 'o',
      'ố': 'o',
      'ộ': 'o',
      'ổ': 'o',
      'ỗ': 'o',
      'ơ': 'o',
      'ờ': 'o',
      'ớ': 'o',
      'ợ': 'o',
      'ở': 'o',
      'ỡ': 'o',
      'ù': 'u',
      'ú': 'u',
      'ụ': 'u',
      'ủ': 'u',
      'ũ': 'u',
      'ư': 'u',
      'ừ': 'u',
      'ứ': 'u',
      'ự': 'u',
      'ử': 'u',
      'ữ': 'u',
      'ỳ': 'y',
      'ý': 'y',
      'ỵ': 'y',
      'ỷ': 'y',
      'ỹ': 'y',
      'đ': 'd',
    };

    var normalized = text;
    replacements.forEach((source, target) {
      normalized = normalized.replaceAll(source, target);
    });

    normalized = normalized.replaceAll(RegExp(r'[^a-z0-9]+'), ' ');
    return normalized.replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  bool _containsSearchText(String source, String query) {
    final normalizedSource = _normalizeSearchText(source);
    final normalizedQuery = _normalizeSearchText(query);
    if (normalizedQuery.isEmpty) return true;
    return normalizedSource.contains(normalizedQuery);
  }

  double? _salaryBound(String salaryText) {
    final numbers = RegExp(r'\d[\d.,]*').allMatches(salaryText).map((m) => m.group(0) ?? '').toList();
    if (numbers.isEmpty) return null;

    final parsed = numbers
        .map((value) {
          final cleaned = value.replaceAll(RegExp(r'[,\.](?=\d{3}(\D|$))'), '');
          final normalized = cleaned.replaceAll(',', '.');
          return double.tryParse(normalized);
        })
        .whereType<double>()
        .toList();

    if (parsed.isEmpty) return null;
    final normalized = parsed.any((value) => value > 1000) ? parsed.map((value) => value / 1000000).toList() : parsed;
    return normalized.first;
  }

  bool _matchesFilters(JobData job) {
    final keyword = _normalizeSearchText(widget.query);
    final location = _normalizeSearchText(widget.location ?? '');
    final salary = _normalizeSearchText(widget.salary ?? '');
    final category = _normalizeSearchText(widget.category ?? '');
    final experience = _normalizeSearchText(widget.experience ?? '');
    final employmentTypes = (widget.employmentTypes ?? '')
        .split(',')
        .map((value) => _normalizeSearchText(value))
        .where((value) => value.isNotEmpty)
        .toSet();

    final title = job.title;
    final company = job.company;
    final rowLocation = job.location;
    final rowSalary = job.salary;
    final rowCategory = job.category;

    if (keyword.isNotEmpty && ![
      title,
      company,
      rowLocation,
      rowCategory,
      '$title $rowCategory',
    ].any((value) => _containsSearchText(value, keyword))) {
      return false;
    }

    if (location.isNotEmpty && location != 'toan quoc') {
      if (!_containsSearchText(rowLocation, location)) {
        return false;
      }
    }

    if (category.isNotEmpty && !_containsSearchText(rowCategory, category)) {
      return false;
    }

    if (experience.isNotEmpty) {
      final experienceText = _normalizeSearchText('$title $rowCategory');
      if (experience == 'khong yeu cau' || experience == '0 1 nam') {
        if (!(experienceText.contains('junior') || experienceText.contains('fresher') || experienceText.contains('intern') || experienceText.contains('entry'))) {
          return false;
        }
      } else if (experience == '1 3 nam') {
        if (!(experienceText.contains('mid') || experienceText.contains('junior'))) {
          return false;
        }
      } else if (experience == '3 5 nam' || experience == '5 nam') {
        if (!(experienceText.contains('senior') || experienceText.contains('lead') || experienceText.contains('manager') || experienceText.contains('principal'))) {
          return false;
        }
      } else if (!experienceText.contains(experience)) {
        return false;
      }
    }

    if (employmentTypes.isNotEmpty) {
      final normalizedEmploymentType = _normalizeSearchText(job.category);
      if (!employmentTypes.any((type) => normalizedEmploymentType.contains(type))) {
        return false;
      }
    }

    if (widget.minSalary != null || widget.maxSalary != null || salary.isNotEmpty) {
      final salaryMin = _salaryBound(rowSalary);
      if (salaryMin == null) {
        return false;
      }

      final filterMin = widget.minSalary ?? salaryMin;
      final filterMax = widget.maxSalary ?? salaryMin;
      if (salaryMin < filterMin || salaryMin > filterMax) {
        return false;
      }
    }

    return true;
  }

  int _scoreJob(JobData job) {
    var score = 0;
    final keyword = _normalizeSearchText(widget.query);
    final location = _normalizeSearchText(widget.location ?? '');
    final salary = _normalizeSearchText(widget.salary ?? '');
    final category = _normalizeSearchText(widget.category ?? '');
    final experience = _normalizeSearchText(widget.experience ?? '');

    final title = job.title;
    final company = job.company;
    final rowLocation = job.location;
    final rowSalary = job.salary;
    final rowCategory = job.category;
    final combined = '$title $company $rowLocation $rowCategory';

    if (keyword.isNotEmpty) {
      if (_containsSearchText(title, keyword)) score += 4;
      if (_containsSearchText(company, keyword)) score += 3;
      if (_containsSearchText(rowLocation, keyword)) score += 2;
      if (_containsSearchText(rowCategory, keyword)) score += 2;
      if (_containsSearchText(combined, keyword)) score += 2;
    }

    if (location.isNotEmpty && _containsSearchText(rowLocation, location)) score += 4;
    if (category.isNotEmpty && _containsSearchText(rowCategory, category)) score += 3;
    if (experience.isNotEmpty) {
      final experienceText = _normalizeSearchText('$title $rowCategory');
      if (experience == 'khong yeu cau' || experience == '0 1 nam') {
        if (experienceText.contains('junior') || experienceText.contains('fresher') || experienceText.contains('intern') || experienceText.contains('entry')) {
          score += 3;
        }
      } else if (experience == '1 3 nam') {
        if (experienceText.contains('mid') || experienceText.contains('junior')) score += 3;
      } else if (experience == '3 5 nam' || experience == '5 nam') {
        if (experienceText.contains('senior') || experienceText.contains('lead') || experienceText.contains('manager') || experienceText.contains('principal')) score += 3;
      }
    }

    if (salary.isNotEmpty || widget.minSalary != null || widget.maxSalary != null) {
      final salaryMin = _salaryBound(rowSalary);
      if (salaryMin != null) {
        final min = widget.minSalary;
        final max = widget.maxSalary;
        if (min != null && salaryMin >= min) score += 2;
        if (max != null && salaryMin <= max) score += 2;
      }
    }

    return score;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Kết quả tìm kiếm: ${widget.query.isEmpty ? 'Tất cả' : widget.query}'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                _futureJobs = _loadFilteredJobs();
              });
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: FutureBuilder<List<JobData>>(
        future: _futureJobs,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }

          final jobs = snapshot.data ?? <JobData>[];
          if (jobs.isEmpty) {
            return FutureBuilder<List<JobData>>(
              future: _suggestedJobs,
              builder: (context, suggestedSnapshot) {
                final suggestions = suggestedSnapshot.data ?? <JobData>[];

                return ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFF),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFD8E6FF)),
                      ),
                      child: const Text(
                        'Không có kết quả khớp 100% với bộ lọc này. Mình đang gợi ý các công việc gần đúng nhất bên dưới.',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                    const SizedBox(height: 16),
                    if (suggestions.isEmpty)
                      const Center(child: Text('Không tìm thấy công việc phù hợp'))
                    else
                      ...suggestions.map((job) => _buildResultCard(context, job)),
                  ],
                );
              },
            );
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (widget.location != null || widget.salary != null || widget.category != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      if (widget.location != null && widget.location!.isNotEmpty)
                        Chip(label: Text(widget.location!)),
                      if (widget.salary != null && widget.salary!.isNotEmpty)
                        Chip(label: Text(widget.salary!)),
                      if (widget.category != null && widget.category!.isNotEmpty)
                        Chip(label: Text(widget.category!)),
                      if (widget.experience != null && widget.experience!.isNotEmpty)
                        Chip(label: Text(widget.experience!)),
                      if (widget.employmentTypes != null && widget.employmentTypes!.isNotEmpty)
                        Chip(label: Text(widget.employmentTypes!)),
                      if (widget.minSalary != null || widget.maxSalary != null)
                        Chip(label: Text('${widget.minSalary?.toStringAsFixed(0) ?? '0'} - ${widget.maxSalary?.toStringAsFixed(0) ?? '50'} triệu')),
                    ],
                  ),
                ),
              ...jobs.map((job) => _buildResultCard(context, job)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildResultCard(BuildContext context, JobData job) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[200]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute<void>(builder: (_) => JobDetailScreen(job: job)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.orange[100],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.business, color: Colors.orange),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(job.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                      Text(job.company, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                    ],
                  ),
                ),
                Icon(job.isSaved ? Icons.bookmark : Icons.bookmark_border, color: job.isSaved ? Colors.amber : Colors.grey),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.location_on, size: 16, color: Colors.grey),
                const SizedBox(width: 4),
                Text(job.location, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                const SizedBox(width: 16),
                const Icon(Icons.attach_money, size: 16, color: Colors.green),
                const SizedBox(width: 4),
                Text(job.salary, style: const TextStyle(fontSize: 12, color: Colors.green)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

