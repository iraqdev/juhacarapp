import 'package:flutter/material.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:provider/provider.dart';
class ViewAvatarWid extends StatelessWidget {
  const ViewAvatarWid({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return
      CircleAvatar(
        backgroundColor: Colors.white,
        radius: 40,
        child:

        Consumer<MyUsersApp_Provider>(
            builder: (context, cart, child) {
              // print(cart.userApp.urlImageAvatar);    print('cart.userApp.urlImageAvatar');
              //
              // print(cart.userApp.urlImageAvatar!['filename']);
              return
                CircleAvatar(
                backgroundColor: Colors.grey,
                radius: 39,


                backgroundImage:

                 cart.userApp.urlImageAvatar!['filename']!.isNotEmpty?

                Image.network(
                  //userApp.urlImageAvatar!['filename'].toString()
                  // '${firebaseUploadPublicUrl("thumbnail"+cart.userApp.urlImageAvatar!['filename'].toString())}',

                  '${firebaseUploadPublicUrl(cart.userApp.urlImageAvatar!['filename'].toString())}'

                  ,
                  loadingBuilder: (BuildContext context, Widget child,
                      ImageChunkEvent? loadingProgress) {
                    if (loadingProgress == null) {
                      return child;
                    }
                    return Center(
                      child: CircularProgressIndicator(
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                            loadingProgress.expectedTotalBytes!
                            : null,
                      ),
                    );
                  },
                  fit: BoxFit.fitHeight,
                  errorBuilder: (context, exception, stackTrack) => Icon(
                    Icons.error,
                    size: 32,
                  ),
                  height: 114,
                  width: 114,
                  // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                  headers: {
                    'Content-Type': 'application/json; charset=UTF-8',
                    'x-auth-token': cart.userApp.token.toString(),
                  },



                ).image
                    :
                Image.asset("assets/icons/gallery.png").image,
              );
            })
        ,
      );
  }
}
