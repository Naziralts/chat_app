import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {

  testWidgets("Simple UI test", (WidgetTester tester) async {

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              Text("Hello"),
              ElevatedButton(
                onPressed: null,
                child: Text("Click"),
              ),
            ],
          ),
        ),
      ),
    );

    expect(find.text("Hello"), findsOneWidget);
    expect(find.text("Click"), findsOneWidget);

  });

}