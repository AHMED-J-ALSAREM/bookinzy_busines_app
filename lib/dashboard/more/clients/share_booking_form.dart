import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/models/user_model.dart';
import 'package:bookinzy/providers/user_provider.dart';
import 'package:bookinzy/widgets/black_elevated_button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class SharePageScreen extends StatelessWidget {
  const SharePageScreen({super.key});

  void _copyToClipboard(BuildContext context, String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Copied to clipboard")),
    );
  }

  void _shareByEmail(String url) async {
    final Uri emailLaunchUri = Uri(
      scheme: 'mailto',
      queryParameters: {
        'subject': 'Booking Form Link Bookinzy',
        'body': 'Here is the booking link: $url',
      },
    );
    if (await canLaunchUrl(emailLaunchUri)) {
      await launchUrl(emailLaunchUri);
    } else {
      Fluttertoast.showToast(msg: "No Email App Found");
    }
  }

  void _shareAsLink(String url) {
    Share.shareUri(Uri.parse(url));
  }

  Future<void> _downloadQRCode(String ss) async {
    XFile file = await createQrCodeXFile(ss);
    Share.shareXFiles([file]);
    // Implement QR code download logic here if required
  }

  @override
  Widget build(BuildContext context) {
    BUser? pro = Provider.of<UserProvider>(context).user;

    print(pro!.toJson());
    final String bookingFormLink = "https://bookinzy.com/${pro.domain ?? ""}";
    final String customerDashboardLink =
        "https://bookinzy.com/ar/customer-${pro.workflows_lan_customers ?? ""}/";
    return Scaffold(
      appBar: AppBar(
        title:  Text("shareYourPage".tr()),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
             Text(
              "bookingFormLink1".tr(),
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            _linkRow(context, bookingFormLink),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                    child: BlackElevatedButton(
                        text: "shareLink".tr(),
                        onPressed: () => _shareAsLink(bookingFormLink),
                        icon: Icons.share)),
                Expanded(
                    child: BlackElevatedButton(
                        text: "shareByEmail".tr(),
                        onPressed: () => _shareByEmail(bookingFormLink),
                        icon: Icons.email)),
              ],
            ),
            const SizedBox(height: 16),
             Text(
              "qrBarcode1".tr(),
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Center(
              child: QrImageView(
                data: bookingFormLink,
                version: QrVersions.auto,
                size: 150.0,
              ),
            ),
            const SizedBox(height: 8),
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  _downloadQRCode(bookingFormLink);
                },
                icon: const Icon(Icons.download),
                label:  Text("downloadButton".tr()),
              ),
            ),
            const SizedBox(height: 16),
             Text(
              "customerDashboardLink1".tr(),
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            _linkRow(context, customerDashboardLink),
            const SizedBox(height: 16),
            /*
            const Text(
              "Booking widget for your existing website:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: TextEditingController(text: ""),
              obscureText: false,
              readOnly: false,
              decoration: InputDecoration(
                hintText: 'Enter widget code or link here',
                enabled: true,
                labelStyle: appFont(context,
                    fontSize: 14,
                    fontWeight: FontWeight.normal,
                    color: Colors.grey),
                hintStyle: appFont(context,
                    fontSize: 14,
                    fontWeight: FontWeight.normal,
                    color: Colors.grey),
                contentPadding: EdgeInsets.symmetric(horizontal: 12),
                disabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: darkGrey,
                    width: 0.6,
                  ),
                  borderRadius: BorderRadius.circular(6),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: darkGrey,
                    width: 0.6,
                  ),
                  borderRadius: BorderRadius.circular(6),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: primaryColor,
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(6),
                ),
                errorBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.red,
                    width: 0.3,
                  ),
                  borderRadius: BorderRadius.circular(6),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.red,
                    width: 0.3,
                  ),
                  borderRadius: BorderRadius.circular(6),
                ),
                filled: true,
                fillColor: getCardColor(context),
              ),
              style: appFont(context,
                fontSize: 16,
                fontWeight: FontWeight.normal,
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: TextButton(
                onPressed: () async {
                  // Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>TeamMemberSchedule()));
                },
                style: TextButton.styleFrom(
                    elevation: 5, backgroundColor: primaryColor),
                child: Text('Share Link',
                    style: TextStyle(fontSize: 18, color: getCardColor(context))),
              ),
            ),
            */
          ],
        ),
      ),
    );
  }
  Future<XFile> createQrCodeXFile(String data) async {
    // Step 1: Create QR Painter
    final qrPainter = QrPainter(
      data: data,
      version: QrVersions.auto,
      dataModuleStyle: QrDataModuleStyle(color: Colors.black,dataModuleShape: QrDataModuleShape.square),emptyColor: Colors.white,
      gapless: true,
    );

    // Step 2: Convert to Image bytes
    final picData = await qrPainter.toImageData(300); // 300x300 pixels

    return XFile.fromData(picData!.buffer.asUint8List(),
      mimeType: 'image/png',);
  }

  Widget _linkRow(BuildContext context, String link) {
    return Row(
      children: [
        Expanded(
          child: TextFormField(
            controller: TextEditingController(text: link),
            obscureText: false,
            readOnly: true,
            decoration: InputDecoration(
              enabled: true,
              labelStyle: appFont(context,
                  fontSize: 14,
                  fontWeight: FontWeight.normal,
                  color: Colors.grey),
              hintStyle: appFont(context,
                  fontSize: 14,
                  fontWeight: FontWeight.normal,
                  color: Colors.grey),
              contentPadding: EdgeInsets.symmetric(horizontal: 12),
              disabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: darkGrey,
                  width: 0.6,
                ),
                borderRadius: BorderRadius.circular(6),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: darkGrey,
                  width: 0.6,
                ),
                borderRadius: BorderRadius.circular(6),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: primaryColor,
                  width: 1,
                ),
                borderRadius: BorderRadius.circular(6),
              ),
              errorBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: Colors.red,
                  width: 0.3,
                ),
                borderRadius: BorderRadius.circular(6),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: Colors.red,
                  width: 0.3,
                ),
                borderRadius: BorderRadius.circular(6),
              ),
              filled: true,
              fillColor: getCardColor(context),
            ),
            style: appFont(context,
              fontSize: 16,
              fontWeight: FontWeight.normal,
            ),
          ),
        ),
        IconButton(
          onPressed: () => _copyToClipboard(context, link),
          icon: const Icon(Icons.copy),
        ),
      ],
    );
  }
}
