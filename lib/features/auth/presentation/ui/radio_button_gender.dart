
import 'package:authy_sim/features/auth/presentation/ui/gender_notifier_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class GenderSelector extends ConsumerWidget {
  const GenderSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gender = ref.watch(genderNotifierProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Gender",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),

        const SizedBox(height: 8),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _genderButton("MALE", "Male", gender, ref),
            _genderButton("FEMALE", "Female", gender, ref),
            _genderButton("OTHER", "Other", gender, ref),
          ],
        ),
      ],
    );
  }

  Widget _genderButton(String value, String label, String? gender, WidgetRef ref) {
    final bool isSelected = gender == value;

    return Expanded(
      child: GestureDetector(
        onTap: () => ref.read(genderNotifierProvider.notifier).set(value),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ?  Color.fromARGB(255, 254, 161, 0) : Color(0xFF01051B),
            borderRadius: isSelected ? BorderRadius.circular(20) : BorderRadius.circular(10),
            border: Border.all(
              color: Colors.white70,
              width: isSelected ? 2 : 1,
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white70 : Color.fromARGB(255, 254, 161, 0),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
