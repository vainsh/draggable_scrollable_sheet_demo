import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: DraggableSheetExample()));
}

class DraggableSheetExample extends StatefulWidget {
  const DraggableSheetExample({super.key});

  @override
  State<DraggableSheetExample> createState() => _DraggableSheetExampleState();
}

class _DraggableSheetExampleState extends State<DraggableSheetExample> {
  // 1. Controller to programmatically control the sheet
  final DraggableScrollableController _sheetController =
      DraggableScrollableController();

  void _toggleSheet() {
    // Animate to 80% height if currently small, else collapse to min
    if (_sheetController.size < 0.5) {
      _sheetController.animateTo(
        0.8,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _sheetController.animateTo(
        0.15,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    _sheetController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(title: const Text("Draggable Sheet Example")),
      body: Stack(
        children: [
          // BACKGROUND CONTENT
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Background Map or Content Here"),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _toggleSheet,
                  child: const Text("Toggle Sheet Programmatically"),
                ),
              ],
            ),
          ),

          // THE DRAGGABLE SHEET
          DraggableScrollableSheet(
            controller: _sheetController,
            initialChildSize: 0.15,
            minChildSize: 0.15,
            maxChildSize: 0.9,
            snap: true,
            snapSizes: const [0.15, 0.5, 0.9], // Snap stops
            builder: (BuildContext context, ScrollController scrollController) {
              return Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // The "Drag Handle" - Visual cue for users
                    Center(
                      child: Container(
                        margin: const EdgeInsets.symmetric(vertical: 12),
                        width: 40,
                        height: 5,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    // The Content
                    Expanded(
                      child: ListView.builder(
                        controller: scrollController, // Don't forget this!
                        itemCount: 50,
                        itemBuilder: (context, index) => ListTile(
                          leading: const Icon(Icons.location_on),
                          title: Text('Location Result #$index'),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
