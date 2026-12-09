import QuebecLaw.CivilProcedure.ExpertReportsAndEvidenceDisclosure

namespace QuebecLaw.CivilProcedure

example : ¬ article238_reportRequirements True True True True False :=
  fun report => report.2.2.2 trivial

example : article239_partyExpertReportDuty True False False := ⟨trivial, id⟩

example : article240_jointExpertClarificationAndMeetingDuty True False True False False :=
  fun conditions => conditions.2.1.elim

example : ¬ article241_reportDismissalApplicationRequirements True True False False True 11 :=
  fun application => (by decide : ¬ 11 ≤ 10) application.2.2.2

example : ¬ article242_psychosocialExaminationGround True True True False True False :=
  fun ground => (ground.2.2 trivial).elim id And.right

example : article243_examinationNoticeRequirements True True True True False 10 :=
  ⟨trivial, trivial, Nat.le_refl _, trivial, Or.inl trivial⟩

example : ¬ article244_courtMayStopOrModifyExamination False True := fun ground => ground.1

example : ¬ article245_authorizedCopyScope False := id

example : article246_courtOrderGround True True := ⟨trivial, trivial⟩

example : article247_exhibitListingRequirement True False False .judicialApplication :=
  Or.inl trivial

example : article248_alternativeDisclosurePeriod none = 30 := rfl

example : ¬ article249_alternativeAccessRequired True True False := fun duty => duty ⟨trivial, trivial⟩

example : article250_defaultFilingLeadDays 14 = 3 := rfl

example : article250_defaultFilingLeadDays 15 = 15 := rfl

example : ¬ article251_partyRealEvidencePreservationRequired True False False :=
  fun duty => (duty trivial).elim id id

example : article252_interlocutoryEvidenceProduction True False False True := Or.inl trivial

example : article253_maySeekNeighboringImmovableInspection True True := ⟨trivial, trivial⟩

example : ¬ article254_applicationProcedure True True True 4 :=
  fun application => (by decide : ¬ 5 ≤ 4) application.2.2.2

example : ¬ article255_authorizedDepositionsAndReportsCountAsLegalCosts False := id

end QuebecLaw.CivilProcedure
