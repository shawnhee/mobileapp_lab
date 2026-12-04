import 'package:flutter/material.dart';

class MoodItem {
  final String emotion;
  final Color color;

  const MoodItem({
    required this.emotion,
    required this.color,
  });
}

class MoodSelector extends StatefulWidget {
  const MoodSelector({super.key});
  @override
  State<MoodSelector> createState() => _MoodSelectorState();
}

class _MoodSelectorState extends State<MoodSelector> {
  final List<MoodItem> _moods = const [
    MoodItem(emotion: "Happy", color: Colors.greenAccent),
    MoodItem(emotion: "Sad", color: Colors.blueAccent),
    MoodItem(emotion: "Angry", color: Colors.redAccent),
    MoodItem(emotion: "Calm", color: Colors.purpleAccent),
    MoodItem(emotion: "Anxious", color: Colors.orangeAccent),
    MoodItem(emotion: "Excited", color: Colors.pinkAccent),
  ];

  int? _selectedMoodIndex;

  void _selectMood(int index) {
    setState(() {
      // Tapping the already-selected mood clears the selection again.
      _selectedMoodIndex = _selectedMoodIndex == index ? null : index;
    });
  }

  void _clearMood() {
    setState(() {
      _selectedMoodIndex = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "How are you feeling?",
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12.0),
            Wrap(
              spacing: 8.0,
              runSpacing: 8.0,
              children: List.generate(_moods.length, (index) {
                final mood = _moods[index];
                final selected = _selectedMoodIndex == index;
                return ChoiceChip(
                  label: Text(mood.emotion),
                  selected: selected,
                  selectedColor: mood.color,
                  labelStyle: TextStyle(
                    color: selected ? Colors.white : null,
                  ),
                  onSelected: (_) => _selectMood(index),
                );
              }),
            ),
            const SizedBox(height: 12.0),
            if (_selectedMoodIndex != null)
              Text(
                "You are feeling ${_moods[_selectedMoodIndex!].emotion} today.",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: _moods[_selectedMoodIndex!].color,
                    ),
              )
            else
              Text(
                "Tap a mood above to select your current mood.",
                style: Theme.of(context).textTheme.bodySmall,
              ),
            const SizedBox(height: 8.0),
            TextButton(
              onPressed: _selectedMoodIndex == null ? null : _clearMood,
              style: TextButton.styleFrom(
                side: BorderSide(
                  color: _selectedMoodIndex == null
                      ? Colors.grey
                      : Theme.of(context).colorScheme.primary,
                ),
              ),
              child: const Text("Clear Selection"),
            ),
          ],
        ),
      ),
    );
  }
}
