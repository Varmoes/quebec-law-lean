import QuebecLaw.NorthernVillages.Provisions469To502

namespace QuebecLaw.NorthernVillages.Provisions469To502

example : ¬ appropriationTransferAllowed True True False := fun h => h.2.2
example : expenditureInstrumentHasRequiredCertificate True := trivial
example : appropriationAvailableNextYear True True True := ⟨trivial, trivial, trivial⟩
example : mayReceiveRegionalRevenue False True False := .inr (.inl trivial)
example : treasurerPersonallyResponsible True True := ⟨trivial, trivial⟩
example : ¬ commissionSetsCompensation True True := fun h => h.2 trivial
example : annualAuditorReportTimely 120 := by
  unfold annualAuditorReportTimely
  decide
example : ¬ specialAuditRequestThreshold 5 True True False True := fun h => h.2.2.2.1
example : treasurerClaimPrescriptionYears = 5 := rfl
example : civilPecuniaryJudgmentExecutionBar True 29 := ⟨trivial, by decide⟩
example : ¬ civilPecuniaryJudgmentExecutionBar True 30 := fun h => (by decide : ¬ 30 < 30) h.2
example : ordinaryOrderEffectiveDate 20260101 none = 20260101 := rfl
example : ordinaryOrderEffectiveDate 20260101 (some 20260301) = 20260301 := rfl
example : ¬ borrowedSumGrantProtectedFromSeizure True True := fun h => h.2 trivial
example : ¬ generalMinisterialResponsibility 369 := by
  unfold generalMinisterialResponsibility
  decide
example : generalMinisterialResponsibility 380 := .inr (by decide)

end QuebecLaw.NorthernVillages.Provisions469To502
