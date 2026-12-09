import 'package:flutter/material.dart';
import '../data/app_texts.dart';
import '../theme/app_colors.dart';
import '../widgets/help_button.dart';
import '../widgets/reference_option.dart';

// Settings: the reference frequency every note is worked out from.
//
// Like the course's Page2, it receives data through its constructor (the
// frequency in use now) and sends the user's choice back with
// Navigator.pop(context, value).
class ReferenceScreen extends StatelessWidget {
  final int currentHz;

  const ReferenceScreen({super.key, required this.currentHz});

  // "Your own tuning": a small window to type a number from 340 to 445.
  Future<void> chooseOwn(BuildContext context) async {
    TextEditingController controller = TextEditingController();
    final formKey = GlobalKey<FormState>();

    int? typed = await showDialog<int>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.card,
          title: Text(tr(context, 'ownTuningTitle')),
          content: Form(
            key: formKey,
            child: TextFormField(
              controller: controller,
              keyboardType: TextInputType.number,
              autofocus: true,
              decoration: InputDecoration(
                hintText: '340–445',
                suffixText: 'Hz',
              ),
              validator: (value) {
                // int.tryParse turns the text into a number, or null.
                int? hz = int.tryParse(value ?? '');
                if (hz == null || hz < 340 || hz > 445) {
                  return tr(context, 'ownTuningError');
                }
                return null;
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: Text(tr(context, 'cancel')),
            ),
            TextButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  Navigator.pop(dialogContext, int.parse(controller.text));
                }
              },
              child: Text(tr(context, 'use')),
            ),
          ],
        );
      },
    );

    // Send the typed number back to the screen that opened this one.
    if (typed != null && context.mounted) {
      Navigator.pop(context, typed);
    }
  }

  @override
  Widget build(BuildContext context) {
    // A number that is none of the three ready choices is the user's own.
    bool isOwn = currentHz != 392 && currentHz != 415 && currentHz != 440;

    return Scaffold(
      appBar: AppBar(title: Text(tr(context, 'tuningFrequency'))),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Text(
            tr(context, 'chooseReference'),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          SizedBox(height: 10),
          Row(
            children: [
              HelpButton(
                label: tr(context, 'howToUse'),
                title: tr(context, 'tuningFrequency'),
                message: tr(context, 'referenceHelp'),
              ),
            ],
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
          ReferenceOption(
            title:
                isOwn
                    ? '$currentHz Hz — ${tr(context, 'ownTuning')}'
                    : tr(context, 'ownTuning'),
            description: tr(context, 'ownTuningDesc'),
            isSelected: isOwn,
            canEdit: true,
            onTap: () {
              chooseOwn(context);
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
