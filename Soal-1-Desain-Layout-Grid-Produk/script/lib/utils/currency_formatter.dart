import 'package:intl/intl.dart';

class FormatRupiah {
  static final rupiah = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp',
    decimalDigits: 0,
  );
}
