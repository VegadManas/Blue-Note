import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/gradient_pill_button.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

const _months = [
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December',
];
const _weekdays = ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su'];

String formatDate(DateTime d) => '${d.day} ${_months[d.month - 1]} ${d.year}';

// Bottom sheet calendar. Returns the date on Apply, otherwise null.
Future<DateTime?> showBirthdayCalendar(BuildContext context, DateTime? date) {
  return showModalBottomSheet<DateTime>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.offWhite,
    constraints: const BoxConstraints(maxWidth: 420),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (_) => BirthdayCalendar(initialDate: date),
  );
}

class BirthdayCalendar extends StatefulWidget {
  const BirthdayCalendar({super.key, this.initialDate});

  final DateTime? initialDate;

  @override
  State<BirthdayCalendar> createState() => _BirthdayCalendarState();
}

class _BirthdayCalendarState extends State<BirthdayCalendar> {
  static final _first = DateTime(1900);
  final _today = DateUtils.dateOnly(DateTime.now());

  late DateTime _selected = widget.initialDate ?? _today;
  late DateTime _month = DateTime(_selected.year, _selected.month);
  bool _pickingYear = false;

  void _moveMonth(int by) {
    final next = DateTime(_month.year, _month.month + by);
    if (next.isBefore(_first) || next.isAfter(_today)) return;
    setState(() => _month = next);
  }

  BoxDecoration get _box => BoxDecoration(
    color: AppColors.white,
    borderRadius: BorderRadius.circular(24),
    border: Border.all(color: AppColors.border),
  );

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 44, 16, 24),
        child: Column(
          children: [
            Container(
              height: 62,
              padding: const EdgeInsets.symmetric(horizontal: 18),
              decoration: _box,
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      formatDate(_selected),
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  SvgPicture.asset(
                    'assets/icons/edit_profile_screen_icons/birthday.svg',
                    width: 22,
                    height: 22,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: _box,
              child: Column(
                children: [
                  _buildMonthBar(),
                  const SizedBox(height: 12),
                  if (_pickingYear) _buildYears() else _buildDays(),
                ],
              ),
            ),
            const SizedBox(height: 108),
            GradientPillButton(
              label: 'Apply',
              width: 174,
              height: 40,
              fontWeight: FontWeight.w700,
              colors: const [AppColors.button, AppColors.link],
              onTap: () => Navigator.pop(context, _selected),
            ),
          ],
        ),
      ),
    );
  }

  Widget _arrow(IconData icon, VoidCallback onTap) {
    return IconButton(
      onPressed: onTap,
      icon: Icon(icon, size: 20),
      style: IconButton.styleFrom(
        fixedSize: const Size.square(36),
        backgroundColor: AppColors.chipBackground,
        side: const BorderSide(color: AppColors.chipBorder),
      ),
    );
  }

  Widget _buildMonthBar() {
    return Row(
      children: [
        _arrow(Icons.chevron_left, () => _moveMonth(-1)),
        Expanded(
          // Tap the month name to jump to another year.
          child: InkWell(
            onTap: () => setState(() => _pickingYear = !_pickingYear),
            child: Text(
              '${_months[_month.month - 1]} ${_month.year}',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ),
        ),
        _arrow(Icons.chevron_right, () => _moveMonth(1)),
      ],
    );
  }

  Widget _buildYears() {
    return SizedBox(
      height: 260,
      child: YearPicker(
        firstDate: _first,
        lastDate: _today,
        selectedDate: _month,
        onChanged: (date) => setState(() {
          final month = DateTime(date.year, _month.month);
          _month = month.isAfter(_today)
              ? DateTime(_today.year, _today.month)
              : month;
          _pickingYear = false;
        }),
      ),
    );
  }

  Widget _buildDays() {
    final blanks = _month.weekday - 1; // Monday is first
    final count = DateUtils.getDaysInMonth(_month.year, _month.month);

    return Column(
      children: [
        Row(
          children: [
            for (final day in _weekdays)
              Expanded(
                child: Text(
                  day,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 12, color: AppColors.muted),
                ),
              ),
          ],
        ),
        const SizedBox(height: 14),
        GridView.count(
          crossAxisCount: 7,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 0,
          childAspectRatio: 1.05,
          children: [
            for (var i = 0; i < blanks; i++) const SizedBox(),
            for (var d = 1; d <= count; d++)
              _buildDay(DateTime(_month.year, _month.month, d)),
          ],
        ),
      ],
    );
  }

  Widget _buildDay(DateTime date) {
    final selected = DateUtils.isSameDay(date, _selected);
    final future = date.isAfter(_today);

    return InkWell(
      customBorder: const CircleBorder(),
      onTap: future ? null : () => setState(() => _selected = date),
      child: Center(
        child: Container(
          width: 40,
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: selected ? AppColors.button : null,
          ),
          child: Text(
            '${date.day}',
            style: TextStyle(
              fontSize: 14,
              color: selected
                  ? AppColors.white
                  : (future ? AppColors.hint : AppColors.black),
            ),
          ),
        ),
      ),
    );
  }
}
