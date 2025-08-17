class GuarantorBasedLoanRepaymentService {
  num paymentAmount;
  num loanBalance;
  num guarantorPaidPrincipal;
  num guarantorCoveredPrincipal;
  
  GuarantorBasedLoanRepaymentService({
    required this.paymentAmount,
    required this.loanBalance,
    required this.guarantorPaidPrincipal,
    required this.guarantorCoveredPrincipal,
  }) {
    _init();
  }

  num _guarantorPaidPrincipal = 0;
  num get getGuarantorPaidPrincipal => _guarantorPaidPrincipal;
  set _setGuarantorPaidPrincipal(num value) => _guarantorPaidPrincipal = value;

  num _guarantorCoverOutstanding = 0;
  num get getGuarantorCoverOutstanding => _guarantorCoverOutstanding;
  set _setGuarantorCoverOutstanding(num value) =>
      _guarantorCoverOutstanding = value;

  num _remainingOfPaymentAmount = 0;
  num get getRemainingOfPaymentAmount => _remainingOfPaymentAmount;
  set setRemainingOfPaymentAmount(num value) =>
      _remainingOfPaymentAmount = value;

  num _amountUsedForGuarantorClearance = 0;
  num get getAmountUsedForGuarantorClearance =>
      _amountUsedForGuarantorClearance;
  set setAmountUsedForGuarantorClearance(num value) =>
      _amountUsedForGuarantorClearance = value;

  _init() {
    setRemainingOfPaymentAmount = paymentAmount;
    _setGuarantorCoverOutstanding =
        guarantorCoveredPrincipal - guarantorPaidPrincipal;
    _setGuarantorPaidPrincipal = guarantorPaidPrincipal;
    setAmountUsedForGuarantorClearance = getGuarantorCoverOutstanding;
  }

  allocateToGuarantorCoveredPrincipal() {
    if (getRemainingOfPaymentAmount > getGuarantorCoverOutstanding) {
      _setGuarantorPaidPrincipal =
          getGuarantorPaidPrincipal + getGuarantorCoverOutstanding;
      setRemainingOfPaymentAmount =
          getRemainingOfPaymentAmount - getGuarantorCoverOutstanding;
    } else {
      _setGuarantorPaidPrincipal = getGuarantorPaidPrincipal + getRemainingOfPaymentAmount;
      setAmountUsedForGuarantorClearance = getRemainingOfPaymentAmount;
      setRemainingOfPaymentAmount = 0;
    }
  }

  allocateToBorrowerCoveredPrincipal() {}

  allocateToPenalty() {}

  allocateToInterest() {}

  updateLoanBalance() {}
}
