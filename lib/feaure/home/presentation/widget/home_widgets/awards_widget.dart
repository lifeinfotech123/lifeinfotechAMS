import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/awards_model.dart';
import '../../../logics/awards_bloc.dart';
import '../../../logics/awards_event.dart';
import '../../../logics/awards_state.dart';

// ============================================================
// AWARDS WIDGET
// ============================================================

class AwardsWidget extends StatelessWidget {
  final bool isHorizontal;
  final ScrollController? scrollController;

  const AwardsWidget({
    required this.isHorizontal,
    this.scrollController,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AwardsBloc, AwardsState>(
      builder: (context, state) {
        // =====================================================
        // LOADING
        // =====================================================

        if (state is AwardsLoading) {
          return const SizedBox(
            height: 250,
            child: Center(
              child: CircularProgressIndicator(
                color: Color(0xFF0052CC),
              ),
            ),
          );
        }

        // =====================================================
        // LOADED
        // =====================================================

        if (state is AwardsLoaded) {
          if (state.awards.isEmpty) {
            return isHorizontal ? const SizedBox.shrink() : _buildEmptyState();
          }

          if (isHorizontal) {
            return SizedBox(
              height: 380,
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                scrollDirection: Axis.horizontal,
                itemCount: state.awards.length,
                itemBuilder: (context, index) {
                  final award = state.awards[index];
                  return _buildHorizontalAwardCard(award);
                },
              ),
            );
          }

          return ListView.builder(
            controller: scrollController,
            shrinkWrap: !isHorizontal && scrollController == null,
            physics: !isHorizontal && scrollController == null
                ? const NeverScrollableScrollPhysics()
                : const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16),
            itemCount: state.hasReachedMax
                ? state.awards.length
                : state.awards.length + 1,
            itemBuilder: (context, index) {
              // Pagination loader
              if (index >= state.awards.length) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Color(0xFF0052CC),
                    ),
                  ),
                );
              }

              final award = state.awards[index];
              return _buildAwardCard(award);
            },
          );
        }

        // =====================================================
        // ERROR
        // =====================================================

        if (state is AwardsError) {
          return _buildErrorState(
            context,
            state.message,
          );
        }

        return const SizedBox.shrink();
      },
    );
  }

  // ==========================================================
  // HORIZONTAL AWARD CARD
  // ==========================================================

  Widget _buildHorizontalAwardCard(AwardItem award) {
    return Container(
      width: 280,
      margin: const EdgeInsets.only(right: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Stack(
          children: [
            // --------------------------------------------------
            // FULL IMAGE
            // --------------------------------------------------
            Positioned.fill(
              child: Image.network(
                award.awardPhotoUrl ?? '',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey.shade100,
                    child: const Center(
                      child: Icon(Icons.emoji_events_outlined, size: 60, color: Colors.amber),
                    ),
                  );
                },
              ),
            ),

            // --------------------------------------------------
            // TOP BADGE
            // --------------------------------------------------
            if (award.awardType != null)
              Positioned(
                top: 15,
                left: 15,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.amber.shade700,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    award.awardType!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

            // --------------------------------------------------
            // BOTTOM PLAIN BOX
            // --------------------------------------------------
            Positioned(
              bottom: 12,
              left: 12,
              right: 12,
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      award.awardName ?? 'Achievement',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1A237E),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      award.formattedDate ?? '',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // VERTICAL AWARD CARD
  // ==========================================================

  Widget _buildAwardCard(AwardItem award) {
    return Container(
      height: 380,
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          children: [
            // --------------------------------------------------
            // FULL IMAGE
            // --------------------------------------------------
            Positioned.fill(
              child: Image.network(
                award.awardPhotoUrl ?? '',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey.shade100,
                    child: const Center(
                      child: Icon(Icons.emoji_events_outlined, size: 80, color: Colors.amber),
                    ),
                  );
                },
              ),
            ),

            // --------------------------------------------------
            // GRADIENT OVERLAY
            // --------------------------------------------------
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.4),
                    ],
                  ),
                ),
              ),
            ),

            // --------------------------------------------------
            // BADGE
            // --------------------------------------------------
            Positioned(
              top: 20,
              right: 20,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A237E),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  award.awardType ?? 'Achievement',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            // --------------------------------------------------
            // BOTTOM PLAIN BOX
            // --------------------------------------------------
            Positioned(
              bottom: 16,
              left: 16,
              right: 16,
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 15,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      award.awardName ?? 'Recognition',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1A237E),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      award.formattedDate ?? '',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.emoji_events_outlined, size: 80, color: Colors.grey.shade300),
          const SizedBox(height: 16),
          const Text(
            'No awards yet',
            style: TextStyle(fontSize: 18, color: Colors.grey, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 60, color: Colors.redAccent),
            const SizedBox(height: 16),
            Text(message, textAlign: TextAlign.center, style: const TextStyle(color: Colors.redAccent, fontSize: 14)),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                context.read<AwardsBloc>().add(FetchAwardsEvent(page: 1));
              },
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1A237E)),
              child: const Text('Retry', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
