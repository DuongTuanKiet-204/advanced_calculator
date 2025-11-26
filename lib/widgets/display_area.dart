import 'package:flutter/material.dart';
import '../models/calculation_history.dart';

class DisplayArea extends StatefulWidget {
  final String expression;
  final String result;
  final String error;
  final bool isDeg;
  final bool hasMemory;
  final List<CalculationHistory> history;
  final Function(String) onHistorySelected;

  const DisplayArea({
    super.key,
    required this.expression,
    required this.result,
    required this.error,
    required this.isDeg,
    required this.hasMemory,
    required this.history,
    required this.onHistorySelected,
  });

  @override
  State<DisplayArea> createState() => _DisplayAreaState();
}

class _DisplayAreaState extends State<DisplayArea>
    with SingleTickerProviderStateMixin {

  double panelHeight = 0;
  final double maxHistoryHeight = 200;

  late AnimationController errorController;

  @override
  void initState() {
    super.initState();
    errorController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
      lowerBound: 0.9,
      upperBound: 1.0,
    );
    errorController.value = 1.0;
  }

  @override
  void dispose() {
    errorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    
    // ⭐ Tính chiều cao tự động tránh OVERFLOW
    double displayHeight = MediaQuery.of(context).size.height * 0.28;
    displayHeight = displayHeight.clamp(240, 340);      // min–max FIX TRIỆT ĐỂ

    return GestureDetector(

      onHorizontalDragEnd: (d) {
        if (d.primaryVelocity != null && d.primaryVelocity! > 0) {
          if (widget.expression.isNotEmpty) {
            widget.onHistorySelected(
              widget.expression.substring(0, widget.expression.length - 1),
            );
          }
        }
      },

      onVerticalDragEnd: (d) {
        if (d.primaryVelocity != null && d.primaryVelocity! < 0) {
          setState(() => panelHeight = maxHistoryHeight);
        }
      },

      child: SizedBox(
        height: displayHeight,
        child: Stack(
          children: [

            // ================= DISPLAY TEXT ==================
            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [

                    // --- DEG/RAD + Memory indicator ---
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          widget.isDeg ? "DEG" : "RAD",
                          style: const TextStyle(
                            color: Colors.orange,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (widget.hasMemory)
                          const Text(
                            "M",
                            style: TextStyle(
                              color: Colors.blue,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                      ],
                    ),

                    const SizedBox(height: 6),

                    // --- Previous Result ---
                    AnimatedOpacity(
                      opacity: widget.result.isNotEmpty ? 1 : 0,
                      duration: const Duration(milliseconds: 200),
                      child: Text(
                        widget.result,
                        style: TextStyle(
                          fontSize: 26,
                          color: Colors.black.withOpacity(0.35),
                        ),
                      ),
                    ),

                    const SizedBox(height: 6),

                    // --- Expression ---
                    Expanded(
                      child: Align(
                        alignment: Alignment.bottomRight,
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Text(
                            widget.expression,
                            style: const TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),

                    // --- ERROR TEXT ---
                    AnimatedOpacity(
                      opacity: widget.error.isNotEmpty ? 1 : 0,
                      duration: const Duration(milliseconds: 200),
                      child: Text(
                        widget.error,
                        style: const TextStyle(
                          color: Colors.red,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ================= HISTORY PANEL =================
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: panelHeight,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                ),
                child: ListView(
                  padding: const EdgeInsets.all(12),
                  children: widget.history.map((h) {
                    return GestureDetector(
                      onTap: () => widget.onHistorySelected(h.expression),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(h.expression),
                            Text(
                              h.result,
                              style: const TextStyle(fontSize: 18),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}
