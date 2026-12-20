import 'package:flutter_test/flutter_test.dart';
import 'package:medi_reminder/domain/entities/dose_record.dart';
import 'package:medi_reminder/domain/entities/medicine.dart';
import 'package:medi_reminder/domain/services/stock_calculator.dart';

void main() {
  const calculator = StockCalculator();

  test('taken decreases once and reversing it restores stock', () {
    final afterTaken = calculator.stockAfterStatusChange(
      currentStock: 5,
      unitsPerDose: 2,
      previousStatus: DoseStatus.missed,
      nextStatus: DoseStatus.taken,
    );
    expect(afterTaken, 3);
    expect(
      calculator.stockAfterStatusChange(
        currentStock: afterTaken,
        unitsPerDose: 2,
        previousStatus: DoseStatus.taken,
        nextStatus: DoseStatus.missed,
      ),
      5,
    );
  });

  test('repeated taken and skipped transitions do not change stock', () {
    expect(
      calculator.stockAfterStatusChange(
        currentStock: 4,
        unitsPerDose: 1,
        previousStatus: DoseStatus.taken,
        nextStatus: DoseStatus.taken,
      ),
      4,
    );
    expect(
      calculator.stockAfterStatusChange(
        currentStock: 4,
        unitsPerDose: 1,
        previousStatus: DoseStatus.skipped,
        nextStatus: DoseStatus.missed,
      ),
      4,
    );
  });

  test('stock is clamped at zero and days remaining use scheduled doses', () {
    expect(
      calculator.stockAfterStatusChange(
        currentStock: 1,
        unitsPerDose: 2,
        previousStatus: null,
        nextStatus: DoseStatus.taken,
      ),
      0,
    );
    final medicine = Medicine(
      id: 'm1',
      name: 'Medicine',
      dosage: '1 tablet',
      type: 'Tablet',
      frequency: 'legacy',
      stock: 6,
      times: const ['08:00', '20:00'],
      unitsPerDose: 2,
      scheduleType: ScheduleType.everyNDays,
      intervalDays: 3,
    );
    expect(calculator.daysRemaining(medicine), 4.5);
    expect(calculator.isLowStock(medicine), isFalse);
  });
}
