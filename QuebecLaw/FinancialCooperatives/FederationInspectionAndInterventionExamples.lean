import QuebecLaw.FinancialCooperatives.FederationInspectionAndIntervention

open QuebecLaw.FinancialCooperatives.FederationInspectionAndIntervention

example : commissionComposition 4 2 True := ⟨trivial, by decide, by decide⟩

example : ¬ commissionComposition 3 2 True := fun h => by
  have impossible := h.2.2
  omega

example : federationWrittenInstructionsAllowed False True True True True :=
  ⟨Or.inr trivial, trivial, trivial, trivial⟩

example : ¬ federationComplianceProgramOrderAllowed False True True True := fun h => h.1

example : initialSuspensionAllowed 30 False True False :=
  ⟨by decide, Or.inr (Or.inl trivial)⟩

example : suspensionProcedureCompliant False False False True :=
  Or.inr (Or.inr trivial)

example : ¬ escalatedInterventionAllowed False False True True True := by
  simp [escalatedInterventionAllowed]

example : interventionNoticeCompliant False False True True :=
  ⟨False.elim, fun _ => trivial⟩
