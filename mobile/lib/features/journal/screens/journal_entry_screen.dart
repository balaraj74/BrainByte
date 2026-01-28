import 'package:flutter/material.dart';
import 'package:brainbyte/core/config/theme_config.dart';
import 'journal_screen.dart';

class JournalEntryScreen extends StatefulWidget {
  final String? prompt;
  final JournalEntry? entry;

  const JournalEntryScreen({
    super.key,
    this.prompt,
    this.entry,
  });

  @override
  State<JournalEntryScreen> createState() => _JournalEntryScreenState();
}

class _JournalEntryScreenState extends State<JournalEntryScreen> {
  late TextEditingController _titleController;
  late TextEditingController _contentController;
  String _selectedMood = '😊';
  final List<String> _selectedTags = [];
  
  final List<String> _moods = ['😊', '😌', '😐', '😔', '😢', '😰', '😤', '🤔', '💪', '🎉'];
  final List<String> _availableTags = [
    'gratitude', 'stress', 'achievement', 'friends', 
    'family', 'work', 'health', 'motivation', 'coping', 'goals'
  ];

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.entry?.title ?? '');
    _contentController = TextEditingController(
      text: widget.entry?.content ?? (widget.prompt != null ? '' : ''),
    );
    if (widget.entry != null) {
      _selectedMood = widget.entry!.mood;
      _selectedTags.addAll(widget.entry!.tags);
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.entry != null;
    
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Entry' : 'New Entry'),
        actions: [
          TextButton(
            onPressed: _saveEntry,
            child: const Text('Save'),
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: BrainByteTheme.calmGradient,
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(BrainByteTheme.spacingL),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Prompt (if provided)
              if (widget.prompt != null) ...[
                Container(
                  padding: const EdgeInsets.all(BrainByteTheme.spacingM),
                  decoration: BoxDecoration(
                    color: BrainByteTheme.primaryPurple.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(BrainByteTheme.radiusMedium),
                    border: Border.all(
                      color: BrainByteTheme.primaryPurple.withOpacity(0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      const Text('💭', style: TextStyle(fontSize: 24)),
                      const SizedBox(width: BrainByteTheme.spacingM),
                      Expanded(
                        child: Text(
                          widget.prompt!,
                          style: BrainByteTheme.bodyMedium.copyWith(
                            color: BrainByteTheme.textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: BrainByteTheme.spacingL),
              ],
              
              // Mood selector
              Text('How are you feeling?', style: BrainByteTheme.buttonText),
              const SizedBox(height: BrainByteTheme.spacingM),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _moods.map((mood) {
                    final isSelected = _selectedMood == mood;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedMood = mood),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.only(right: 8),
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? BrainByteTheme.primaryPurple.withOpacity(0.2)
                              : BrainByteTheme.backgroundCard,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? BrainByteTheme.primaryPurple
                                : Colors.transparent,
                            width: 2,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            mood,
                            style: TextStyle(fontSize: isSelected ? 28 : 24),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: BrainByteTheme.spacingL),
              
              // Title
              TextField(
                controller: _titleController,
                style: BrainByteTheme.headingSmall,
                decoration: InputDecoration(
                  hintText: 'Title (optional)',
                  hintStyle: BrainByteTheme.headingSmall.copyWith(
                    color: BrainByteTheme.textMuted,
                  ),
                  border: InputBorder.none,
                ),
              ),
              const Divider(color: BrainByteTheme.surfaceLight),
              
              // Content
              TextField(
                controller: _contentController,
                style: BrainByteTheme.bodyLarge,
                maxLines: null,
                minLines: 10,
                keyboardType: TextInputType.multiline,
                decoration: InputDecoration(
                  hintText: 'Write your thoughts...',
                  hintStyle: BrainByteTheme.bodyLarge.copyWith(
                    color: BrainByteTheme.textMuted,
                  ),
                  border: InputBorder.none,
                ),
              ),
              const SizedBox(height: BrainByteTheme.spacingL),
              
              // Tags
              Text('Tags', style: BrainByteTheme.buttonText),
              const SizedBox(height: BrainByteTheme.spacingS),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _availableTags.map((tag) {
                  final isSelected = _selectedTags.contains(tag);
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        if (isSelected) {
                          _selectedTags.remove(tag);
                        } else {
                          _selectedTags.add(tag);
                        }
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? BrainByteTheme.primaryPurple.withOpacity(0.2)
                            : BrainByteTheme.backgroundCard,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected
                              ? BrainByteTheme.primaryPurple
                              : Colors.transparent,
                        ),
                      ),
                      child: Text(
                        '#$tag',
                        style: BrainByteTheme.bodySmall.copyWith(
                          color: isSelected
                              ? BrainByteTheme.primaryPurpleLight
                              : BrainByteTheme.textSecondary,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _saveEntry() {
    // TODO: Save to database
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Entry saved! 📝'),
        backgroundColor: BrainByteTheme.accentTeal,
      ),
    );
    Navigator.pop(context);
  }
}
