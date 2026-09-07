import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../logics/awards_bloc.dart';
import '../../logics/awards_event.dart';
import '../../logics/awards_state.dart';
import '../../data/models/awards_model.dart';
import '../widget/home_widgets/awards_widget.dart';

class AwardsScreen extends StatefulWidget {
  const AwardsScreen({super.key});

  @override
  State<AwardsScreen> createState() => _AwardsScreenState();
}

class _AwardsScreenState extends State<AwardsScreen> {
  final ScrollController _scrollController = ScrollController();

  int _currentPage = 1;

  @override
  void initState() {
    super.initState();

    // First API call
    context.read<AwardsBloc>().add(
      FetchAwardsEvent(page: 1),
    );

    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 100) {
      final state = context.read<AwardsBloc>().state;

      if (state is AwardsLoaded && !state.hasReachedMax) {
        _currentPage++;

        context.read<AwardsBloc>().add(
          FetchAwardsEvent(
            page: _currentPage,
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F4F8),

      // =====================================================
      // APP BAR
      // =====================================================

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,

        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.black,
            size: 20,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),

        title: const Text(
          'Awards & Recognition',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),

      // =====================================================
      // CALL AWARDS WIDGET HERE
      // =====================================================

      body: AwardsWidget(
        isHorizontal: false,
        scrollController: _scrollController,
      ),
    );
  }
}
