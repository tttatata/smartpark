import 'package:app/util/constans/colors.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TDateTimeDisplay extends StatelessWidget {
  const TDateTimeDisplay({super.key});

  Stream<DateTime> get _timeStream =>
      Stream.periodic(const Duration(seconds: 1), (_) => DateTime.now());

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DateTime>(
      stream: _timeStream,
      builder: (context, snapshot) {
        final now = snapshot.data ?? DateTime.now();
        final time = DateFormat('HH:mm:ss').format(now);
        final date = DateFormat('dd/MM/yyyy').format(now);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              time,
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall!
                  .apply(color: TColors.secondary),
            ),
            Text(
              date,
              style: Theme.of(context)
                  .textTheme
                  .labelMedium!
                  .apply(color: const Color.fromARGB(255, 255, 255, 255)),
            ),
          ],
        );
      },
    );
  }
}
