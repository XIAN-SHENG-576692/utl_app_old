import 'package:flutter/material.dart';
import 'package:utl_amulet/controller/dto/controller_dto_mapper.dart';

import 'package:utl_amulet/presentation/view/amulet/amulet_line_chart.dart';

class AmuletLineChartList extends StatelessWidget {
  const AmuletLineChartList({super.key});
  Iterable<AmuletLineChartItem> _getItems() sync* {
    for(var item in AmuletLineChartItem.values) {
      switch(item) {
        case AmuletLineChartItem.temperature:
        case AmuletLineChartItem.adc:
        case AmuletLineChartItem.battery:
        case AmuletLineChartItem.step:
        case AmuletLineChartItem.direction:
        case AmuletLineChartItem.area:
          continue;
        default:
          yield item;
      }
    }
  }
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final height = constraints.maxHeight / 2.5;
        final items = _getItems().toList();
        return ListView.builder(
          itemCount: items.length,
          itemBuilder: (context, index) => SizedBox(
            height: height,
            child: AmuletLineChart(
              item: items[index],
            ),
          ),
        );
      },
    );
  }
}
