import 'package:flutter/foundation.dart';

import 'client.dart';

/// The link behind the QR code. On the web it is this site. In a phone build it
/// is worked out from the API address when that is on Serverpod Cloud; for any
/// other setup there is no web address to guess, so guests type the code.
String? joinLink(String code) {
  if (kIsWeb) {
    final here = Uri.base;
    return '${here.origin}${here.path}#/join/$code';
  }
  final api = Uri.parse(apiUrl);
  if (!api.host.endsWith('.api.serverpod.space')) return null;
  final host = api.host.replaceFirst('.api.', '.');
  return 'https://$host/#/join/$code';
}
