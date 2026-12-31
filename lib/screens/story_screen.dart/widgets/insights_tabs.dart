/*
 The first tab of Story Insights (bar chart icon): cards with the numbers of
 the story. Overview, Views (ring chart), Interactions (ring chart),
 Navigation and Profile activity. Everything comes from StoryInsights.
 The ring is drawn by _DonutPainter: the purple part is followers, the blue
 part is non-followers.
*/
import 'dart:math' as math;

import 'package:bluenote/models/story_insights.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class InsightsTab extends StatelessWidget {
  const InsightsTab({super.key, required this.data});

  final StoryInsights data;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _InsightCard(
          title: 'Overview',
          showInfo: true,
          children: [
            _StatRow('Views', data.views),
            const _Line(),
            _StatRow('Interactions', data.interactions),
            const _Line(),
            _StatRow('Profile activity', data.profileActivity),
          ],
        ),
        const SizedBox(height: 16),
        _InsightCard(
          title: 'Views',
          showInfo: true,
          children: [
            _Donut(
              label: 'Views',
              total: data.views,
              followersPercent: data.followerViewsPercent,
            ),
            _StatRow('Viewers', data.viewers),
          ],
        ),
        const SizedBox(height: 16),
        _InsightCard(
          title: 'Interactions',
          showInfo: true,
          children: [
            _Donut(
              label: 'Interactions',
              total: data.interactions,
              followersPercent: data.followerInteractionsPercent,
            ),
            _StatRow('Likes', data.likes),
            _StatRow('Replies', data.replies),
            _StatRow('Shares', data.shares),
          ],
        ),
        const SizedBox(height: 16),
        _InsightCard(
          title: 'Navigation',
          value: data.navigation,
          children: [
            _StatRow('Exited', data.exited, muted: true),
            _StatRow('Forwards', data.forwards, muted: true),
            _StatRow('Next story', data.nextStory, muted: true),
          ],
        ),
        const SizedBox(height: 16),
        _InsightCard(
          title: 'Profile activity',
          value: data.profileActivity,
          showInfo: true,
          children: [
            _StatRow('Profile visits', data.profileVisits, muted: true),
            _StatRow('Follows', data.follows, muted: true),
          ],
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}

class _InsightCard extends StatelessWidget {
  const _InsightCard({
    required this.title,
    required this.children,
    this.value,
    this.showInfo = false,
  });

  final String title;
  final List<Widget> children;
  final int? value;
  final bool showInfo;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.chipBorder.withValues(alpha: 0.6)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: AppColors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (showInfo) ...[
                const SizedBox(width: 6),
                const Icon(
                  Icons.info_outline,
                  size: 16,
                  color: AppColors.muted,
                ),
              ],
              const Spacer(),
              if (value != null)
                Text(
                  '$value',
                  style: const TextStyle(
                    color: AppColors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          ...children,
        ],
      ),
    );
  }
}

class _StatRow extends StatelessWidget {
  const _StatRow(this.label, this.value, {this.muted = false});

  final String label;
  final int value;
  final bool muted;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: muted ? AppColors.muted : AppColors.black,
              fontSize: 14,
            ),
          ),
          Text(
            '$value',
            style: const TextStyle(
              color: AppColors.black,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line();

  @override
  Widget build(BuildContext context) {
    return Divider(
      height: 1,
      color: AppColors.chipBorder.withValues(alpha: 0.7),
    );
  }
}

class _Donut extends StatelessWidget {
  const _Donut({
    required this.label,
    required this.total,
    required this.followersPercent,
  });

  final String label;
  final int total;
  final double followersPercent;

  static const double _size = 176;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 10),
        SizedBox(
          width: _size,
          height: _size,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CustomPaint(
                size: const Size.square(_size),
                painter: _DonutPainter(followersPercent),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      color: AppColors.muted,
                      fontSize: 13,
                    ),
                  ),
                  Text(
                    '$total',
                    style: const TextStyle(
                      color: AppColors.black,
                      fontSize: 36,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        _Legend(
          color: AppColors.button,
          label: 'Followers',
          percent: followersPercent,
        ),
        _Legend(
          color: AppColors.link,
          label: 'Non-followers',
          percent: 100 - followersPercent,
        ),
        const SizedBox(height: 4),
        const _Line(),
      ],
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend({
    required this.color,
    required this.label,
    required this.percent,
  });

  final Color color;
  final String label;
  final double percent;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),
          Text(label, style: const TextStyle(fontSize: 14)),
          const Spacer(),
          Text(
            '${percent.toStringAsFixed(1)}%',
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class _DonutPainter extends CustomPainter {
  _DonutPainter(this.followersPercent);

  final double followersPercent;

  static const double _stroke = 14;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(_stroke / 2);
    final sweep = 2 * math.pi * (followersPercent / 100);

    Paint arc(Color color) => Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = _stroke
      ..color = color;

    canvas.drawArc(rect, -math.pi / 2, sweep, false, arc(AppColors.button));
    if (followersPercent < 100) {
      canvas.drawArc(
        rect,
        -math.pi / 2 + sweep,
        2 * math.pi - sweep,
        false,
        arc(AppColors.link),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _DonutPainter oldDelegate) =>
      oldDelegate.followersPercent != followersPercent;
}
