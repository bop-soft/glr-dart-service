import 'package:test/test.dart';

import 'service.dart';

// dart test [test file name].dart

void main() {
  group('guarantor principal allocation', () {
    group('leaves right remaining amount', () {
      test('when payment amount is more than guarantor outstanding principal',
          () {
        final service = GuarantorBasedLoanRepaymentService(
            paymentAmount: 5000,
            loanBalance: 10000,
            guarantorPaidPrincipal: 2000,
            guarantorCoveredPrincipal: 3000);
        service.allocateToGuarantorCoveredPrincipal();
        expect(service.getRemainingOfPaymentAmount, 4000);
        expect(service.getGuarantorPaidPrincipal, 3000);
        expect(service.getAmountUsedForGuarantorClearance, 1000);
      });
      test('when payment amount is less than guarantor outstanding principal',
          () {
        final service = GuarantorBasedLoanRepaymentService(
            paymentAmount: 500,
            loanBalance: 10000,
            guarantorPaidPrincipal: 2000,
            guarantorCoveredPrincipal: 3000);
        service.allocateToGuarantorCoveredPrincipal();
        expect(service.getRemainingOfPaymentAmount, 0);
        expect(service.getGuarantorPaidPrincipal, 2500);
        expect(service.getAmountUsedForGuarantorClearance, 500);
      });
    });
  });
}
