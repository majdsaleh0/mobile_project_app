import 'package:flutter/material.dart';
import '../widgets/help_button.dart';
import '../widgets/reference_option.dart';

// Settings: the reference frequency every note is worked out from.
// In a later milestone, the tune button on the home screen opens it.
class ReferenceScreen extends StatelessWidget {
  const ReferenceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Tuning frequency')),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Text(
            'Choose the reference frequency for tuning',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          SizedBox(height: 10),
          Row(children: [HelpButton(label: 'How to use')]),
          SizedBox(height: 16),

          ReferenceOption(title: '392 Hz', description: 'Low tuning — old'),
          ReferenceOption(
            title: '415 Hz',
            description: 'Baroque tuning — common on the oud',
          ),
          ReferenceOption(
            title: '440 Hz',
            description: 'Modern tuning — the international standard',
            isSelected: true,
          ),
          ReferenceOption(
            title: 'Your own tuning',
            description: 'Type your own tuning frequency (340–445 Hz)',
            canEdit: true,
          ),
          SizedBox(height: 16),

          Text(
            'The frequency you choose affects every note the tuner shows',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
