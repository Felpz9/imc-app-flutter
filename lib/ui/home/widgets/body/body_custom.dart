import 'package:app/ui/home/widgets/body/section_one.dart';
import 'package:app/ui/home/widgets/body/section_two.dart';
import 'package:flutter/material.dart';

class BodyCustom extends StatefulWidget {
  const BodyCustom({super.key});

  @override
  State<BodyCustom> createState() => _BodyCustomState();
}

class _BodyCustomState extends State<BodyCustom> {

  @override
  Widget build(BuildContext context) {
    return Form(
      child: SingleChildScrollView(
        child: Column(
          children: [
            SectionOne(),
            SectionTwo(),
          ],
        ),
      ),
    );
  }
}
