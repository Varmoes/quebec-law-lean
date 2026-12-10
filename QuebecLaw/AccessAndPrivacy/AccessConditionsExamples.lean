import QuebecLaw.AccessAndPrivacy.AccessConditions

namespace QuebecLaw.AccessAndPrivacy.AccessConditions

example : ¬ accessFeeCompliant 4 3 True ⟨True, False, False⟩ := by simp [accessFeeCompliant]
example : ¬ accessFeeCompliant 3 3 True ⟨True, True, False⟩ := by simp [accessFeeCompliant]

example : section13ProvidesAccessBy True .forthcomingWithinSixMonths (.loan True) := by
  simp [section13ProvidesAccessBy]

example : ¬ section13ProvidesAccessBy True .forthcomingWithinSixMonths (.loan False) := by
  simp [section13ProvidesAccessBy]

example : ¬ fullRefusalOnRestrictedInformationAllowed True False := by
  simp [fullRefusalOnRestrictedInformationAllowed]

example : ¬ partialDisclosureCompliant True False True False := by
  simp [partialDisclosureCompliant]

example : requiredClassificationInstrument true = .archivesActPlan := rfl

example : ¬ webDistributionCompliant .otherPublicBody False False False := by
  simp [webDistributionCompliant]

example : webDistributionCompliant .nationalAssembly True False False := by
  simp [webDistributionCompliant]

end QuebecLaw.AccessAndPrivacy.AccessConditions
