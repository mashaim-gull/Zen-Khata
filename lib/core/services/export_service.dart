import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'pdf_export_service.dart';
import 'excel_export_service.dart';
import '../../features/party/domain/entities/party_entity.dart';
import '../../features/party/domain/entities/transaction_entity.dart';
import '../../features/cash_book/domain/entities/cash_entry_entity.dart';

final exportServiceProvider = Provider<ExportService>((ref) {
  return ExportService(
    PdfExportService(),
    ExcelExportService(),
  );
});

class ExportService {
  final PdfExportService _pdfService;
  final ExcelExportService _excelService;

  ExportService(this._pdfService, this._excelService);

  Future<void> exportLedgerPdf(PartyEntity party, List<TransactionEntity> transactions) async {
    await _pdfService.exportLedger(party, transactions);
  }

  Future<void> exportLedgerExcel(PartyEntity party, List<TransactionEntity> transactions) async {
    await _excelService.exportLedger(party, transactions);
  }

  Future<void> exportCashBookPdf(List<CashEntryEntity> entries) async {
    await _pdfService.exportCashBook(entries);
  }

  Future<void> exportCashBookExcel(List<CashEntryEntity> entries) async {
    await _excelService.exportCashBook(entries);
  }

  Future<void> exportDashboardReportPdf(String period, double sales, double receivables, double payables, double cash) async {
    await _pdfService.exportDashboardReport(period, sales, receivables, payables, cash);
  }

  Future<void> exportDashboardReportExcel(String period, double sales, double receivables, double payables, double cash) async {
    await _excelService.exportDashboardReport(period, sales, receivables, payables, cash);
  }
}
