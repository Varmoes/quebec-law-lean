import QuebecLaw.TaxAdministration.Provisions436To519

namespace QuebecLaw.TaxAdministration.Provisions436To519

private def applicable : Context := ⟨fun _ => True⟩
private def inapplicable : Context := ⟨fun _ => False⟩

example : contestationDecisionNotificationTimely applicable 8 True True :=
  ⟨trivial, by decide, trivial, trivial⟩

example : ministerPrincipalAppealExpensesRequired applicable True False True 2000 :=
  ⟨trivial, trivial, not_false, trivial, by decide⟩

example : ¬ smallClaimsApplicantEmployeeLimitMet applicable False 11 :=
  fun h => h.2.elim id (by decide : ¬ 11 ≤ 10)

example : ¬ partIIncomeReductionWithinSmallClaimsScope applicable True 55000 55001 :=
  fun h => (by decide : ¬ 55001 ≤ 55000) h.2.2.2

example : lowValueAllocationOrChargesWithinScope applicable False True 5500 :=
  ⟨trivial, Or.inr trivial, by decide⟩

example : ¬ extensionDeadlineWithinCap applicable 16 :=
  fun h => (by decide : ¬ 16 ≤ 15) h.2

example : ¬ mediationDocumentCompulsionPermitted applicable True True False False :=
  fun h => h.2.2.2.elim id id

example : ¬ historicalTipAssessmentRemissionPermitted applicable True True 19980410 :=
  fun h => (by decide : ¬ 19980410 < 19980410) h.2.2.2.2

example : mistakenCollectionPenaltyAmount applicable True 1000 100 :=
  ⟨trivial, trivial, by decide⟩

example : ¬ alternativeBasisAvailableAfterReassessmentPeriod applicable True True True True True :=
  fun h => h.2.2.2 ⟨trivial, trivial, trivial⟩

example : ¬ regulationCommencementComplies inapplicable True False 100 100 100 := fun h => h.1

end QuebecLaw.TaxAdministration.Provisions436To519
