import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:lifeinfotech_ams/feaure/auth/data/model/auth_models.dart';
import 'package:lifeinfotech_ams/feaure/birthday/logics/birthday_bloc.dart';
import 'package:lifeinfotech_ams/feaure/birthday/logics/birthday_event.dart';
import 'package:lifeinfotech_ams/feaure/birthday/logics/birthday_state.dart';
class BirthdayListWidget extends StatefulWidget {
  final bool isHorizontal;

  const BirthdayListWidget({
    super.key,
    this.isHorizontal = false,
  });

  @override
  State<BirthdayListWidget> createState() => _BirthdayListWidgetState();
}

class _BirthdayListWidgetState extends State<BirthdayListWidget> {
  @override
  void initState() {
    super.initState();

    context.read<BirthdayBloc>().add(
      FetchBirthdaysEvent(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BirthdayBloc, BirthdayState>(
      builder: (context, state) {
        if (state is BirthdayLoading) {
          return const SizedBox(
            height: 140,
            child: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        if (state is BirthdayError) {
          return SizedBox(
            height: 100,
            child: Center(
              child: Text(
                state.error,
                style: const TextStyle(
                  color: Colors.red,
                  fontSize: 13,
                ),
              ),
            ),
          );
        }

        if (state is BirthdayLoaded) {
          final data = state.birthdayResponse.data ?? {};

          if (widget.isHorizontal) {
            final currentMonth =
            DateFormat('MMMM').format(DateTime.now());

            final List<Data> currentMonthBirthdays =
                data[currentMonth] ?? [];

            if (currentMonthBirthdays.isEmpty) {
              final List<Data> allBirthdays = [];

              data.forEach((key, value) {
                allBirthdays.addAll(value);
              });

              return _buildHorizontalList(allBirthdays);
            }

            return _buildHorizontalList(
              currentMonthBirthdays,
            );
          }

          final List<MapEntry<String, List<Data>>> sortedMonths =
          data.entries.toList();

          return _buildVerticalList(sortedMonths);
        }

        return const SizedBox.shrink();
      },
    );
  }

  // ============================================================
  // HORIZONTAL BIRTHDAY LIST
  // PHOTO TOP + NAME BELOW
  // ============================================================

  Widget _buildHorizontalList(List<Data> employees) {
    if (employees.isEmpty) {
      return const SizedBox(
        height: 150,
        child: Center(
          child: Text(
            "No birthdays found",
            style: TextStyle(
              color: Colors.grey,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      );
    }

    return SizedBox(
      height: 255,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 5,
        ),
        itemCount: employees.length,
        itemBuilder: (context, index) {
          final employee = employees[index];

          DateTime? birthday;

          final dobStr = employee.dob;

          if (dobStr != null && dobStr.isNotEmpty) {
            try {
              birthday = DateTime.parse(dobStr);
            } catch (_) {}
          }

          final profilePic =
              employee.profilePicture ?? '';

          final imageUrl = profilePic.startsWith('http')
              ? profilePic
              : "https://office.lifeinfotechinstitute.com/storage/$profilePic";

          return Container(
            width: 190,
            margin: const EdgeInsets.only(
              right: 14,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: const Color(0xFFF0D9E8),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF6366F1)
                      .withOpacity(0.08),
                  blurRadius: 12,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              children: [

                // ==================================================
                // TOP GRADIENT
                // ==================================================

                Container(
                  height: 7,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFF6366F1),
                        Color(0xFF8B5CF6),
                        Color(0xFFEC4899),
                      ],
                    ),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(13),
                      topRight: Radius.circular(13),
                    ),
                  ),
                ),

                const SizedBox(height: 14),

                // ==================================================
                // PROFILE IMAGE
                // ==================================================

                Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.center,
                  children: [

                    Container(
                      width: 86,
                      height: 86,
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFF6366F1),
                            Color(0xFFEC4899),
                          ],
                        ),
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(3),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                        child: ClipOval(
                          child: Image.network(
                            imageUrl,
                            fit: BoxFit.cover,
                            errorBuilder:
                                (context, error, stackTrace) {
                              return Container(
                                color: const Color(0xFFF3F4FF),
                                child: const Icon(
                                  Icons.person_rounded,
                                  color: Color(0xFF6366F1),
                                  size: 40,
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),

                    // CAKE BADGE
                    Positioned(
                      right: -2,
                      bottom: 0,
                      child: Container(
                        width: 29,
                        height: 29,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFF9800),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white,
                            width: 3,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.12),
                              blurRadius: 5,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.cake_rounded,
                          size: 15,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 11),

                // ==================================================
                // NAME
                // ==================================================

                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                  ),
                  child: Text(
                    employee.name ?? "N/A",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF111827),
                    ),
                  ),
                ),

                const SizedBox(height: 5),

                // ==================================================
                // DESIGNATION
                // ==================================================

                Container(
                  constraints: const BoxConstraints(
                    maxWidth: 145,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F3FF),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    employee.designation?.name ?? "Employee",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 10,
                      color: Color(0xFF6D28D9),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                const SizedBox(height: 9),

                // ==================================================
                // DATE + WISH
                // ==================================================

                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                  ),
                  child: Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                    children: [

                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              color: const Color(0xFFEEF2FF),
                              borderRadius:
                              BorderRadius.circular(7),
                            ),
                            child: const Icon(
                              Icons.calendar_today_rounded,
                              size: 12,
                              color: Color(0xFF6366F1),
                            ),
                          ),

                          const SizedBox(width: 5),

                          Text(
                            birthday != null
                                ? DateFormat('dd MMM')
                                .format(birthday)
                                : "N/A",
                            style: const TextStyle(
                              fontSize: 11,
                              color: Color(0xFF4B5563),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF1F2),
                          borderRadius:
                          BorderRadius.circular(7),
                        ),
                        child: const Row(
                          children: [
                            Icon(
                              Icons.celebration_rounded,
                              size: 13,
                              color: Color(0xFFEC4899),
                            ),
                            SizedBox(width: 3),
                            Text(
                              "Wish",
                              style: TextStyle(
                                fontSize: 9,
                                color: Color(0xFFDB2777),
                                fontWeight: FontWeight.w800,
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

  // ============================================================
  // VERTICAL BIRTHDAY LIST
  // PHOTO TOP + NAME BELOW
  // ============================================================

  Widget _buildVerticalList(
      List<MapEntry<String, List<Data>>> groupedData,
      ) {
    final List<Data> allEmployees = [];

    for (var entry in groupedData) {
      allEmployees.addAll(entry.value);
    }

    return Column(
      children: [

        // ========================================================
        // HEADER
        // ========================================================

        Container(
          width: double.infinity,
          margin: const EdgeInsets.fromLTRB(
            16,
            16,
            16,
            14,
          ),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF4F46E5),
                Color(0xFF7C3AED),
                Color(0xFFDB2777),
              ],
            ),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF6366F1)
                    .withOpacity(0.18),
                blurRadius: 12,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Stack(
            children: [

              Positioned(
                right: -35,
                top: -35,
                child: Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.08),
                    shape: BoxShape.circle,
                  ),
                ),
              ),

              Positioned(
                left: -25,
                bottom: -45,
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.06),
                    shape: BoxShape.circle,
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 18,
                ),
                child: Row(
                  children: [

                    Container(
                      width: 55,
                      height: 55,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius:
                        BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.20),
                        ),
                      ),
                      child: const Icon(
                        Icons.cake_rounded,
                        size: 30,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(width: 13),

                    const Expanded(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [

                          Text(
                            "Birthday Celebrations",
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                            ),
                          ),

                          SizedBox(height: 5),

                          Text(
                            "Never miss an employee's special day 🎉",
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 11,
                              fontWeight: FontWeight.w400,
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
        ),

        // ========================================================
        // EMPLOYEE LIST
        // ========================================================

        Expanded(
          child: allEmployees.isEmpty
              ? const Center(
            child: Text(
              "No birthdays found",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 13,
              ),
            ),
          )
              : ListView.builder(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 2,
            ),
            itemCount: allEmployees.length,
            itemBuilder: (context, index) {

              final employee =
              allEmployees[index];

              DateTime? birthday;

              final dobStr = employee.dob;

              if (dobStr != null &&
                  dobStr.isNotEmpty) {
                try {
                  birthday =
                      DateTime.parse(dobStr);
                } catch (_) {}
              }

              final profilePic =
                  employee.profilePicture ?? '';

              final imageUrl =
              profilePic.startsWith('http')
                  ? profilePic
                  : "https://office.lifeinfotechinstitute.com/storage/$profilePic";

              // ==================================================
              // VERTICAL CARD
              // ==================================================

              return Container(
                margin: const EdgeInsets.only(
                  bottom: 14,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                  BorderRadius.circular(14),
                  border: Border.all(
                    color: const Color(0xFFF0D9E8),
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF6366F1)
                          .withOpacity(0.06),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [

                    // ==================================================
                    // TOP PINK/PURPLE LINE
                    // ==================================================

                    Container(
                      height: 5,
                      decoration:
                      const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Color(0xFF6366F1),
                            Color(0xFFEC4899),
                          ],
                        ),
                        borderRadius:
                        BorderRadius.only(
                          topLeft:
                          Radius.circular(13),
                          topRight:
                          Radius.circular(13),
                        ),
                      ),
                    ),

                    const SizedBox(height: 14),

                    // ==================================================
                    // PHOTO
                    // ==================================================

                    Stack(
                      clipBehavior: Clip.none,
                      children: [

                        Container(
                          width: 82,
                          height: 82,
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
                                      size: 38,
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

                        Positioned(
                          right: -2,
                          bottom: 0,
                          child: Container(
                            width: 28,
                            height: 28,
                            decoration:
                            BoxDecoration(
                              color:
                              const Color(
                                  0xFFFF9800),
                              shape:
                              BoxShape.circle,
                              border: Border.all(
                                color: Colors.white,
                                width: 3,
                              ),
                            ),
                            child: const Icon(
                              Icons.cake_rounded,
                              size: 14,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    // ==================================================
                    // NAME
                    // ==================================================

                    Padding(
                      padding:
                      const EdgeInsets.symmetric(
                        horizontal: 16,
                      ),
                      child: Text(
                        employee.name ?? "N/A",
                        maxLines: 1,
                        overflow:
                        TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight:
                          FontWeight.w800,
                          color:
                          Color(0xFF111827),
                        ),
                      ),
                    ),

                    const SizedBox(height: 5),

                    // ==================================================
                    // DESIGNATION
                    // ==================================================

                    Container(
                      padding:
                      const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color:
                        const Color(0xFFF5F3FF),
                        borderRadius:
                        BorderRadius.circular(20),
                      ),
                      child: Text(
                        employee.designation?.name ??
                            "Employee",
                        maxLines: 1,
                        overflow:
                        TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 10,
                          color:
                          Color(0xFF6D28D9),
                          fontWeight:
                          FontWeight.w600,
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // ==================================================
                    // DATE
                    // ==================================================

                    Container(
                      margin:
                      const EdgeInsets.symmetric(
                        horizontal: 16,
                      ),
                      padding:
                      const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 9,
                      ),
                      decoration: BoxDecoration(
                        color:
                        const Color(0xFFF8F7FF),
                        borderRadius:
                        BorderRadius.circular(9),
                        border: Border.all(
                          color:
                          const Color(0xFFEDE9FE),
                        ),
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
                                      0xFFEEF2FF),
                                  borderRadius:
                                  BorderRadius
                                      .circular(6),
                                ),
                                child:
                                const Icon(
                                  Icons
                                      .calendar_today_rounded,
                                  size: 13,
                                  color:
                                  Color(
                                      0xFF6366F1),
                                ),
                              ),

                              const SizedBox(
                                  width: 7),

                              Text(
                                birthday != null
                                    ? DateFormat(
                                  'dd MMMM',
                                ).format(
                                  birthday,
                                )
                                    : "N/A",
                                style:
                                const TextStyle(
                                  fontSize: 11,
                                  color:
                                  Color(
                                      0xFF4B5563),
                                  fontWeight:
                                  FontWeight.w700,
                                ),
                              ),
                            ],
                          ),

                          // WISH

                          Container(
                            padding:
                            const EdgeInsets
                                .symmetric(
                              horizontal: 9,
                              vertical: 6,
                            ),
                            decoration:
                            BoxDecoration(
                              color:
                              const Color(
                                  0xFFFFF1F2),
                              borderRadius:
                              BorderRadius
                                  .circular(7),
                            ),
                            child: const Row(
                              children: [

                                Icon(
                                  Icons
                                      .celebration_rounded,
                                  size: 14,
                                  color:
                                  Color(
                                      0xFFEC4899),
                                ),

                                SizedBox(width: 4),

                                Text(
                                  "Wish",
                                  style:
                                  TextStyle(
                                    fontSize: 9,
                                    color:
                                    Color(
                                        0xFFDB2777),
                                    fontWeight:
                                    FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 14),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

