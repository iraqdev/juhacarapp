// import 'package:app_version_update/app_version_update.dart';
// import 'package:flutter/material.dart';
//
//
//
// class MyHomePage extends StatefulWidget {
//   const MyHomePage({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<MyHomePage> createState() => _MyHomePageState();
// }
//
// class _MyHomePageState extends State<MyHomePage> {
//   int _counter = 0;
//   @override
//   void initState() {
//     super.initState();
//     _verifyVersion();
//   }
//
//   void _verifyVersion() async {
//     await AppVersionUpdate.checkForUpdates(
//       appleId: '6504708955',
//       playStoreId: 'com.hayderoz.juhacarapp',
//     ).then((result) async {
//       if (result.canUpdate!) {
//         // await AppVersionUpdate.showBottomSheetUpdate(context: context, appVersionResult: appVersionResult)
//         // await AppVersionUpdate.showPageUpdate(context: context, appVersionResult: appVersionResult)
//         // or use your own widget with information received from AppVersionResult
//
//         //##############################################################################################
//         await AppVersionUpdate.showAlertUpdate(
//           appVersionResult: result,
//           context: context,
//           backgroundColor: Colors.grey[200],
//           title: 'التحقق من التحديث',
//           titleTextStyle: const TextStyle(color: Colors.black, fontWeight: FontWeight.w600, fontSize: 24.0),
//           content: 'يوجد اصدار جديد للتطبيق يرجى التحديث',
//           contentTextStyle: const TextStyle(
//             color: Colors.black,
//             fontWeight: FontWeight.w400,
//           ),
//           updateButtonText: 'تحديث',
//           cancelButtonText: 'تجاهل',
//         );
//
//         //## AppVersionUpdate.showBottomSheetUpdate ##
//         // await AppVersionUpdate.showBottomSheetUpdate(
//         //   context: context,
//         //   mandatory: true,
//         //   appVersionResult: result,
//         // );
//
//         //## AppVersionUpdate.showPageUpdate ##
//
//         // await AppVersionUpdate.showPageUpdate(
//         //   context: context,
//         //   appVersionResult: result,
//         // );
//       }
//     });
//   }
//
//   void _incrementCounter() {
//     setState(() {
//       _counter++;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(widget.title),
//       ),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: <Widget>[
//             const Text(
//               'You have pushed the button this many times:',
//             ),
//             Text(
//               '$_counter',
//               style: Theme.of(context).textTheme.headlineMedium,
//             ),
//           ],
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _incrementCounter,
//         tooltip: 'Increment',
//         child: const Icon(Icons.add),
//       ), // This trailing comma makes auto-formatting nicer for build methods.
//     );
//   }
// }