import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/repositories/lead_repository.dart';
import 'lead_status_events.dart';
import 'lead_status_state.dart';

class LeadStatusBloc extends Bloc<LeadStatusEvent, LeadStatusState> {
  final LeadRepository repository;

  LeadStatusBloc({
    required this.repository,
  }) : super(LeadStatusInitial()) {
    on<GetLeadStatusesEvent>(_getLeadStatuses);
  }

  Future<void> _getLeadStatuses(
      GetLeadStatusesEvent event,
      Emitter<LeadStatusState> emit,
      ) async {
    emit(LeadStatusLoading());

    try {
      // ✅ Fetch token internally matching LeadBloc pattern
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('access_token');

      if (token == null || token.isEmpty) {
        emit(
          LeadStatusFailure('No token found. Please login again.'),
        );
        return;
      }

      final response = await repository.getLeadStatuses(token);

      // ✅ Nullable success ko safely check karo
      if (response.success == true) {
        emit(
          LeadStatusSuccess(response),
        );
      } else {
        emit(
          LeadStatusFailure(
            response.message ?? 'Failed to fetch lead statuses',
          ),
        );
      }
    } catch (e) {
      emit(
        LeadStatusFailure(
          e.toString(),
        ),
      );
    }
  }
}
