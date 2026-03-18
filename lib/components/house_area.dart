import 'package:flutter/material.dart';
import 'package:sorting_hat/class/House.dart';
import 'package:sorting_hat/components/house_view.dart';
import 'package:sorting_hat/components/sorting_button.dart';
import 'package:sorting_hat/components/sorting_hat_view.dart';

class HouseArea extends StatelessWidget {
  final House ? house;
  final SortingState state;

  const HouseArea({super.key, required this.house, required this.state});

  @override
  Widget build(BuildContext context) {
    if (state == SortingState.idle || state == SortingState.sorting) {
      return SortingHatView(state: state);
    }
      
    return HouseView(house: house);
  }
}