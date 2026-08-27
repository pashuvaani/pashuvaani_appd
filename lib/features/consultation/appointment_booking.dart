import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_styles.dart';
import '../../core/utils/helpers.dart';
import '../../shared/widgets/custom_button.dart';
import '../../shared/widgets/custom_text_field.dart';

class AppointmentBookingScreen extends StatefulWidget {
  const AppointmentBookingScreen({super.key});

  @override
  State<AppointmentBookingScreen> createState() => _AppointmentBookingScreenState();
}

class _AppointmentBookingScreenState extends State<AppointmentBookingScreen> {
  String _selectedPet = 'Gauri (Holstein Cow 🐮)';
  String _selectedTimeSlot = '10:30 AM';
  DateTime _selectedDate = DateTime.now().add(const Duration(days: 1));
  final _symptomsController = TextEditingController();

  final List<String> _myPets = [
    'Gauri (Holstein Cow 🐮)',
    'Sheru (German Shepherd 🐶)',
    'Moti (Murrah Buffalo 🦬)'
  ];

  final List<String> _timeSlots = [
    '09:00 AM',
    '10:30 AM',
    '02:00 PM',
    '04:30 PM',
    '06:00 PM'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: AppBar(
        title: const Text('Book Appointment'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Select Animal', style: AppStyles.heading3),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _selectedPet,
              decoration: const InputDecoration(
                fillColor: AppColors.cardWhite,
                filled: true,
              ),
              items: _myPets.map((p) => DropdownMenuItem(value: p, child: Text(p))).toList(),
              onChanged: (val) => setState(() => _selectedPet = val!),
            ),
            const SizedBox(height: 20),
            const Text('Consultation Date', style: AppStyles.heading3),
            const SizedBox(height: 8),
            InkWell(
              onTap: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: _selectedDate,
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 30)),
                );
                if (picked != null) setState(() => _selectedDate = picked);
              },
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.cardWhite,
                  borderRadius: AppStyles.inputBorderRadius,
                  border: Border.all(color: AppColors.borderDivider),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.calendar_today_rounded, color: AppColors.primaryDeepGreen, size: 20),
                    const SizedBox(width: 12),
                    Text(Helpers.formatDate(_selectedDate), style: AppStyles.bodyText),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text('Available Time Slots', style: AppStyles.heading3),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _timeSlots.map((slot) {
                final isSelected = _selectedTimeSlot == slot;
                return ChoiceChip(
                  label: Text(slot),
                  selected: isSelected,
                  selectedColor: AppColors.primaryDeepGreen,
                  backgroundColor: AppColors.cardWhite,
                  labelStyle: TextStyle(color: isSelected ? Colors.white : AppColors.primaryText),
                  onSelected: (selected) {
                    if (selected) setState(() => _selectedTimeSlot = slot);
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            CustomTextField(
              label: 'Symptoms & Observations',
              hintText: 'Describe health issues, food intake, body temperature...',
              controller: _symptomsController,
              maxLines: 4,
            ),
            const SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              child: CustomButton(
                text: 'Confirm Booking • ₹350',
                isGradient: true,
                onPressed: () {
                  Helpers.showSnackBar(context, 'Appointment booked successfully for $_selectedPet!');
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
