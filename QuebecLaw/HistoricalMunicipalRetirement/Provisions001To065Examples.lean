import QuebecLaw.HistoricalMunicipalRetirement.Provisions001To065

namespace QuebecLaw.HistoricalMunicipalRetirement.Provisions001To065

private def verified : Applicability := ⟨True, True⟩
private def unknownEntitlement : Applicability := ⟨True, False⟩

example : creditedServiceWholeYears verified 85 8 := by
  simp [creditedServiceWholeYears, Applicability.verified, verified]
example : ordinaryPensionVesting verified 8 := by
  simp [ordinaryPensionVesting, Applicability.verified, verified]
example : ¬ ordinaryPensionVesting verified 7 := by
  simp [ordinaryPensionVesting, Applicability.verified, verified]
example : ¬ ordinaryPensionVesting unknownEntitlement 8 := by
  simp [ordinaryPensionVesting, Applicability.verified, unknownEntitlement]
example : ordinaryPensionPayableDate verified 60 10 12 12 False True := by
  simp [ordinaryPensionPayableDate, Applicability.verified, verified]
example : pensionerGuaranteedPeriodDeath verified 179 True False True False := by
  simp [pensionerGuaranteedPeriodDeath, Applicability.verified, verified]
example : ¬ pensionerGuaranteedPeriodDeath verified 180 True False True False := by
  simp [pensionerGuaranteedPeriodDeath, Applicability.verified, verified]
example : reimbursementPaymentDeadline verified 180 True True True True := by
  simp [reimbursementPaymentDeadline, Applicability.verified, verified]
example : ¬ reimbursementPaymentDeadline verified 181 True True True True := by
  simp [reimbursementPaymentDeadline, Applicability.verified, verified]

end QuebecLaw.HistoricalMunicipalRetirement.Provisions001To065
