import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class CustomFAB extends StatefulWidget {
  final ScrollController controller;
  final VoidCallback onTap;

  CustomFAB({super.key, required this.controller, required this.onTap});

  @override
  _CustomFABState createState() => _CustomFABState();
}

class _CustomFABState extends State<CustomFAB> with TickerProviderStateMixin {
  bool expandFAB = true;//set this to true because the button gets hidden initially if it's set to false with an empty conversation list

  void _switchFAB(bool expand) {
    setState(() {
      expandFAB = expand;
    });
  }

  void scrollListener() {
    if (widget.controller.position.userScrollDirection ==
        ScrollDirection.reverse) {
      _switchFAB(false);
    } else if (widget.controller.position.userScrollDirection ==
        ScrollDirection.forward) {
      _switchFAB(true);
    }
  }

  @override
  void initState() {
    super.initState();
    widget.controller..addListener(() => scrollListener());
  }

  @override
  void dispose() {
    widget.controller.removeListener(() => scrollListener());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 55,
      child: FloatingActionButton.extended(
        backgroundColor: Theme.of(context).primaryColor,
        isExtended: expandFAB,
        onPressed: widget.onTap,
        label: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Icon(
              Icons.message,
              color: Colors.white,
              size: 22,
            ),
            if (expandFAB) SizedBox(width: 8),
            AnimatedSize(
              // vsync: this,
              duration: Duration(milliseconds: 100),
              child: Text(
                expandFAB ? "Start chat" : "",
                style: TextStyle(
                  fontSize: 16.5,
                  color: Colors.white,
                  fontWeight: FontWeight.w400,
                  letterSpacing: 0.3,
                  height: 1,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
