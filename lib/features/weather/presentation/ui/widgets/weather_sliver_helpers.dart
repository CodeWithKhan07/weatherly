import 'package:flutter/material.dart';

Widget weatherStatusSliver({required Widget child}) {
  return SliverFillRemaining(
    hasScrollBody: false,
    fillOverscroll: false,
    child: child,
  );
}

Widget weatherBoxSliver({
  required Widget child,
  EdgeInsetsGeometry padding = const EdgeInsets.symmetric(horizontal: 20),
}) {
  return SliverPadding(
    padding: padding,
    sliver: SliverToBoxAdapter(child: child),
  );
}
