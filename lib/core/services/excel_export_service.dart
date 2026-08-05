import 'dart:io';
import 'package:excel/excel.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';

import '../../features/party/domain/entities/party_entity.dart';
import '../../features/party/domain/entities/transaction_entity.dart';
import '../../features/cash_book/domain/entities/cash_entry_entity.dart';
import '../utils/file_helper.dart';

class ExcelExportService {
  Future<void> exportLedger(PartyEntity party, List<TransactionEntity> transactions) async {
    var excel = Excel.createExcel();
    Sheet sheetObject = excel['Sheet1'];

    // Headers
    sheetObject.appendRow([
      TextCellValue('Date'),
      TextCellValue('Description'),
      TextCellValue('Debit'),
      TextCellValue('Credit'),
    ]);

    for (var t in transactions) {
      final isDebit = t.type == 'debit';
      sheetObject.appendRow([
        TextCellValue(DateFormat('yyyy-MM-dd').format(t.entryDate)),
        TextCellValue(t.description ?? ''),
        isDebit ? DoubleCellValue(t.amount) : TextCellValue(''),
        !isDebit ? DoubleCellValue(t.amount) : TextCellValue(''),
      ]);
    }

    final path = await FileHelper.getSavePath('ledger_${party.name.replaceAll(' ', '_')}.xlsx');
    final file = File(path);
    final bytes = excel.save();
    if (bytes != null) {
      await file.writeAsBytes(bytes);
      await Share.shareXFiles([XFile(path)], subject: 'Ledger: ${party.name}');
    }
  }

  Future<void> exportCashBook(List<CashEntryEntity> entries) async {
    var excel = Excel.createExcel();
    Sheet sheetObject = excel['Sheet1'];

    sheetObject.appendRow([
      TextCellValue('Date'),
      TextCellValue('Type'),
      TextCellValue('Category'),
      TextCellValue('Amount'),
      TextCellValue('Note'),
    ]);

    for (var e in entries) {
      sheetObject.appendRow([
        TextCellValue(DateFormat('yyyy-MM-dd').format(e.entryDate)),
        TextCellValue(e.type),
        TextCellValue(e.category),
        DoubleCellValue(e.amount),
        TextCellValue(e.description ?? ''),
      ]);
    }

    final path = await FileHelper.getSavePath('cashbook.xlsx');
    final file = File(path);
    final bytes = excel.save();
    if (bytes != null) {
      await file.writeAsBytes(bytes);
      await Share.shareXFiles([XFile(path)], subject: 'Cash Book');
    }
  }

  Future<void> exportDashboardReport(String period, double sales, double receivables, double payables, double cash) async {
    var excel = Excel.createExcel();
    Sheet sheetObject = excel['Sheet1'];

    sheetObject.appendRow([
      TextCellValue('Period'),
      TextCellValue('Sales'),
      TextCellValue('Receivables'),
      TextCellValue('Payables'),
      TextCellValue('Cash'),
    ]);

    sheetObject.appendRow([
      TextCellValue(period),
      DoubleCellValue(sales),
      DoubleCellValue(receivables),
      DoubleCellValue(payables),
      DoubleCellValue(cash),
    ]);

    final path = await FileHelper.getSavePath('report_$period.xlsx');
    final file = File(path);
    final bytes = excel.save();
    if (bytes != null) {
      await file.writeAsBytes(bytes);
      await Share.shareXFiles([XFile(path)], subject: 'Report: $period');
    }
  }
}
