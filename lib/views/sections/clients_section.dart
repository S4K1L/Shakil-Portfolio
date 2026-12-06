import 'package:flutter/material.dart';

import '../../data/personal_data.dart';
import '../../utils/theme/theme.dart';
import '../widgets/marquee.dart';
import '../widgets/reveal.dart';

/// "Brands I've helped come alive": the Gloock ticker under the hero.
class ClientsSection extends StatelessWidget {
  const ClientsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final data = PersonalData.instance;
    final w = MediaQuery.sizeOf(context).width;
    final size = clampVw(w, 28, 3.2, 46);

    return Padding(
      padding: const EdgeInsets.only(top: 70),
      child: Column(
        children: [
          Reveal(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 22),
              child: Text(
                data.clientsLabel,
                textAlign: TextAlign.center,
                style: AppType.sans(16, color: AppColors.dim),
              ),
            ),
          ),
          Marquee(
            children: [
              for (var i = 0; i < data.clients.length; i++)
                Padding(
                  padding: const EdgeInsets.only(right: 60),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: size * .42,
                        height: size * .42,
                        decoration: BoxDecoration(
                          color: AppColors.cycle(i),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Text(
                        data.clients[i],
                        style: AppType.display(
                          size,
                          color: AppColors.deep,
                          height: 1,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
