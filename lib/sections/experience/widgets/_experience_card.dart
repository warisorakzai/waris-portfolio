part of '../experience.dart';

class _ExperienceCard extends StatefulWidget {
  final String title;
  final String company;
  final String duration;
  final String desc;

  const _ExperienceCard({
    required this.title,
    required this.company,
    required this.duration,
    required this.desc,
  });

  @override
  State<_ExperienceCard> createState() => _ExperienceCardState();
}

class _ExperienceCardState extends State<_ExperienceCard> {
  bool isHover = false;

  @override
  Widget build(BuildContext context) {
    final appProvider = Provider.of<AppProvider>(context);

    return InkWell(
      onTap: () {},
      onHover: (val) {
        setState(() {
          isHover = val;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: Space.all(0.7, 0.5),
        padding: Space.all(1, 1),
        width: AppDimensions.normalize(150),
        decoration: BoxDecoration(
          color: appProvider.isDark ? Colors.grey[900] : Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: isHover
              ? [
                  BoxShadow(
                    color: AppTheme.c!.primary!.withAlpha(100),
                    blurRadius: 12.0,
                    offset: const Offset(0.0, 0.0),
                  )
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withAlpha(50),
                    blurRadius: 10.0,
                    offset: const Offset(0.0, 0.0),
                  )
                ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              widget.duration,
              style: AppText.l1!.copyWith(
                color: AppTheme.c!.primary,
              ),
            ),
            Space.y!,
            Text(
              widget.title,
              style: AppText.b1b,
            ),
            Text(
              widget.company,
              style: AppText.b2!.copyWith(
                color: appProvider.isDark ? Colors.white70 : Colors.black54,
              ),
            ),
            Space.y!,
            Text(
              widget.desc,
              style: AppText.l1,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
