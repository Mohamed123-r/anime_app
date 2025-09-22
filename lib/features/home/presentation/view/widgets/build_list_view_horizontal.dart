import 'package:flutter/material.dart';

class BuildListViewHorizontal extends StatelessWidget {
  const BuildListViewHorizontal({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
  });

  final int itemCount;

  final Widget itemBuilder;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      itemCount: itemCount,
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsets.only(
            left: index == 0 ? 12 : 0,
            right: index == 9 ? 12 : 0,
          ),
          child: itemBuilder,
        );
      },
      separatorBuilder: (BuildContext context, int index) {
        return SizedBox(width: 12);
      },
    );
  }
}
