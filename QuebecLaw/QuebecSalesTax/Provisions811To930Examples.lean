import QuebecLaw.QuebecSalesTax.Provisions811To930

namespace QuebecLaw.QuebecSalesTax.Provisions811To930

private def applicable : Context := ⟨fun _ => True⟩
private def inapplicable : Context := ⟨fun _ => False⟩

example : receivershipEntryPeriodSplit applicable 100 101 100 :=
  ⟨trivial, rfl, rfl⟩

example : breachPaymentDeemedConsideration applicable True 109975 100000 :=
  ⟨trivial, trivial, by decide⟩

example : creditorImmovableUseDeemedTax applicable True True True 109975 9975 :=
  ⟨trivial, trivial, trivial, trivial, by decide⟩

example : ¬ priorUnfiledRelevantAssetReturnRequired applicable True True True True True :=
  fun h => h.2.2.2.2.2 trivial

example : qualifyingSubsidiaryThreshold applicable True 900 1000 90 100 :=
  ⟨trivial, trivial, by decide, by decide⟩

example : ¬ qualifyingSubsidiaryThreshold applicable True 900 1000 89 100 :=
  fun h => (by decide : ¬ 9 * 100 ≤ 10 * 89) h.2.2.2

example : groupElectionEndsAtEarliest applicable 202 200 210 200 :=
  ⟨trivial, by decide⟩

example : groupElectionFailureSolidaryLiability applicable True True True False False :=
  ⟨trivial, trivial, trivial, Or.inl trivial⟩

example : conversionFromSmallSupplierDeemedTax applicable True False 900 800 800 :=
  ⟨trivial, trivial, not_false, by decide⟩

example : ¬ goingConcernAcquirerDeemedFinancialInstitution inapplicable True True True :=
  fun h => h.1

end QuebecLaw.QuebecSalesTax.Provisions811To930
