import 'package:flutter/material.dart';
import '../data/bag_data.dart';
import '../widgets/bag_card.dart';

class BagWheelScreen extends StatefulWidget {
  const BagWheelScreen({super.key});

  @override
  State<BagWheelScreen> createState() => _BagWheelScreenState();
}

class _BagWheelScreenState extends State<BagWheelScreen> {
  late FixedExtentScrollController _scrollController;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _scrollController = FixedExtentScrollController(initialItem: 0);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text(
          'Luxury Collection',
          style: TextStyle(
            fontWeight: FontWeight.w300,
            letterSpacing: 2.0,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black87,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Text(
                luxuryBags[_selectedIndex].brandName,
                key: ValueKey<String>(luxuryBags[_selectedIndex].brandName),
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 3.0,
                  color: luxuryBags[_selectedIndex].brandColor,
                ),
              ),
            ),
          ),
          Expanded(
            child: ListWheelScrollView.useDelegate(
              controller: _scrollController,
              itemExtent: 220,
              diameterRatio: 2.0,
              perspective: 0.003,
              useMagnifier: true,
              magnification: 1.2,
              physics: const FixedExtentScrollPhysics(),
              onSelectedItemChanged: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
              childDelegate: ListWheelChildBuilderDelegate(
                childCount: luxuryBags.length,
                builder: (context, index) {
                  return BagCard(
                    bag: luxuryBags[index],
                    isSelected: index == _selectedIndex,
                  );
                },
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Text(
                luxuryBags[_selectedIndex].price,
                key: ValueKey<String>(luxuryBags[_selectedIndex].price),
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.0,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
