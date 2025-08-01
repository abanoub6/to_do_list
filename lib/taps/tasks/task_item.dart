import 'package:flutter/material.dart';

import '../../app_theme.dart';

class TaskItem extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 115,
      width: 352,
      margin: EdgeInsets.symmetric(vertical: 10, horizontal: 33),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Container(
            margin: EdgeInsetsDirectional.only(start: 17, end: 25),
            height: 62,
            width: 4,
            color: Theme.of(context).primaryColor,
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "play Basketball",
                style: Theme.of(context).textTheme.titleMedium,
              ),
              Text(
                "this is a task description",
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ],
          ),
          Spacer(),
          Container(
            margin: EdgeInsetsDirectional.only(end: 20),
            height: 34,
            width: 70,
            decoration: BoxDecoration(
              color: AppTheme.primary,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(Icons.check, color: Colors.white, size: 35),
          ),
        ],
      ),
    );
  }
}
