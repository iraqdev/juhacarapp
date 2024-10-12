import 'package:url_launcher/url_launcher.dart';

void sendWhatsAppMessage(String phoneNumber, String title, String description, String mediaUrl, String typeMedia) async {

  // Assuming listCoreMainToReels is your data source
  String titleP = Uri.encodeComponent(title);
  String descriptionP = Uri.encodeComponent(description);
  String mediaUrlP = Uri.encodeComponent(mediaUrl);

  String typeMediaP = typeMedia;
  String fullUrl = 'https://juhacar.com/be/viweitems/$titleP/$descriptionP/$mediaUrlP/$typeMediaP';
  print(fullUrl);


  String hello='مرحبا من جحا كار ';
  // The message that you want to send
  String message = "${hello}: $fullUrl";

  // Encode the message to handle special characters
  final String encodedMessage = Uri.encodeComponent(message);
  print("Encoded Message: $encodedMessage");

  // Create the WhatsApp URL
  final String whatsappUrl = "https://wa.me/$phoneNumber?text=$encodedMessage";
  final Uri _url = Uri.parse(whatsappUrl);

  // Launch WhatsApp with the URL
  if (!await launchUrl(_url)) {
    throw Exception('Could not launch $_url');
  }
}