import 'package:flutter/material.dart';
import '../data/app_texts.dart';
import '../widgets/reference_option.dart';

// Settings: the reference frequency every note is worked out from.
//
// Like the course's Page2, it receives data through its constructor (the
// frequency in use now) and sends the user's choice back with
// Navigator.pop(context, value).
class ReferenceScreen extends StatelessWidget {
  final int currentHz;

  const ReferenceScreen({super.key, required this.currentHz});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tr(context, 'tuningFrequency'))),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Text(
            tr(context, 'chooseReference'),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          SizedBox(height: 16),

          ReferenceOption(
            title: '392 Hz',
            description: tr(context, 'lowTuning'),
            isSelected: currentHz == 392,
            onTap: () {
              Navigator.pop(context, 392);
            },
          ),
          ReferenceOption(
            title: '415 Hz',
            description: tr(context, 'baroqueTuning'),
            isSelected: currentHz == 415,
            onTap: () {
              Navigator.pop(context, 415);
            },
          ),
          ReferenceOption(
            title: '440 Hz',
            description: tr(context, 'modernTuning'),
            isSelected: currentHz == 440,
            onTap: () {
              Navigator.pop(context, 440);
            },
          ),
          SizedBox(height: 16),

          Text(
            tr(context, 'referenceNote'),
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
