import 'package:flutter/material.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';


class AskJuhaUserChatScreen extends StatefulWidget {
  const AskJuhaUserChatScreen({Key? key}) : super(key: key);

  @override
  State<AskJuhaUserChatScreen> createState() => _AskJuhaUserChatScreenState();
}

class _AskJuhaUserChatScreenState extends State<AskJuhaUserChatScreen> {

  bool isKeyboardOpen=false;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();


    var keyboardVisibilityController = KeyboardVisibilityController();
    // Query

    // Subscribe
    keyboardVisibilityController.onChange.listen((bool visible) {

      setState(() {
        isKeyboardOpen=visible;
      });
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: ColorsConstant.background,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: ColorsConstant.background,
          elevation: 0.5,
          actions: [
            const Text(
              "محادثات الزبائن",
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 26,
                  fontWeight: FontWeight.bold),
            ),
            IconButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              icon: const Icon(
                Icons.arrow_forward,
                size: 30,
              ),
              color: Colors.black,
            ),
          ],
        ),
        body: const ChatList(),
        bottomNavigationBar: Directionality(
          textDirection: TextDirection.rtl,
          child: Container(
              padding: MediaQuery.of(context).viewInsets,
              child: Container(
                  padding:
                  const EdgeInsets.symmetric(vertical: 0, horizontal: 10),
                  margin:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: ColorsConstant.whiteWithGray),
                  child: TextField(
                    decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'اكتب رسالة',
                        hintStyle:
                        TextStyle(color: ColorsConstant.graniteGray2),
                        prefixIcon: Image.asset(
                          ImageLinksConstant.sendIcon,
                          height: 10,
                        ),
                        suffixIcon: Image.asset(
                          ImageLinksConstant.emojisIcon,
                          height: 10,
                        )
                    ),
                  ))),
        ));
  }
}
class MyDivider extends StatelessWidget {
  const MyDivider({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Padding(
        padding: EdgeInsets.symmetric(horizontal: 15),
        child: Divider(
          thickness: 1,
        ));
  }
}

class ChatList extends StatelessWidget {
  const ChatList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  ListView.builder(
      reverse: true,
      itemCount: 4,
      shrinkWrap: true,
      padding: const EdgeInsets.only(bottom: 10),
      itemBuilder: (context, index) {
        return (index == 3)
            ? const ChatDate()
            : (index % 2 == 0)
            ? const ReceiverChat()
            : const SenderChat();
      },
    );
  }
}

class SenderChat extends StatelessWidget {
  const SenderChat({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: const EdgeInsets.symmetric(horizontal: 10),
        padding: const EdgeInsets.all(10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                  color: ColorsConstant.whiteWithGray,
                  borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(24),
                      topRight: Radius.circular(35),
                      bottomLeft: Radius.circular(24),
                      bottomRight: Radius.circular(0))),
              child: const Text(
                "لدي مشكلة في سيارتي",
                textDirection: TextDirection.rtl,
                style: TextStyle(color: Colors.black, fontSize: 16),
              ),
            )
          ],
        ));
  }
}

class ReceiverChat extends StatelessWidget {
  const ReceiverChat({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 10),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
              color: ColorsConstant.blueAccent,
              borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(35),
                  bottomLeft: Radius.circular(0),
                  bottomRight: Radius.circular(24))),
          child: const Text(
            "السلام عليكم",
            textDirection: TextDirection.rtl,
            style: TextStyle(color: Colors.black, fontSize: 16),
          ),
        )
      ],
    );
  }
}

class ChatDate extends StatelessWidget {
  const ChatDate({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Text(
        "2023, الاحد 25",
        textDirection: TextDirection.rtl,
        style: TextStyle(color: ColorsConstant.graniteGray2, fontSize: 16),
      ),
    );
  }
}
