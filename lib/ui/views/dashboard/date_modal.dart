import 'package:flutter/material.dart';
import 'package:onboarding_screen/ui/common/primary_button.dart';

class DatePickerTheme {
  final Color primaryColor;
  final Color selectedColor;
  final Color selectedTextColor;
  final Color rangeBackgroundColor;
  final Color disabledTextColor;
  final BorderRadius modalBorderRadius;
  final Duration animationDuration;

  const DatePickerTheme({
    this.primaryColor = const Color(0xff063135),
    this.selectedColor = const Color(0xff063135),
    this.selectedTextColor = Colors.white,
    this.rangeBackgroundColor = const Color(0xFFF3E8FF),
    this.disabledTextColor = const Color(0xFFE5E7EB),
    this.modalBorderRadius =
        const BorderRadius.vertical(top: Radius.circular(20)),
    this.animationDuration = const Duration(milliseconds: 300),
  });
}

class DatePickerModal extends StatefulWidget {
  final DateTime? initialDate;
  final Function(DateTime)? onDateSelected;
  final Function(DateTime, DateTime)? onDateRangeSelected;
  final DatePickerTheme theme;
  const DatePickerModal({
    super.key,
    this.initialDate,
    this.onDateSelected,
    this.onDateRangeSelected,
    this.theme = const DatePickerTheme(),
  });

  @override
  State<DatePickerModal> createState() => _DatePickerModalState();
}

class _DatePickerModalState extends State<DatePickerModal>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late DateTime selectedDate;
  DateTime? rangeStartDate;
  DateTime? rangeEndDate;
  late DateTime focusedDate;
  bool _isAnimating = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    selectedDate = widget.initialDate ?? DateTime.now();
    focusedDate = DateTime(selectedDate.year, selectedDate.month);

    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        setState(() {
          if (_tabController.index == 0) {
            rangeStartDate = null;
            rangeEndDate = null;
          }
        });
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: widget.theme.animationDuration,
      height: 660,
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: widget.theme.modalBorderRadius),
      child: Column(
        children: [
          const SizedBox(
            height: 20,
          ),
          const Text(
            'Filter by Date',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 16),
          _buildTabBar(),
          const SizedBox(height: 20),
          _buildMonthNavigation(),
          const SizedBox(height: 20),
          Expanded(
              child: TabBarView(controller: _tabController, children: [
            _buildSingleDateCalender(),
            _buildDateRangeCalender()
          ])),
          const SizedBox(height: 18),
          const Divider(
            color: Colors.grey,
            thickness: 0.6,
          ),
          const SizedBox(height: 18),
          _buildSelectedDateDisplay(),
          const SizedBox(height: 24),
          _buildApplyButton(),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(50),
            ),
            child: Row(
                children: ["Exact Date", "Date Range"].map((label) {
              bool isSelected =
                  _tabController.index == (label == "Exact Date" ? 0 : 1);
              return GestureDetector(
                onTap: () {
                  _tabController.animateTo(label == "Exact Date" ? 0 : 1);
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 6, horizontal: 14),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.white : Colors.transparent,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Center(
                      child: Text(
                    label,
                    style: TextStyle(
                        color: _tabController.index ==
                                (label == "Exact Date" ? 0 : 1)
                            ? Colors.black
                            : Colors.grey[800],
                        fontWeight: _tabController.index ==
                                (label == "Exact Date" ? 0 : 1)
                            ? FontWeight.w600
                            : FontWeight.normal),
                  )),
                ),
              );
            }).toList()))
      ],
    );
  }

  Widget _buildMonthNavigation() {
    return AnimatedSwitcher(
      duration: widget.theme.animationDuration,
      child: Padding(
        key: ValueKey(focusedDate),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
                onPressed: _isAnimating ? null : _previousMonth,
                icon: const Icon(
                  Icons.chevron_left,
                  size: 30,
                )),
            Text(
              '${_getMonthName(focusedDate.month)} ${focusedDate.year}',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            IconButton(
                onPressed: _isAnimating ? null : _nextMonth,
                icon: const Icon(
                  Icons.chevron_right,
                  size: 30,
                ))
          ],
        ),
      ),
    );
  }

  void _previousMonth() {
    if (_isAnimating) return;
    setState(() {
      _isAnimating = true;
      focusedDate = DateTime(focusedDate.year, focusedDate.month - 1);
    });
    Future.delayed(widget.theme.animationDuration, () {
      if (mounted) {
        setState(() {
          _isAnimating = false;
        });
      }
    });
  }

  void _nextMonth() {
    if (_isAnimating) return;
    setState(() {
      _isAnimating = true;
      focusedDate = DateTime(focusedDate.year, focusedDate.month + 1);
    });
    Future.delayed(widget.theme.animationDuration, () {
      if (mounted) {
        setState(() {
          _isAnimating = false;
        });
      }
    });
  }

  Widget _buildSingleDateCalender() {
    return AnimatedSwitcher(
      duration: widget.theme.animationDuration,
      child: Padding(
        key: ValueKey('single_${focusedDate.month} _${focusedDate.year}'),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: _buildCalender(isRange: false),
      ),
    );
  }

  Widget _buildDateRangeCalender() {
    return AnimatedSwitcher(
      duration: widget.theme.animationDuration,
      child: Padding(
        key: ValueKey('range_${focusedDate.month} _${focusedDate.year}'),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: _buildCalender(isRange: true),
      ),
    );
  }

  Widget _buildCalender({required bool isRange}) {
    final daysInMonth = _getDaysInMonth(focusedDate);
    final firstDayOfWeek = _getFirstDayOfWeek(focusedDate);
    final weekdays = ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sat', 'Su'];

    return Column(children: [
      Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: weekdays
              .map((day) => SizedBox(
                    width: 40,
                    child: Center(
                      child: Text(
                        day,
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ))
              .toList()),
      const SizedBox(height: 8),
      Expanded(
          child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
                mainAxisSpacing: 4,
                crossAxisSpacing: 8,
                childAspectRatio: 1.0,
              ),
              itemCount: 42,
              itemBuilder: (context, index) {
                final dayOffset = index - firstDayOfWeek + 1;
                if (dayOffset < 1 || dayOffset > daysInMonth) {
                  int displayDay;
                  Color textColor = widget.theme.disabledTextColor;

                  if (dayOffset < 1) {
                    final prevMonth =
                        DateTime(focusedDate.year, focusedDate.month - 1);
                    final daysInPrevMonth = _getDaysInMonth(prevMonth);
                    displayDay = daysInPrevMonth + dayOffset;
                  } else {
                    displayDay = dayOffset - daysInMonth;
                  }

                  return Center(
                    child: Text(
                      displayDay.toString(),
                      style: TextStyle(color: textColor),
                    ),
                  );
                }
                final date =
                    DateTime(focusedDate.year, focusedDate.month, dayOffset);
                return _buildDateCell(date, isRange);
              }))
    ]);
  }

  Widget _buildDateCell(DateTime date, bool isRange) {
    bool isSelected = false;
    bool isInRange = false;
    bool isRangeStart = false;
    bool isRangeEnd = false;
    bool isToday = _isSameDay(date, DateTime.now());

    if (isRange) {
      isRangeStart =
          rangeStartDate != null && _isSameDay(date, rangeStartDate!);
      isRangeEnd = rangeEndDate != null && _isSameDay(date, rangeEndDate!);
      isSelected = isRangeStart || isRangeEnd;

      if (rangeStartDate != null && rangeEndDate != null) {
        isInRange =
            date.isAfter(rangeStartDate!) && date.isBefore(rangeEndDate!);
      }
    } else {
      isSelected = _isSameDay(date, selectedDate);
    }

    BoxDecoration? decoration;
    Color? textColor = Colors.black;

    if (isSelected) {
      decoration = BoxDecoration(
        color: widget.theme.selectedColor,
        shape: BoxShape.circle,
      );
      textColor = widget.theme.selectedTextColor;
    } else if (isInRange) {
      decoration = BoxDecoration(
        color: widget.theme.rangeBackgroundColor,
      );
    }

    return GestureDetector(
      onTap: () => _handleDateTap(date, isRange),
      child: AnimatedContainer(
        duration: const Duration(microseconds: 200),
        decoration: decoration,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  date.day.toString(),
                  style: TextStyle(
                    color: textColor,
                    fontSize: 16,
                    fontWeight:
                        isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
                if (isToday && !isSelected)
                  Container(
                    margin: const EdgeInsets.only(top: 2),
                    width: 4,
                    height: 4,
                    decoration: BoxDecoration(
                        color: widget.theme.primaryColor,
                        shape: BoxShape.circle),
                  )
              ],
            )
          ],
        ),
      ),
    );
  }

  void _handleDateTap(DateTime date, bool isRange) {
    setState(() {
      if (isRange) {
        if (rangeStartDate == null ||
            (rangeStartDate != null && rangeEndDate != null)) {
          rangeStartDate = date;
          rangeEndDate = null;
        } else if (date.isBefore(rangeStartDate!)) {
          rangeEndDate = rangeStartDate;
          rangeStartDate = date;
        } else {
          rangeEndDate = date;
        }
      } else {
        selectedDate = date;
      }
    });
  }

  Widget _buildSelectedDateDisplay() {
    String displayText = '';

    if (_tabController.index == 0) {
      displayText = _formatDate(selectedDate);
    } else {
      if (rangeStartDate != null && rangeEndDate != null) {
        displayText =
            '${_formatDate(rangeStartDate!)} - ${_formatDate(rangeEndDate!)}';
      } else if (rangeStartDate != null) {
        displayText = 'From: ${_formatDate(rangeEndDate!)}';
      } else {
        displayText = 'select date range';
      }
    }

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 200),
      child: Container(
        key: ValueKey(displayText),
        margin: const EdgeInsets.symmetric(horizontal: 16),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(50),
            border: Border.all(color: Colors.grey[300]!, width: 0.5)),
        child: Row(
          children: [
            Text(
              displayText,
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 16,
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildApplyButton() {
    bool isEnabled = _tabController.index == 0 ||
        (rangeStartDate != null && rangeEndDate != null);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: PrimaryButton(
        text: 'Apply',
        onTap: isEnabled ? _handleApply : null,
      ),
    );
  }

  void _handleApply() {
    try {
      if (_tabController.index == 0) {
        widget.onDateSelected?.call(selectedDate);
      } else {
        if (rangeStartDate != null && rangeEndDate != null) {
          widget.onDateRangeSelected?.call(rangeStartDate!, rangeEndDate!);
        } else {
          // Show error if date range is not complete
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Please select both start and end dates'),
              backgroundColor: Colors.red,
            ),
          );
          return;
        }
      }
      Navigator.pop(context);
    } catch (e) {
      // Handle any errors during date selection
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  int _getDaysInMonth(DateTime date) {
    return DateTime(date.year, date.month + 1, 0).day;
  }

  int _getFirstDayOfWeek(DateTime date) {
    final firstDay = DateTime(date.year, date.month, 1);
    return (firstDay.weekday - 1) % 7;
  }

  bool _isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  String _getMonthName(int month) {
    const months = [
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
    if (month < 1 || month > 12) {
      throw ArgumentError('Month must be between 1 and 12');
    }
    return months[month - 1];
  }

  String _formatDate(DateTime date) {
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }
}
