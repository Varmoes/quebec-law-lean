import QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions421To480

namespace QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions421To480

private def historical : Applicability := ⟨True⟩

example : ¬ councilBorrowingPower historical False True True := by
  simp [councilBorrowingPower, historical]

example : ¬ councilBondIndefeasibility historical False True True True := by
  simp [councilBondIndefeasibility, historical]

example : ¬ islandTaxElectorApproval historical 6 100 25 := by
  simp [islandTaxElectorApproval, historical]

example : islandTaxElectorApproval historical 6 100 26 := by
  simp [islandTaxElectorApproval, historical]

example : councilBalancedBudget historical 100 74 26 := by
  simp [councilBalancedBudget, historical]

example : councilAdaptedProvisions historical 475 := by
  simp [councilAdaptedProvisions, historical]

example : ¬ byLawEffectiveDate historical 12 13 := by
  simp [byLawEffectiveDate, historical]

example : ¬ draftRegulationAdoptionGate historical True True True False := by
  simp [draftRegulationAdoptionGate, historical]

example : ¬ propertyDamageSubrogationCeiling historical True True 20 21 := by
  simp [propertyDamageSubrogationCeiling, historical]

example : ¬ fundingInterventionPower historical true False True True False := by
  simp [fundingInterventionPower, historical]

example : ¬ administratorDecisionAnnulment historical True True False := by
  simp [administratorDecisionAnnulment, historical]

example : ¬ confessionalPrivilegesPreserved ⟨False⟩ True True := by
  simp [confessionalPrivilegesPreserved]

end QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions421To480
