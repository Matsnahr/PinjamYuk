import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pinjam_yuk/models/rental_item.dart';
import 'package:pinjam_yuk/models/rental_order.dart';
import 'package:pinjam_yuk/theme/app_colors.dart';

enum PaymentMethodType {
  qris(
    label: 'QRIS Instan',
    subtitle: 'Scan kode QR dari semua e-wallet & m-banking',
    icon: Icons.qr_code_2_rounded,
  ),
  bcaVa(
    label: 'BCA Virtual Account',
    subtitle: 'Transfer otomatis via m-BCA, KlikBCA, atau ATM',
    icon: Icons.account_balance_rounded,
  ),
  eWallet(
    label: 'GoPay / OVO',
    subtitle: 'Bayar instan melalui aplikasi e-wallet terdaftar',
    icon: Icons.account_balance_wallet_outlined,
  );

  const PaymentMethodType({
    required this.label,
    required this.subtitle,
    required this.icon,
  });

  final String label;
  final String subtitle;
  final IconData icon;
}

Future<String?> showPaymentFlowSheet(
  BuildContext context, {
  required RentalOrder order,
  required String userPhone,
}) async {
  final surfaceColor = context.appColors.surface;
  while (true) {
    if (!context.mounted) return null;
    final selectedMethod = await _showMethodPickerSheet(context, order: order);
    if (selectedMethod == null) return null;
    if (!context.mounted) return null;

    final result = await showModalBottomSheet<_PaymentStepResult>(
      context: context,
      isScrollControlled: true,
      backgroundColor: surfaceColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _PaymentInstructionSheet(
        order: order,
        method: selectedMethod,
        userPhone: userPhone,
      ),
    );

    if (result == null) return null;
    if (result.changeMethod) continue;
    return result.completedMethodLabel;
  }
}

Future<PaymentMethodType?> _showMethodPickerSheet(
  BuildContext context, {
  required RentalOrder order,
}) {
  return showModalBottomSheet<PaymentMethodType>(
    context: context,
    backgroundColor: context.appColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) {
      final c = context.appColors;
      return SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: c.border,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Bayar ${order.orderId}',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: c.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Total tagihan: ${RentalItem.formatRupiah(order.totalAmount)}',
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: c.primary,
                ),
              ),
              const SizedBox(height: 12),
              for (final method in PaymentMethodType.values)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: c.primarySoft,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(method.icon, color: c.primary, size: 22),
                  ),
                  title: Text(
                    method.label,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: c.textPrimary,
                      fontSize: 14,
                    ),
                  ),
                  subtitle: Text(
                    method.subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: c.textSecondary,
                    ),
                  ),
                  trailing: Icon(
                    Icons.chevron_right_rounded,
                    color: c.textSecondary,
                  ),
                  onTap: () => Navigator.of(context).pop(method),
                ),
            ],
          ),
        ),
      );
    },
  );
}

class _PaymentStepResult {
  const _PaymentStepResult.completed(this.completedMethodLabel)
      : changeMethod = false;

  const _PaymentStepResult.backToPicker()
      : changeMethod = true,
        completedMethodLabel = null;

  final bool changeMethod;
  final String? completedMethodLabel;
}

class _PaymentInstructionSheet extends StatefulWidget {
  const _PaymentInstructionSheet({
    required this.order,
    required this.method,
    required this.userPhone,
  });

  final RentalOrder order;
  final PaymentMethodType method;
  final String userPhone;

  @override
  State<_PaymentInstructionSheet> createState() =>
      _PaymentInstructionSheetState();
}

class _PaymentInstructionSheetState extends State<_PaymentInstructionSheet> {
  bool _isVerifying = false;
  bool _copiedVa = false;
  String _selectedWallet = 'GoPay';

  String get _virtualAccountNumber {
    final digits = widget.order.orderId.replaceAll(RegExp(r'[^0-9]'), '');
    final suffix = digits.padRight(10, '4').substring(0, 10);
    return '3901 ${suffix.substring(0, 4)} ${suffix.substring(4, 8)} ${suffix.substring(8, 10)}89';
  }

  String get _actionLabel {
    switch (widget.method) {
      case PaymentMethodType.qris:
        return 'Saya Sudah Bayar';
      case PaymentMethodType.bcaVa:
        return 'Konfirmasi Sudah Transfer';
      case PaymentMethodType.eWallet:
        return 'Bayar dengan $_selectedWallet';
    }
  }

  String get _completedLabel {
    if (widget.method == PaymentMethodType.eWallet) {
      return _selectedWallet;
    }
    return widget.method.label;
  }

  Future<void> _copyVirtualAccount() async {
    final rawVa = _virtualAccountNumber.replaceAll(' ', '');
    await Clipboard.setData(ClipboardData(text: rawVa));
    if (!mounted) return;
    setState(() => _copiedVa = true);
    Future<void>.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() => _copiedVa = false);
      }
    });
  }

  Future<void> _confirmPayment() async {
    if (_isVerifying) return;
    setState(() => _isVerifying = true);
    await Future<void>.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;
    Navigator.of(context).pop(_PaymentStepResult.completed(_completedLabel));
  }

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;

    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: c.border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                IconButton(
                  onPressed: _isVerifying
                      ? null
                      : () => Navigator.of(context)
                          .pop(const _PaymentStepResult.backToPicker()),
                  tooltip: 'Ganti metode',
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(
                    minWidth: 34,
                    minHeight: 34,
                  ),
                  icon: Icon(
                    Icons.arrow_back_rounded,
                    color: c.textPrimary,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.method.label,
                        style: TextStyle(
                          fontSize: 16.5,
                          fontWeight: FontWeight.w800,
                          color: c.textPrimary,
                        ),
                      ),
                      Text(
                        '${widget.order.orderId} • ${widget.order.itemName}',
                        style: TextStyle(
                          fontSize: 11.5,
                          color: c.textSecondary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: c.warningSoft,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    '15:00',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: c.warningText,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: c.primarySoft,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: c.primarySoftBorder),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Total Pembayaran',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: c.textSecondary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      RentalItem.formatRupiah(widget.order.totalAmount),
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: c.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _buildMethodBody(c),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: c.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: _isVerifying ? null : _confirmPayment,
                child: _isVerifying
                    ? const FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.2,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(width: 10),
                            Text(
                              'Memverifikasi Pembayaran...',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      )
                    : Text(
                        _actionLabel,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMethodBody(PinjamYukColors c) {
    switch (widget.method) {
      case PaymentMethodType.qris:
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: c.surfaceVariant,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: c.cardBorder),
          ),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: c.surface,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: c.border),
                ),
                child: Text(
                  'QRIS • PINJAMYUK DIRECT',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.6,
                    color: c.textPrimary,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: c.border),
                ),
                child: CustomPaint(
                  size: const Size(176, 176),
                  painter: _QrCodePainter(seedText: widget.order.orderId),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Scan kode QR di atas menggunakan GoPay, OVO, DANA, ShopeePay, atau m-Banking.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  height: 1.4,
                  color: c.textSecondary,
                ),
              ),
            ],
          ),
        );

      case PaymentMethodType.bcaVa:
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: c.surfaceVariant,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: c.cardBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Nomor Virtual Account BCA',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: c.textSecondary,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: c.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: c.border),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        _virtualAccountNumber,
                        style: TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.5,
                          color: c.textPrimary,
                        ),
                      ),
                    ),
                    TextButton.icon(
                      onPressed: _copyVirtualAccount,
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      icon: Icon(
                        _copiedVa
                            ? Icons.check_rounded
                            : Icons.copy_rounded,
                        size: 15,
                        color: c.primary,
                      ),
                      label: Text(
                        _copiedVa ? 'Disalin' : 'Salin',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: c.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Cara Pembayaran:',
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: c.textPrimary,
                ),
              ),
              const SizedBox(height: 6),
              for (final step in const [
                '1. Buka aplikasi myBCA / BCA mobile atau ATM BCA.',
                '2. Pilih menu Transfer > BCA Virtual Account.',
                '3. Masukkan nomor VA di atas dan pastikan nominal sesuai.',
              ]) ...[
                Text(
                  step,
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.45,
                    color: c.textSecondary,
                  ),
                ),
              ],
            ],
          ),
        );

      case PaymentMethodType.eWallet:
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: c.surfaceVariant,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: c.cardBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Pilih Aplikasi E-Wallet',
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: c.textPrimary,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  for (final wallet in const ['GoPay', 'OVO']) ...[
                    if (wallet == 'OVO') const SizedBox(width: 10),
                    Expanded(
                      child: GestureDetector(
                        onTap: _isVerifying
                            ? null
                            : () => setState(() => _selectedWallet = wallet),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: _selectedWallet == wallet
                                ? c.primarySoft
                                : c.surface,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: _selectedWallet == wallet
                                  ? c.primary
                                  : c.border,
                              width: _selectedWallet == wallet ? 1.5 : 1,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              wallet,
                              style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                                color: _selectedWallet == wallet
                                    ? c.primary
                                    : c.textPrimary,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: c.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: c.border),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.phone_android_rounded,
                      size: 18,
                      color: c.primary,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Akun $_selectedWallet Terhubung',
                            style: TextStyle(
                              fontSize: 11.5,
                              color: c.textSecondary,
                            ),
                          ),
                          Text(
                            widget.userPhone,
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                              color: c.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Notifikasi konfirmasi PIN akan dikirim ke aplikasi $_selectedWallet kamu setelah tombol bayar ditekan.',
                style: TextStyle(
                  fontSize: 12,
                  height: 1.4,
                  color: c.textSecondary,
                ),
              ),
            ],
          ),
        );
    }
  }
}

class _QrCodePainter extends CustomPainter {
  _QrCodePainter({required this.seedText});

  final String seedText;

  static const int _gridSize = 21;

  bool _isFinderCell(int row, int col) {
    bool inTopLeft = row < 7 && col < 7;
    bool inTopRight = row < 7 && col >= _gridSize - 7;
    bool inBottomLeft = row >= _gridSize - 7 && col < 7;
    return inTopLeft || inTopRight || inBottomLeft;
  }

  bool _finderModuleValue(int r, int c) {
    if (r == 0 || r == 6 || c == 0 || c == 6) return true;
    if (r >= 2 && r <= 4 && c >= 2 && c <= 4) return true;
    return false;
  }

  bool _isDarkModule(int row, int col, int seed) {
    if (row < 7 && col < 7) return _finderModuleValue(row, col);
    if (row < 7 && col >= _gridSize - 7) {
      return _finderModuleValue(row, col - (_gridSize - 7));
    }
    if (row >= _gridSize - 7 && col < 7) {
      return _finderModuleValue(row - (_gridSize - 7), col);
    }

    // Quiet separator around finders
    if ((row == 7 && col <= 7) ||
        (col == 7 && row <= 7) ||
        (row == 7 && col >= _gridSize - 8) ||
        (col == _gridSize - 8 && row <= 7) ||
        (row == _gridSize - 8 && col <= 7) ||
        (col == 7 && row >= _gridSize - 8)) {
      return false;
    }

    // Timing patterns
    if (row == 6 && col > 7 && col < _gridSize - 8) return col.isEven;
    if (col == 6 && row > 7 && row < _gridSize - 8) return row.isEven;

    // Deterministic pseudo-random data modules
    if (_isFinderCell(row, col)) return false;
    final hash = (row * 31 + col * 17 + seed) ^ (row * col + 13);
    return (hash % 5) < 2;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xFF0F172A);
    final cellSize = size.width / _gridSize;
    final seed = seedText.codeUnits.fold<int>(0, (acc, c) => acc + c * 7);

    for (int row = 0; row < _gridSize; row++) {
      for (int col = 0; col < _gridSize; col++) {
        if (_isDarkModule(row, col, seed)) {
          canvas.drawRect(
            Rect.fromLTWH(
              col * cellSize,
              row * cellSize,
              cellSize + 0.3,
              cellSize + 0.3,
            ),
            paint,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _QrCodePainter oldDelegate) =>
      oldDelegate.seedText != seedText;
}
