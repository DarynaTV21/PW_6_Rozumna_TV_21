import 'dart:math';

class CalculationResult {
  final String title;
  final String value;

  CalculationResult(this.title, this.value);
}

class Calculations {
  static List<CalculationResult> calculate(
      double ph, double kvEP6, double tgFEP4) {
    const uH = 0.38;

    // Кількість ЕП
    const nEP1 = 4.0, nEP2 = 2.0, nEP3 = 4.0, nEP4 = 1.0;
    const nEP5 = 1.0, nEP6 = 1.0, nEP7 = 2.0, nEP8 = 1.0;

    // Потужності
    const PhEP2 = 14.0, PhEP3 = 42.0, PhEP4 = 36.0;
    const PhEP5 = 20.0, PhEP6 = 40.0, PhEP7 = 32.0, PhEP8 = 20.0;

    // Коефіцієнти
    const KvEP1 = 0.15, KvEP2 = 0.12, KvEP3 = 0.15;
    const KvEP4 = 0.3, KvEP5 = 0.5;
    const KvEP7 = 0.2, KvEP8 = 0.65;

    const tgFEP1 = 1.33, tgFEP2 = 1.0, tgFEP3 = 1.33;
    const tgFEP5 = 0.75, tgFEP6 = 1.0, tgFEP7 = 1.0, tgFEP8 = 0.75;

    // Цех
    const nPhShop = 2330.0;
    const nPhKvShop = 752.0;
    const nPhKvTgFShop = 657.0;
    const nPhPowShop = 96388.0;

    // Розрахунки
    final mul1 = nEP1 * ph;
    final mul2 = nEP2 * PhEP2;
    final mul3 = nEP3 * PhEP3;
    final mul4 = nEP4 * PhEP4;
    final mul5 = nEP5 * PhEP5;
    final mul6 = nEP6 * PhEP6;
    final mul7 = nEP7 * PhEP7;
    final mul8 = nEP8 * PhEP8;

    final sumMul =
        mul1 + mul2 + mul3 + mul4 + mul5 + mul6 + mul7 + mul8;

    final sumMulPow =
        nEP1 * pow(ph, 2) +
            nEP2 * pow(PhEP2, 2) +
            nEP3 * pow(PhEP3, 2) +
            nEP4 * pow(PhEP4, 2) +
            nEP5 * pow(PhEP5, 2) +
            nEP6 * pow(PhEP6, 2) +
            nEP7 * pow(PhEP7, 2) +
            nEP8 * pow(PhEP8, 2);

    final Kv = (mul1 * KvEP1 +
        mul2 * KvEP2 +
        mul3 * KvEP3 +
        mul4 * KvEP4 +
        mul5 * KvEP5 +
        mul6 * kvEP6 +
        mul7 * KvEP7 +
        mul8 * KvEP8) /
        sumMul;

    final nE = pow(sumMul, 2) / sumMulPow;
    const Kr = 1.25;

    final Pp = Kr *
        (mul1 * KvEP1 +
            mul2 * KvEP2 +
            mul3 * KvEP3 +
            mul4 * KvEP4 +
            mul5 * KvEP5 +
            mul6 * kvEP6 +
            mul7 * KvEP7 +
            mul8 * KvEP8);

    final Qp =
    (mul1 * KvEP1 * tgFEP1 +
        mul2 * KvEP2 * tgFEP2 +
        mul3 * KvEP3 * tgFEP3 +
        mul4 * KvEP4 * tgFEP4 +
        mul5 * KvEP5 * tgFEP5 +
        mul6 * kvEP6 * tgFEP6 +
        mul7 * KvEP7 * tgFEP7 +
        mul8 * KvEP8 * tgFEP8);

    final Sp = sqrt(pow(Pp, 2) + pow(Qp, 2));
    final Ip = Pp / uH;

    final KvShop = nPhKvShop / nPhShop;
    final nEShop = pow(nPhShop, 2) / nPhPowShop;
    const KrShop = 0.7;

    final PpShop = KrShop * nPhKvShop;
    final QpShop = KrShop * nPhKvTgFShop;

    final SpShop = sqrt(pow(PpShop, 2) + pow(QpShop, 2));
    final IpShop = PpShop / uH;

    return [
      CalculationResult("1.1. Груповий коефіцієнт використання для ШР1=ШР2=ШР3:", Kv.toStringAsFixed(4)),
      CalculationResult("1.2. Ефективна кількість ЕП для ШР1=ШР2=ШР3:", nE.toStringAsFixed(4)),
      CalculationResult("1.3. Розрахунковий коефіцієнт активної потужності для ШР1=ШР2=ШР3:", Kr.toStringAsFixed(2)),
      CalculationResult("1.4. Розрахункове активне навантаження для ШР1=ШР2=ШР3:", Pp.toStringAsFixed(2)),
      CalculationResult("1.5. Розрахункове реактивне навантаження для ШР1=ШР2=ШР3:", Qp.toStringAsFixed(2)),
      CalculationResult("1.6. Повна потужність для ШР1=ШР2=ШР3:", Sp.toStringAsFixed(3)),
      CalculationResult("1.7. Розрахунковий груповий струм для ШР1=ШР2=ШР3:", Ip.toStringAsFixed(2)),
      CalculationResult("1.8. Коефіцієнти використання цеху в цілому:", KvShop.toStringAsFixed(2)),
      CalculationResult("1.9. Ефективна кількість ЕП цеху в цілому:", nEShop.toStringAsFixed(1)),
      CalculationResult("1.10. Розрахунковий коефіцієнт активної потужності цеху в цілому:", KrShop.toStringAsFixed(1)),
      CalculationResult("1.11. Розрахункове активне навантаження на шинах 0,38 кВ ТП:", PpShop.toStringAsFixed(1)),
      CalculationResult("1.12. Розрахункове реактивне навантаження на шинах 0,38 кВ ТП:", QpShop.toStringAsFixed(1)),
      CalculationResult("1.13. Повна потужність на шинах 0,38 кВ ТП:", SpShop.toStringAsFixed(1)),
      CalculationResult("1.14. Розрахунковий груповий струм на шинах 0,38 кВ ТП:", IpShop.toStringAsFixed(1)),
    ];
  }
}