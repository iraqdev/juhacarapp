// import 'package:cimaline/ARResources/shead_data/mycolors.dart';
import 'package:flutter/material.dart';

 
class TermCondition extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Privacy Policy'),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Terms and Conditions:',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              '**Last updated: NOV 14, 2024**',
              style: TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
            ),
            SizedBox(height: 16),
            _buildSectionTitle('Interpretation and Definitions'),
            _buildParagraph(
              """•	The companies or trademarks mentioned on the platform are the property of their respective owners.
              	•	Partner and Third-Party Content: In addition to partner content and the content provided, the platform may include or link to other content, information, websites, products, services, activities, or events provided by third parties (collectively referred to as “Third-Party Content”). We are not responsible for third-party content. Your interactions or communications with third-party content providers and your use of or interaction with any third-party content are solely between you and the third party providing it. PureCode LLC does not control or endorse, nor does it make any representations or warranties regarding, any third-party content. Your access to and use of third-party content is at your own risk.

              """
            ),


            SizedBox(height: 16),
            _buildSectionTitle('Modifications and Termination of Our Platform:'),
            _buildParagraph(
                '	•	We reserve the right to modify, suspend, or discontinue all or parts of our platform at any time. You also have the right to stop using our platform at any time. We are not responsible for any loss or damage related to your inability to access or use our platform at any time.'
                ),


            _buildSectionTitle('Modification of These Terms:'),
            _buildParagraph(
                '	•	PureCode LLC reserves the right to update and change the terms and conditions applicable to all customers without notice. The updated terms and conditions will only take effect after being published on our website juhacar.com. Continued use of the Juhacar product after such changes constitutes your acceptance of these changes.'
            ),
            /*


Modification of These Terms:
	•	PureCode LLC reserves the right to update and change the terms and conditions applicable to all customers without notice. The updated terms and conditions will only take effect after being published on our website juhacar.com. Continued use of the Juhacar product after such changes constitutes your acceptance of these changes.
             */
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return SelectableText(
      title,
      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
    );
  }

  Widget _buildSubsectionTitle(String title) {
    return SelectableText(
      title,
      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
    );
  }

  Widget _buildParagraph(String text) {
    return SelectableText(
      text,
      style: TextStyle(fontSize: 16),
      textAlign: TextAlign.justify,
    );
  }

  Widget _buildList(List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: items
          .map((item) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SelectableText('• ', style: TextStyle(fontSize: 16)),
            Expanded(
              child: SelectableText(
                item,
                style: TextStyle(fontSize: 16),
                textAlign: TextAlign.justify,
              ),
            ),
          ],
        ),
      ))
          .toList(),
    );
  }
}