import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_theme.dart';

class ProfileAvatar extends StatefulWidget {
  const ProfileAvatar({
    required this.name,
    required this.photoUrl,
    required this.radius,
    super.key,
  });

  final String name;
  final String? photoUrl;
  final double radius;

  @override
  State<ProfileAvatar> createState() => ProfileAvatarState();
}

class ProfileAvatarState extends State<ProfileAvatar> {
  bool _imageFailed = false;

  @override
  void didUpdateWidget(covariant ProfileAvatar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.photoUrl != widget.photoUrl) _imageFailed = false;
  }

  @override
  Widget build(BuildContext context) {
    final photoUrl = widget.photoUrl;
    final showPhoto = photoUrl != null && photoUrl.isNotEmpty && !_imageFailed;
    final initials = widget.name
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .take(2)
        .map((part) => part.substring(0, 1))
        .join()
        .toUpperCase();

    return CircleAvatar(
      radius: widget.radius,
      backgroundColor: AppTheme.navy,
      backgroundImage: showPhoto ? NetworkImage(photoUrl) : null,
      onBackgroundImageError: showPhoto
          ? (error, stackTrace) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (!mounted || widget.photoUrl != photoUrl) return;
                setState(() => _imageFailed = true);
              });
            }
          : null,
      child: showPhoto
          ? null
          : Text(
              initials.isEmpty ? 'M' : initials,
              style: TextStyle(
                color: Colors.white,
                fontSize: widget.radius * 0.65,
                fontWeight: FontWeight.w700,
              ),
            ),
    );
  }
}
