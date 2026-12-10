import QuebecLaw.FinancialDistribution.LegacyProceedingsAndAdministration

open QuebecLaw.FinancialDistribution.LegacyProceedingsAndAdministration

example : legacyHearingMayContinue 19990930 True True False :=
  ⟨trivial, by decide, Or.inl trivial⟩

example : ¬ legacyDisciplineCommitteeJurisdiction 19990930 True True := by
  simp [legacyDisciplineCommitteeJurisdiction]

example : firstChamberBoardAppointmentCompliant True True True 30 :=
  ⟨trivial, trivial, trivial, rfl⟩

example : collectionDirection .french = .mandatory := rfl

example : collectionDirection .english = .discretionary := rfl

example : mappedReference .damageInsuranceIntermediary false =
    some .damageAgentBrokerOrClaimsAdjuster := rfl

example : mappedReference .damageInsuranceIntermediary true = none := rfl

example : ¬ transitionalRegulationAllowed 19990701 True True := by
  simp [transitionalRegulationAllowed]
