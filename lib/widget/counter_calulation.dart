import 'package:flutter/material.dart';

class CounterCalulation extends StatefulWidget {
  const CounterCalulation({
    super.key,
    required this.color,
    required this.name,
    required this.counter,
    required this.onAdd,
    required this.onRemove,
  });
  final Color color;
  final String name;
  final int counter;
  final VoidCallback onAdd;
  final VoidCallback onRemove;

  @override
  State<CounterCalulation> createState() => _CounterCalulationState();
}

class _CounterCalulationState extends State<CounterCalulation> {
  // int counter = 60;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 15),
        decoration: BoxDecoration(
          color: widget.color,
          borderRadius: BorderRadius.circular(12),
          border: null,
        ),
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text(
              widget.name,
              style: TextStyle(fontSize: 20, color: Color(0xff8B8C9E)),
            ),
            SizedBox(height: 8),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                "${widget.counter}",
                style: TextStyle(fontSize: 40, color: Colors.white),
              ),
            ),
            SizedBox(height: 15),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 10,
              runSpacing: 8,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                  decoration: BoxDecoration(
                    color: Color(0xff8B8C9E),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: IconButton(
                    onPressed: widget.onRemove,

                    icon: Icon(Icons.remove, color: Colors.white),
                    iconSize: 18,
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                  decoration: BoxDecoration(
                    color: Color(0xff8B8C9E),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: IconButton(
                    onPressed: widget.onAdd,

                    icon: Icon(Icons.add, color: Colors.white),
                    iconSize: 18,
                  ),
                  // child: Icon(Icons.add, color: Colors.white),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
