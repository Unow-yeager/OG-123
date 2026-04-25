import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:project_og/core/constants/app_constants.dart';
import 'package:project_og/presentation/providers/app_providers.dart';
import 'package:project_og/presentation/widgets/custom_widgets.dart';

class ReportIssueScreen extends ConsumerStatefulWidget {
  const ReportIssueScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<ReportIssueScreen> createState() => _ReportIssueScreenState();
}

class _ReportIssueScreenState extends ConsumerState<ReportIssueScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  String _selectedCategory = 'Infrastructure';
  String _selectedPriority = 'medium';
  String _selectedDistrict = 'Select District';
  List<String> _imageUrls = [];

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: 'Report an Issue',
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                CustomTextField(
                  label: 'Issue Title',
                  hintText: 'What is the issue?',
                  controller: _titleController,
                  maxLength: 100,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a title';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Description
                CustomTextField(
                  label: 'Description',
                  hintText: 'Describe the issue in detail...',
                  controller: _descriptionController,
                  maxLines: 5,
                  maxLength: 500,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please describe the issue';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Category
                _buildDropdown(
                  label: 'Category',
                  value: _selectedCategory,
                  items: [
                    'Infrastructure',
                    'Health',
                    'Education',
                    'Safety',
                    'Other',
                  ],
                  onChanged: (value) {
                    setState(
                      () => _selectedCategory = value ?? _selectedCategory,
                    );
                  },
                ),
                const SizedBox(height: 16),

                // Priority
                _buildDropdown(
                  label: 'Priority',
                  value: _selectedPriority,
                  items: ['low', 'medium', 'high', 'critical'],
                  onChanged: (value) {
                    setState(
                      () => _selectedPriority = value ?? _selectedPriority,
                    );
                  },
                ),
                const SizedBox(height: 16),

                // District
                ref.watch(districtsProvider).when(
                      data: (districts) => _buildDropdown(
                        label: 'District',
                        value: _selectedDistrict,
                        items: districts.map((d) => d.name).toList(),
                        onChanged: (value) {
                          setState(
                            () =>
                                _selectedDistrict = value ?? _selectedDistrict,
                          );
                        },
                      ),
                      loading: () => const CircularProgressIndicator(),
                      error: (_, __) => const SizedBox.shrink(),
                    ),
                const SizedBox(height: 16),

                // Image Upload
                _buildImageSection(),
                const SizedBox(height: 24),

                // Submit Button
                SizedBox(
                  width: double.infinity,
                  child: CustomButton(
                    label: 'Submit Issue',
                    onPressed: _submitIssue,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDropdown({
    required String label,
    required String value,
    required List<String> items,
    required void Function(String?)? onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.text,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButton<String>(
            isExpanded: true,
            value: value,
            items: items
                .map((item) => DropdownMenuItem(value: item, child: Text(item)))
                .toList(),
            onChanged: onChanged,
            underline: const SizedBox.shrink(),
            padding: const EdgeInsets.symmetric(horizontal: 12),
          ),
        ),
      ],
    );
  }

  Widget _buildImageSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Attach Images',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.text,
          ),
        ),
        const SizedBox(height: 8),
        if (_imageUrls.isNotEmpty)
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _imageUrls.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Stack(
                    children: [
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: AppColors.divider,
                        ),
                      ),
                      Positioned(
                        right: 0,
                        top: 0,
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              _imageUrls.removeAt(index);
                            });
                          },
                          child: Container(
                            decoration: const BoxDecoration(
                              color: AppColors.error,
                              shape: BoxShape.circle,
                            ),
                            padding: const EdgeInsets.all(4),
                            child: const Icon(
                              Icons.close,
                              color: Colors.white,
                              size: 16,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () {
            // Image picker integration here
          },
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              border: Border.all(
                color: AppColors.primary,
                style: BorderStyle.solid,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.add_photo_alternate,
                  color: AppColors.primary,
                  size: 32,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Add Images',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _submitIssue() {
    if (_formKey.currentState!.validate()) {
      final userId = ref.read(currentUserIdProvider);
      if (userId == null) return;

      // TODO: Save issue to Firestore
      // final issue = IssueModel(
      //   id: '',
      //   userId: userId,
      //   title: _titleController.text,
      //   description: _descriptionController.text,
      //   category: _selectedCategory,
      //   district: _selectedDistrict,
      //   status: 'open',
      //   priority: _selectedPriority,
      //   imageUrls: _imageUrls,
      //   createdAt: DateTime.now(),
      // );

      // Save issue to Firestore
      // TODO: Implement save logic

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Issue submitted successfully!')),
      );
      Navigator.pop(context);
    }
  }
}
