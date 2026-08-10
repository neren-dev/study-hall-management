import 'package:flutter/material.dart';

class SlidePageRoute<T> extends PageRouteBuilder<T> {
  SlidePageRoute({
    required WidgetBuilder builder,
    Offset begin = const Offset(1, 0),
    Duration duration = const Duration(milliseconds: 250),
  }) : super(
         pageBuilder: (context, animation, secondaryAnimation) =>
             builder(context),
         transitionDuration: duration,
         transitionsBuilder: (context, animation, secondaryAnimation, child) {
           return SlideTransition(
             position: Tween<Offset>(
               begin: begin,
               end: Offset.zero,
             ).chain(CurveTween(curve: Curves.easeInOut)).animate(animation),
             child: child,
           );
         },
       );
}

class FadePageRoute<T> extends PageRouteBuilder<T> {
  FadePageRoute({
    required WidgetBuilder builder,
    Duration duration = const Duration(milliseconds: 250),
  }) : super(
         pageBuilder: (context, animation, secondaryAnimation) =>
             builder(context),
         transitionDuration: duration,
         transitionsBuilder: (context, animation, secondaryAnimation, child) {
           return FadeTransition(opacity: animation, child: child);
         },
       );
}

class ScalePageRoute<T> extends PageRouteBuilder<T> {
  ScalePageRoute({
    required WidgetBuilder builder,
    Duration duration = const Duration(milliseconds: 250),
  }) : super(
         pageBuilder: (context, animation, secondaryAnimation) =>
             builder(context),
         transitionDuration: duration,
         transitionsBuilder: (context, animation, secondaryAnimation, child) {
           return ScaleTransition(scale: animation, child: child);
         },
       );
}
