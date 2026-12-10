import QuebecLaw.CreeInuitNaskapiEducation.Provisions551To600

namespace QuebecLaw.CreeInuitNaskapiEducation.Provisions551To600

example : ¬ specialEducationAdmissionConsultationComplies True True False True True :=
  fun h => h.2.2.2.1

example : ¬ schoolTreatmentParityUnderArchivedPart True True True False :=
  fun h => h.1

example : religiousParticipationCompulsionProhibited True True True True True :=
  ⟨True.intro, True.intro, True.intro, True.intro, True.intro⟩

example : ¬ islandOfMontrealWithinPartDefinition True True True :=
  fun h => h.2.2 True.intro

example : councilMemberAllocationComplies 17 6 2 3 True True True :=
  ⟨True.intro, rfl, rfl, rfl, rfl, True.intro, True.intro⟩

example : ¬ immovableOperationNeedsMinisterialAuthorization 10000000 0 True False False True :=
  fun h => h.2.elim (fun op => (by decide : ¬ 10000000 < 10000000) op.2) (fun lease => lease.1)

example : immovableOperationNeedsMinisterialAuthorization 10000001 0 True False False True :=
  ⟨True.intro, Or.inl ⟨True.intro, by decide⟩⟩

example : ¬ legacyCouncilBondValidityConclusive False True True True :=
  fun h => h.2.1

example : ¬ councilFinancialStatementsSubmissionComplies 91 True True True True :=
  fun h => (by decide : ¬ 91 ≤ 90) h.2.2.1

end QuebecLaw.CreeInuitNaskapiEducation.Provisions551To600
