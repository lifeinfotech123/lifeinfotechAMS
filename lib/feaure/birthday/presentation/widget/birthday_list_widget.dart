import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:lifeinfotech_ams/feaure/auth/data/model/auth_models.dart';
import 'package:lifeinfotech_ams/feaure/birthday/logics/birthday_bloc.dart';
import 'package:lifeinfotech_ams/feaure/birthday/logics/birthday_event.dart';
import 'package:lifeinfotech_ams/feaure/birthday/logics/birthday_state.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

// Apne project ke imports yahan add karein
// import 'package:your_app/bloc/birthday/birthday_bloc.dart';
// import 'package:your_app/bloc/birthday/birthday_event.dart';
// import 'package:your_app/bloc/birthday/birthday_state.dart';
// import 'package:your_app/model/birthday_model.dart';

class BirthdayListWidget extends StatefulWidget {
  final bool isHorizontal;

  const BirthdayListWidget({
    super.key,
    this.isHorizontal = false,
  });

  @override
  State<BirthdayListWidget> createState() =>
      _BirthdayListWidgetState();
}

class _BirthdayListWidgetState
    extends State<BirthdayListWidget> {

  // =============================================================
  // INIT STATE
  // =============================================================

  @override
  void initState() {
    super.initState();

    context.read<BirthdayBloc>().add(
      FetchBirthdaysEvent(),
    );
  }

  // =============================================================
  // BUILD
  // =============================================================

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BirthdayBloc, BirthdayState>(
      builder: (context, state) {

        // =========================================================
        // LOADING
        // =========================================================

        if (state is BirthdayLoading) {
          return const SizedBox(
            height: 300,
            child: Center(
              child: CircularProgressIndicator(
                color: Color(0xFF6366F1),
              ),
            ),
          );
        }

        // =========================================================
        // ERROR
        // =========================================================

        if (state is BirthdayError) {
          return SizedBox(
            height: 200,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  const Icon(
                    Icons.error_outline_rounded,
                    size: 45,
                    color: Colors.redAccent,
                  ),

                  const SizedBox(height: 10),

                  Text(
                    state.error,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.redAccent,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        // =========================================================
        // LOADED
        // =========================================================

        if (state is BirthdayLoaded) {

          final data =
              state.birthdayResponse.data ?? {};

          // =======================================================
          // ALL BIRTHDAYS
          // =======================================================

          final List<Data> allBirthdays = [];

          data.forEach((month, employees) {
            allBirthdays.addAll(employees);
          });

          // =======================================================
          // EMPTY
          // =======================================================

          if (allBirthdays.isEmpty) {
            return _emptyBirthday();
          }

          // =======================================================
          // HORIZONTAL
          // =======================================================

          if (widget.isHorizontal) {
            return _buildHorizontalList(
              allBirthdays,
            );
          }

          // =======================================================
          // FULL VERTICAL LIST
          // =======================================================

          return _buildFullBirthdayList(
            data,
          );
        }

        return const SizedBox.shrink();
      },
    );
  }

  // =============================================================
  // FULL VERTICAL BIRTHDAY LIST
  // =============================================================

  Widget _buildFullBirthdayList(
      Map<String, List<Data>> data,
      ) {

    final List<MapEntry<String, Data>> birthdays = [];

    // ===========================================================
    // CONVERT MONTH MAP TO LIST
    // ===========================================================

    data.forEach((month, employees) {

      for (final employee in employees) {
        birthdays.add(
          MapEntry(
            month,
            employee,
          ),
        );
      }
    });

    // ===========================================================
    // SORT BY DATE
    // ===========================================================

    birthdays.sort((a, b) {

      DateTime? dateA = _parseBirthday(a.value.dob);
      DateTime? dateB = _parseBirthday(b.value.dob);

      if (dateA == null && dateB == null) {
        return 0;
      }

      if (dateA == null) {
        return 1;
      }

      if (dateB == null) {
        return -1;
      }

      return dateA.month.compareTo(dateB.month) == 0
          ? dateA.day.compareTo(dateB.day)
          : dateA.month.compareTo(dateB.month);
    });

    // ===========================================================
    // LIST
    // ===========================================================

    return ListView.builder(
      padding: const EdgeInsets.only(
        left: 16,
        right: 16,
        top: 10,
        bottom: 30,
      ),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: birthdays.length,
      itemBuilder: (context, index) {

        final month = birthdays[index].key;
        final employee = birthdays[index].value;

        return _birthdayCard(
          employee: employee,
          month: month,
        );
      },
    );
  }

  // =============================================================
  // BIRTHDAY CARD
  // =============================================================

  Widget _birthdayCard({
    required Data employee,
    required String month,
  }) {

    // ===========================================================
    // DOB
    // ===========================================================

    final DateTime? birthday =
    _parseBirthday(employee.dob);

    // ===========================================================
    // IMAGE
    // ===========================================================

    final String profilePic =
        employee.profilePicture ?? '';

    final String imageUrl =
    profilePic.startsWith('http')
        ? profilePic
        : "https://office.lifeinfotechinstitute.com/storage/$profilePic";

    // ===========================================================
    // DAY
    // ===========================================================

    final String birthdayDay =
    birthday != null
        ? DateFormat('dd').format(birthday)
        : "--";

    // ===========================================================
    // MONTH
    // ===========================================================

    final String birthdayMonth =
    birthday != null
        ? DateFormat('MMM').format(birthday)
        : month;

    // ===========================================================
    // FULL DATE
    // ===========================================================

    final String fullDate =
    birthday != null
        ? DateFormat('dd MMMM').format(birthday)
        : "Birthday date not available";

    return Container(
      margin: const EdgeInsets.only(
        bottom: 15,
      ),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),

        border: Border.all(
          color: const Color(0xFFEDE9FE),
          width: 1,
        ),

        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6366F1)
                .withOpacity(0.07),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),

      child: Column(
        children: [

          // =======================================================
          // TOP GRADIENT
          // =======================================================

          Container(
            height: 6,

            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF6366F1),
                  Color(0xFF8B5CF6),
                  Color(0xFFEC4899),
                ],
              ),

              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(17),
                topRight: Radius.circular(17),
              ),
            ),
          ),

          // =======================================================
          // MAIN CONTENT
          // =======================================================

          Padding(
            padding: const EdgeInsets.all(15),

            child: Row(
              crossAxisAlignment:
              CrossAxisAlignment.center,

              children: [

                // =================================================
                // DATE BOX
                // =================================================

                Container(
                  width: 58,
                  padding: const EdgeInsets.symmetric(
                    vertical: 9,
                  ),

                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F3FF),
                    borderRadius:
                    BorderRadius.circular(12),

                    border: Border.all(
                      color: const Color(0xFFE9D5FF),
                    ),
                  ),

                  child: Column(
                    children: [

                      Text(
                        birthdayDay,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF6366F1),
                        ),
                      ),

                      const SizedBox(height: 1),

                      Text(
                        birthdayMonth.toUpperCase(),
                        style: const TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF7C3AED),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 13),

                // =================================================
                // PROFILE IMAGE
                // =================================================

                Stack(
                  clipBehavior: Clip.none,
                  children: [

                    Container(
                      width: 70,
                      height: 70,

                      padding:
                      const EdgeInsets.all(3),

                      decoration:
                      const BoxDecoration(
                        shape: BoxShape.circle,

                        gradient:
                        LinearGradient(
                          colors: [
                            Color(0xFF6366F1),
                            Color(0xFFEC4899),
                          ],
                        ),
                      ),

                      child: Container(
                        padding:
                        const EdgeInsets.all(3),

                        decoration:
                        const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),

                        child: ClipOval(
                          child: Image.network(
                            imageUrl,
                            fit: BoxFit.cover,

                            errorBuilder:
                                (
                                context,
                                error,
                                stackTrace,
                                ) {
                              return Container(
                                color:
                                const Color(
                                  0xFFF3F4FF,
                                ),

                                child:
                                const Icon(
                                  Icons
                                      .person_rounded,
                                  size: 34,
                                  color:
                                  Color(
                                    0xFF6366F1,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),

                    // =================================================
                    // CAKE
                    // =================================================

                    Positioned(
                      right: -2,
                      bottom: -1,

                      child: Container(
                        width: 27,
                        height: 27,

                        decoration:
                        BoxDecoration(
                          color:
                          const Color(
                            0xFFFF9800,
                          ),

                          shape:
                          BoxShape.circle,

                          border:
                          Border.all(
                            color:
                            Colors.white,
                            width: 3,
                          ),
                        ),

                        child: const Icon(
                          Icons.cake_rounded,
                          size: 13,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(width: 13),

                // =================================================
                // EMPLOYEE DETAILS
                // =================================================

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [

                      // NAME
                      Text(
                        employee.name ?? "N/A",

                        maxLines: 1,
                        overflow:
                        TextOverflow.ellipsis,

                        style:
                        const TextStyle(
                          fontSize: 16,
                          fontWeight:
                          FontWeight.w800,
                          color:
                          Color(0xFF111827),
                        ),
                      ),

                      const SizedBox(height: 5),

                      // DESIGNATION
                      Container(
                        padding:
                        const EdgeInsets
                            .symmetric(
                          horizontal: 9,
                          vertical: 4,
                        ),

                        decoration:
                        BoxDecoration(
                          color:
                          const Color(
                            0xFFF5F3FF,
                          ),

                          borderRadius:
                          BorderRadius
                              .circular(
                            20,
                          ),
                        ),

                        child: Text(
                          employee
                              .designation
                              ?.name ??
                              "Employee",

                          maxLines: 1,
                          overflow:
                          TextOverflow
                              .ellipsis,

                          style:
                          const TextStyle(
                            fontSize: 9,
                            fontWeight:
                            FontWeight.w700,
                            color:
                            Color(
                              0xFF6D28D9,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 7),

                      // DATE
                      Row(
                        children: [

                          const Icon(
                            Icons
                                .calendar_month_rounded,
                            size: 14,
                            color:
                            Color(
                              0xFF6366F1,
                            ),
                          ),

                          const SizedBox(
                              width: 5),

                          Flexible(
                            child: Text(
                              fullDate,

                              maxLines: 1,
                              overflow:
                              TextOverflow
                                  .ellipsis,

                              style:
                              const TextStyle(
                                fontSize: 11,
                                fontWeight:
                                FontWeight.w600,
                                color:
                                Color(
                                  0xFF6B7280,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 8),

                // =================================================
                // WISH BUTTON
                // =================================================

                Container(
                  padding:
                  const EdgeInsets
                      .symmetric(
                    horizontal: 9,
                    vertical: 8,
                  ),

                  decoration:
                  BoxDecoration(
                    color:
                    const Color(
                      0xFFFFF1F2,
                    ),

                    borderRadius:
                    BorderRadius.circular(
                      10,
                    ),
                  ),

                  child: const Column(
                    children: [

                      Icon(
                        Icons
                            .celebration_rounded,
                        size: 18,
                        color:
                        Color(
                          0xFFEC4899,
                        ),
                      ),

                      SizedBox(height: 3),

                      Text(
                        "Wish",
                        style:
                        TextStyle(
                          fontSize: 8,
                          fontWeight:
                          FontWeight.w800,
                          color:
                          Color(
                            0xFFDB2777,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // =======================================================
          // BOTTOM INFORMATION
          // =======================================================

          Container(
            margin: const EdgeInsets.fromLTRB(
              15,
              0,
              15,
              15,
            ),

            padding:
            const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 9,
            ),

            decoration: BoxDecoration(
              color: const Color(0xFFF9FAFB),
              borderRadius:
              BorderRadius.circular(10),
            ),

            child: Row(
              children: [

                // MONTH
                Expanded(
                  child: Row(
                    children: [

                      Container(
                        width: 28,
                        height: 28,

                        decoration:
                        BoxDecoration(
                          color:
                          const Color(
                            0xFFEEF2FF,
                          ),
                          borderRadius:
                          BorderRadius
                              .circular(
                            7,
                          ),
                        ),

                        child: const Icon(
                          Icons
                              .event_available_rounded,
                          size: 15,
                          color:
                          Color(
                            0xFF6366F1,
                          ),
                        ),
                      ),

                      const SizedBox(
                          width: 7),

                      Flexible(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                          children: [

                            const Text(
                              "Birthday Month",
                              style:
                              TextStyle(
                                fontSize: 8,
                                color:
                                Color(
                                  0xFF9CA3AF,
                                ),
                              ),
                            ),

                            const SizedBox(
                                height: 2),

                            Text(
                              month,
                              maxLines: 1,
                              overflow:
                              TextOverflow
                                  .ellipsis,
                              style:
                              const TextStyle(
                                fontSize: 10,
                                fontWeight:
                                FontWeight.w700,
                                color:
                                Color(
                                  0xFF374151,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // DIVIDER
                Container(
                  height: 30,
                  width: 1,
                  color:
                  const Color(
                    0xFFE5E7EB,
                  ),
                ),

                // SPECIAL DAY
                Expanded(
                  child: Row(
                    mainAxisAlignment:
                    MainAxisAlignment.end,

                    children: [

                      const Icon(
                        Icons
                            .auto_awesome_rounded,
                        size: 15,
                        color:
                        Color(
                          0xFFF59E0B,
                        ),
                      ),

                      const SizedBox(
                          width: 5),

                      const Text(
                        "Special Day 🎉",
                        style:
                        TextStyle(
                          fontSize: 10,
                          fontWeight:
                          FontWeight.w700,
                          color:
                          Color(
                            0xFF4B5563,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =============================================================
  // HORIZONTAL LIST
  // =============================================================

  Widget _buildHorizontalList(
      List<Data> employees,
      ) {

    return SizedBox(
      height: 255,

      child: ListView.builder(
        scrollDirection:
        Axis.horizontal,

        padding:
        const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 5,
        ),

        itemCount:
        employees.length,

        itemBuilder:
            (context, index) {

          final employee =
          employees[index];

          final DateTime? birthday =
          _parseBirthday(
            employee.dob,
          );

          final profilePic =
              employee.profilePicture ??
                  '';

          final imageUrl =
          profilePic.startsWith('http')
              ? profilePic
              : "https://office.lifeinfotechinstitute.com/storage/$profilePic";

          return Container(
            width: 190,

            margin:
            const EdgeInsets.only(
              right: 14,
            ),

            decoration:
            BoxDecoration(
              color: Colors.white,
              borderRadius:
              BorderRadius.circular(14),

              border: Border.all(
                color:
                const Color(
                  0xFFF0D9E8,
                ),
              ),

              boxShadow: [
                BoxShadow(
                  color:
                  const Color(
                    0xFF6366F1,
                  ).withOpacity(0.08),

                  blurRadius: 12,
                  offset:
                  const Offset(0, 5),
                ),
              ],
            ),

            child: Column(
              children: [

                Container(
                  height: 7,

                  decoration:
                  const BoxDecoration(
                    gradient:
                    LinearGradient(
                      colors: [
                        Color(0xFF6366F1),
                        Color(0xFF8B5CF6),
                        Color(0xFFEC4899),
                      ],
                    ),

                    borderRadius:
                    BorderRadius.only(
                      topLeft:
                      Radius.circular(
                        13,
                      ),
                      topRight:
                      Radius.circular(
                        13,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 14),

                // PHOTO
                Container(
                  width: 86,
                  height: 86,

                  padding:
                  const EdgeInsets.all(3),

                  decoration:
                  const BoxDecoration(
                    shape:
                    BoxShape.circle,
                    gradient:
                    LinearGradient(
                      colors: [
                        Color(0xFF6366F1),
                        Color(0xFFEC4899),
                      ],
                    ),
                  ),

                  child: Container(
                    padding:
                    const EdgeInsets.all(3),

                    decoration:
                    const BoxDecoration(
                      shape:
                      BoxShape.circle,
                      color: Colors.white,
                    ),

                    child: ClipOval(
                      child:
                      Image.network(
                        imageUrl,
                        fit:
                        BoxFit.cover,

                        errorBuilder:
                            (
                            context,
                            error,
                            stackTrace,
                            ) {
                          return Container(
                            color:
                            const Color(
                              0xFFF3F4FF,
                            ),

                            child:
                            const Icon(
                              Icons
                                  .person_rounded,
                              color:
                              Color(
                                0xFF6366F1,
                              ),
                              size: 40,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 11),

                // NAME
                Padding(
                  padding:
                  const EdgeInsets
                      .symmetric(
                    horizontal: 10,
                  ),

                  child: Text(
                    employee.name ??
                        "N/A",

                    maxLines: 1,
                    overflow:
                    TextOverflow.ellipsis,

                    textAlign:
                    TextAlign.center,

                    style:
                    const TextStyle(
                      fontSize: 15,
                      fontWeight:
                      FontWeight.w800,
                      color:
                      Color(
                        0xFF111827,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 5),

                // DESIGNATION
                Container(
                  constraints:
                  const BoxConstraints(
                    maxWidth: 145,
                  ),

                  padding:
                  const EdgeInsets
                      .symmetric(
                    horizontal: 9,
                    vertical: 4,
                  ),

                  decoration:
                  BoxDecoration(
                    color:
                    const Color(
                      0xFFF5F3FF,
                    ),
                    borderRadius:
                    BorderRadius.circular(
                      20,
                    ),
                  ),

                  child: Text(
                    employee
                        .designation
                        ?.name ??
                        "Employee",

                    maxLines: 1,
                    overflow:
                    TextOverflow.ellipsis,

                    textAlign:
                    TextAlign.center,

                    style:
                    const TextStyle(
                      fontSize: 10,
                      color:
                      Color(
                        0xFF6D28D9,
                      ),
                      fontWeight:
                      FontWeight.w600,
                    ),
                  ),
                ),

                const SizedBox(height: 9),

                // DATE
                Padding(
                  padding:
                  const EdgeInsets
                      .symmetric(
                    horizontal: 12,
                  ),

                  child: Row(
                    mainAxisAlignment:
                    MainAxisAlignment
                        .spaceBetween,

                    children: [

                      Row(
                        children: [

                          Container(
                            padding:
                            const EdgeInsets
                                .all(5),

                            decoration:
                            BoxDecoration(
                              color:
                              const Color(
                                0xFFEEF2FF,
                              ),
                              borderRadius:
                              BorderRadius
                                  .circular(
                                7,
                              ),
                            ),

                            child:
                            const Icon(
                              Icons
                                  .calendar_today_rounded,
                              size: 12,
                              color:
                              Color(
                                0xFF6366F1,
                              ),
                            ),
                          ),

                          const SizedBox(
                              width: 5),

                          Text(
                            birthday != null
                                ? DateFormat(
                              'dd MMM',
                            ).format(
                              birthday,
                            )
                                : "N/A",

                            style:
                            const TextStyle(
                              fontSize: 11,
                              color:
                              Color(
                                0xFF4B5563,
                              ),
                              fontWeight:
                              FontWeight.w700,
                            ),
                          ),
                        ],
                      ),

                      Container(
                        padding:
                        const EdgeInsets
                            .symmetric(
                          horizontal: 8,
                          vertical: 5,
                        ),

                        decoration:
                        BoxDecoration(
                          color:
                          const Color(
                            0xFFFFF1F2,
                          ),

                          borderRadius:
                          BorderRadius
                              .circular(
                            7,
                          ),
                        ),

                        child:
                        const Row(
                          children: [

                            Icon(
                              Icons
                                  .celebration_rounded,
                              size: 13,
                              color:
                              Color(
                                0xFFEC4899,
                              ),
                            ),

                            SizedBox(
                                width: 3),

                            Text(
                              "Wish",
                              style:
                              TextStyle(
                                fontSize: 9,
                                color:
                                Color(
                                  0xFFDB2777,
                                ),
                                fontWeight:
                                FontWeight
                                    .w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),
              ],
            ),
          );
        },
      ),
    );
  }

  // =============================================================
  // PARSE DOB
  // =============================================================

  DateTime? _parseBirthday(
      String? dob,
      ) {

    if (dob == null ||
        dob.isEmpty) {
      return null;
    }

    try {
      return DateTime.parse(dob);
    } catch (_) {
      return null;
    }
  }

  // =============================================================
  // EMPTY BIRTHDAY
  // =============================================================

  Widget _emptyBirthday() {

    return SizedBox(
      height: 220,

      child: Center(
        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [

            Container(
              width: 70,
              height: 70,

              decoration:
              BoxDecoration(
                color:
                const Color(
                  0xFFF5F3FF,
                ),
                shape:
                BoxShape.circle,
              ),

              child: const Icon(
                Icons
                    .cake_outlined,
                size: 35,
                color:
                Color(
                  0xFF6366F1,
                ),
              ),
            ),

            const SizedBox(height: 12),

            const Text(
              "No birthdays found",
              style:
              TextStyle(
                fontSize: 14,
                fontWeight:
                FontWeight.w600,
                color:
                Color(
                  0xFF6B7280,
                ),
              ),
            ),

            const SizedBox(height: 4),

            const Text(
              "No employee birthdays available",
              style:
              TextStyle(
                fontSize: 11,
                color:
                Color(
                  0xFF9CA3AF,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}



