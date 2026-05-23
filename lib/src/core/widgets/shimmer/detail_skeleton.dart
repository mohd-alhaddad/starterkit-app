part of '../widgets.dart';

/// Generic skeleton for a detail screen. Renders a wide title bone, a few
/// lines of body, and a couple of card placeholders — sized to match the
/// shapes used by ItemDetailScreen, ProfileTabScreen, etc. Wrap with
/// `Skeletonizer` like the lists do.
///
///   _loading
///       ? const DetailSkeleton()
///       : _Content(...)
class DetailSkeleton extends StatelessWidget {
  const DetailSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      child: ListView(
        padding: EdgeInsetsDirectional.all(context.spaces.spacing400),
        children: [
          // Title bar
          Container(height: 28.h, width: 200.w, color: Colors.grey),
          SizedBox(height: 12.h),
          // Subtitle / status pill
          Container(height: 14.h, width: 120.w, color: Colors.grey),
          SizedBox(height: 24.h),
          // Body card
          Container(
            height: 110.h,
            decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadius.all(context.corners.lg),
            ),
          ),
          SizedBox(height: 16.h),
          // Metadata rows
          for (var i = 0; i < 3; i++) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(height: 14.h, width: 90.w, color: Colors.grey),
                Container(height: 14.h, width: 160.w, color: Colors.grey),
              ],
            ),
            SizedBox(height: 14.h),
          ],
          SizedBox(height: 16.h),
          // Action button
          Container(
            height: 48.h,
            decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadius.all(context.corners.lg),
            ),
          ),
        ],
      ),
    );
  }
}
