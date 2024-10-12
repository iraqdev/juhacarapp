
import 'package:flutter/material.dart';
import 'ListPAk/AMainViewDataAndSearchPage.dart';

class MainAdvanceCodeGenerationPAge extends StatelessWidget {
  const MainAdvanceCodeGenerationPAge({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {

            return
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                      flex: 5,
                      child:
                       MainAddFileAndSaveGenerateTitle()

                  )
                ],
              );
  }
}
