import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart';

import '../../../../../provider/fillter_provider.dart';

class SliderCost extends StatelessWidget {
  const SliderCost({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(left: 90),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          Container(
            margin: const EdgeInsets.only(right: 50, top: 10),
            child: const Text("اعلى سعر", style: TextStyle(color: Colors.grey)),
          ),
          Consumer<FilterProvider>(
            builder: (context, sliderProvider, child) {
              return SizedBox(
                height: 530,
                child: SfRangeSlider.vertical(
                  min: 0.0,
                  max: 100000.0,
                  values: sliderProvider.values,
                  shouldAlwaysShowTooltip: true,
                  startThumbIcon: Container(
                    height: 40,
                    width: 40,
                    decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black,
                              spreadRadius: 0.1,
                              blurRadius: 0.4)
                        ]),
                  ),
                  endThumbIcon: Container(
                    height: 40,
                    width: 40,
                    decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black,
                              spreadRadius: 0.1,
                              blurRadius: 0.4)
                        ]),
                  ),
                  showTicks: false,
                  showLabels: false,
                  enableTooltip: true,
                  minorTicksPerInterval: 1,
                  onChanged: (SfRangeValues values) {
                    sliderProvider.sliderChangeValue(value: values);
                  },
                ),
              );
            },
          ),
          Container(
            margin: const EdgeInsets.only(right: 50),
            child: const Text(
              "اقل سعر",
              style: TextStyle(color: Colors.grey),
            ),
          )
        ],
      ),
    );
  }
}
