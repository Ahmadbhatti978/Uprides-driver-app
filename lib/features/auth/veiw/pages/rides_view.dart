import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';

class RidesView extends StatefulWidget {
  const RidesView({super.key});

  @override
  State<RidesView> createState() => _RidesViewState();
}

class _RidesViewState extends State<RidesView> {
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark));
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: Align(
          alignment: Alignment.center,
          child: Padding(
            padding: EdgeInsets.only(
              top: 52.0,
              left: 16.0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Activity',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontFamily: 'Red Hat Display',
                    fontVariations: <FontVariation>[
                      FontVariation('wght', 700.0)
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: Container(
        color: const Color(0xffF5F5F5),
        child: Column(
          children: [
            const Gap(16),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '10.06 - 16.06',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF999999),
                    fontSize: 14,
                    fontFamily: 'Open',
                    fontVariations: <FontVariation>[
                      FontVariation('wght', 600.0)
                    ],
                  ),
                ),
                Text(
                  'Current Week',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF999999),
                    fontSize: 14,
                    fontFamily: 'Open',
                    fontVariations: <FontVariation>[
                      FontVariation('wght', 600.0)
                    ],
                  ),
                ),
                Text(
                  'Past 3 months',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF999999),
                    fontSize: 14,
                    fontFamily: 'Open',
                    fontVariations: <FontVariation>[
                      FontVariation('wght', 600.0)
                    ],
                  ),
                ),
              ],
            ),
            Container(
              width: 120,
              decoration: const BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Color(0x0C000000),
                    blurRadius: 40,
                    offset: Offset(0, 4),
                    spreadRadius: 0,
                  )
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 16,
                    height: 16,
                    decoration: const ShapeDecoration(
                      color: Colors.white,
                      shape: StarBorder.polygon(
                        sides: 3,
                        // borderRadius: BorderRadius.circular(1),
                      ),
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    decoration: ShapeDecoration(
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          '34 / 37',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 24,
                            fontFamily: 'Red Hat Display',
                            fontVariations: <FontVariation>[
                              FontVariation('wght', 600.0)
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const Gap(100),
            Container(
              height: 200,
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: 15,
                  barTouchData: BarTouchData(
                    enabled: true,
                  ),
                  titlesData: FlTitlesData(
                    show: true,
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        // getTitlesWidget: getTitles,
                        reservedSize: 32,
                      ),
                    ),
                    leftTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                  ),
                  borderData: FlBorderData(
                    show: false,
                  ),
                  barGroups: getData(),
                  gridData: const FlGridData(show: false),
                ),
              ),
            ),
            const Spacer(),
            const Text(
              'Number of Finished riders from all incoming requests',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF999999),
                fontSize: 12,
                fontFamily: 'Open',
                fontVariations: <FontVariation>[FontVariation('wght', 600.0)],
              ),
            ),
            const Gap(16),
          ],
        ),
      ),
    );
  }

  // Widget getTitles(double value, TitleMeta meta) {
  //   const style = TextStyle(
  //     color: Color(0xFF2E2E30),
  //     fontSize: 10,
  //     fontFamily: 'Open',
  //     fontVariations: <FontVariation>[
  //       FontVariation('wght', 600.0),
  //     ],
  //   );
  //   Widget text;
  //   switch (value.toInt()) {
  //     case 0:
  //       text = const Text('Mon', style: style);
  //       break;
  //     case 1:
  //       text = const Text('Tue', style: style);
  //       break;
  //     case 2:
  //       text = const Text('Wed', style: style);
  //       break;
  //     case 3:
  //       text = const Text('Thur', style: style);
  //       break;
  //     case 4:
  //       text = const Text('Fri', style: style);
  //       break;
  //     case 5:
  //       text = const Text('Sat', style: style);
  //       break;
  //     case 6:
  //       text = const Text('Sun', style: style);
  //       break;
  //     default:
  //       text = const Text('', style: style);
  //       break;
  //   }
  //   return SideTitleWidget(
  //     axisSide: meta.axisSide,
  //     space: 4, //margin top
  //     child: text,
  //   );
  // }

  List<BarChartGroupData> getData() {
    return [
      BarChartGroupData(
        x: 0,
        barRods: [
          BarChartRodData(
            toY: 5,
            color: const Color(0xff18C4B8),
            width: 30,
            borderRadius: BorderRadius.circular(2),
            rodStackItems: [
              BarChartRodStackItem(
                  0, 4, const Color(0xff18C4B8).withOpacity(0.5)),
              BarChartRodStackItem(4, 5, const Color(0xff18C4B8)),
            ],
          ),
        ],
      ),
      BarChartGroupData(
        x: 1,
        barRods: [
          BarChartRodData(
            toY: 8,
            color: const Color(0xff18C4B8),
            width: 30,
            borderRadius: BorderRadius.circular(2),
            rodStackItems: [
              BarChartRodStackItem(
                  0, 7, const Color(0xff18C4B8).withOpacity(0.5)),
              BarChartRodStackItem(7, 8, const Color(0xff18C4B8)),
            ],
          ),
        ],
      ),
      BarChartGroupData(
        x: 2,
        barRods: [
          BarChartRodData(
            toY: 6,
            color: const Color(0xff18C4B8),
            width: 30,
            borderRadius: BorderRadius.circular(2),
            rodStackItems: [
              BarChartRodStackItem(
                  0, 5, const Color(0xff18C4B8).withOpacity(0.5)),
              BarChartRodStackItem(5, 6, const Color(0xff18C4B8)),
            ],
          ),
        ],
      ),
      BarChartGroupData(
        x: 3,
        barRods: [
          BarChartRodData(
            toY: 15,
            color: const Color(0xff18C4B8),
            width: 30,
            borderRadius: BorderRadius.circular(2),
            rodStackItems: [
              BarChartRodStackItem(
                  0, 14, const Color(0xff18C4B8).withOpacity(0.5)),
              BarChartRodStackItem(14, 15, const Color(0xff18C4B8)),
            ],
          ),
        ],
      ),
      BarChartGroupData(
        x: 4,
        barRods: [
          BarChartRodData(
            toY: 9,
            color: const Color(0xff18C4B8),
            width: 30,
            borderRadius: BorderRadius.circular(2),
            rodStackItems: [
              BarChartRodStackItem(
                  0, 8, const Color(0xff18C4B8).withOpacity(0.5)),
              BarChartRodStackItem(8, 9, const Color(0xff18C4B8)),
            ],
          ),
        ],
      ),
      BarChartGroupData(
        x: 5,
        barRods: [
          BarChartRodData(
            toY: 6,
            color: const Color(0xff18C4B8),
            width: 30,
            borderRadius: BorderRadius.circular(2),
            rodStackItems: [
              BarChartRodStackItem(
                  0, 5, const Color(0xff18C4B8).withOpacity(0.5)),
              BarChartRodStackItem(5, 6, const Color(0xff18C4B8)),
            ],
          ),
        ],
      ),
      BarChartGroupData(
        x: 6,
        barRods: [
          BarChartRodData(
            toY: 8,
            color: const Color(0xff18C4B8),
            width: 30,
            borderRadius: BorderRadius.circular(2),
            rodStackItems: [
              BarChartRodStackItem(
                  0, 7, const Color(0xff18C4B8).withOpacity(0.5)),
              BarChartRodStackItem(7, 8, const Color(0xff18C4B8)),
            ],
          ),
        ],
      ),
    ];
  }
}
