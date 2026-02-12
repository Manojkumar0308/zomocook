import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../bloc/reschedule_date_time/reschedule_date_time_cubit.dart';
import '../utils/app_color.dart';


class CustomCalendarGrid extends StatefulWidget {
  final DateTime initialMonth;

  const CustomCalendarGrid({
    super.key,
    required this.initialMonth,
  });

  @override
  State<CustomCalendarGrid> createState() => _CustomCalendarGridState();
}

class _CustomCalendarGridState extends State<CustomCalendarGrid> {
  late DateTime currentMonth;
  bool get isCurrentMonth {
    final now = DateTime.now();
    return currentMonth.year == now.year &&
        currentMonth.month == now.month;
  }

  @override
  void initState() {
    super.initState();
    currentMonth =
        DateTime(widget.initialMonth.year, widget.initialMonth.month);
  }

  void _nextMonth() {
    setState(() {
      currentMonth = DateTime(currentMonth.year, currentMonth.month + 1);
    });
  }

  void _prevMonth() {
    if (isCurrentMonth) return;

    setState(() {
      currentMonth = DateTime(currentMonth.year, currentMonth.month - 1);
    });
  }


  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final firstDayOfMonth = DateTime(currentMonth.year, currentMonth.month, 1);
    final daysInMonth =
    DateUtils.getDaysInMonth(currentMonth.year, currentMonth.month);
    final startWeekday = firstDayOfMonth.weekday % 7;
    final totalCells = daysInMonth + startWeekday;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              icon: Icon(
                Icons.chevron_left,
                color: isCurrentMonth
                    ? Colors.grey.shade400
                    : AppColor.appBlueClr,
              ),
              onPressed: isCurrentMonth ? null : _prevMonth,
            ),
            Text(
              DateFormat('MMMM yyyy').format(currentMonth),
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            IconButton(
              icon: const Icon(Icons.chevron_right),
              onPressed: _nextMonth,
            ),
          ],
        ),

        const SizedBox(height: 12),

        /// Week Days
        Row(
          children: List.generate(
            7,
                (index) => Expanded(
              child: Center(
                child: Text(
                  ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'][index],
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColor.greyColor,
                  ),
                ),
              ),
            ),
          ),
        ),

        const SizedBox(height: 10),

        /// Calendar Grid
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: totalCells,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
          ),
          itemBuilder: (context, index) {
            if (index < startWeekday) return const SizedBox();

            final day = index - startWeekday + 1;
            final date =
            DateTime(currentMonth.year, currentMonth.month, day);

            final isPast =
            date.isBefore(DateTime(today.year, today.month, today.day));

            return BlocBuilder<RescheduleDateTimeCubit,
                RescheduleDateTimeState>(
              builder: (context, state) {
                final isSelected =
                    state.selectedDate != null &&
                        DateUtils.isSameDay(state.selectedDate, date);

                final isToday = DateUtils.isSameDay(date, today);

                return GestureDetector(
                  onTap: isPast
                      ? null
                      : () {
                    context
                        .read<RescheduleDateTimeCubit>()
                        .setDate(date);
                    Navigator.pop(context);
                  },
                  child: Container(
                    decoration: BoxDecoration(

                      color: isSelected
                          ? AppColor.appRedClr
                          : isPast
                          ? Colors.grey.shade200
                          : Colors.white,
                      borderRadius: BorderRadius.circular(5),
                      border: isToday
                          ? Border.all(
                        color: AppColor.appBlueClr,
                        width: 2,
                      )
                          : Border.all(color: Colors.grey.shade300),
                    ),
                    child: Center(
                      child: Text(
                        day.toString(),
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: isSelected
                              ? Colors.white
                              : isPast
                              ? Colors.grey
                              : Colors.black,
                        ),
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ],
    );
  }
}
