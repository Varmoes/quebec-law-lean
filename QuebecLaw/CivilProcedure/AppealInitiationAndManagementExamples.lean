import QuebecLaw.CivilProcedure.AppealInitiationAndManagement

namespace QuebecLaw.CivilProcedure

example : ¬ article355_executionStayed True True := fun stay => stay.2 trivial

example : ¬ article356_supplementaryGroundsPermission True True False := fun permission => permission.2.2

example : article357_deemedAppealFilingDate (.granted 7) = some 7 := rfl

example : article357_deemedAppealFilingDate .denied = none := rfl

example : article358_representationPeriodStart true .respondent = .notification := rfl

example : article358_representationPeriodStart true .intervenor = .judgeGrantsLeaveOrTakesNote := rfl

example : article359_incidentalAppealSurvives True True := trivial

example : ¬ article360_incidentalFilingRequirements True True 11 :=
  fun filing => (by decide : ¬ 11 ≤ 10) filing.2.2

example : article361_appealDeadlineDays .confirmsOrQuashesPrejudgmentSeizure = 10 := rfl

example : article361_appealDeadlineDays .opposesRelease = 5 := rfl

example : article362_successorsPeriodStart true false (some 8) = none := rfl

example : ¬ article363_latePrincipalAppealPermissionGround True True False :=
  fun permission => permission.2.2

example : article364_suretyshipOrderGround True False True := ⟨Or.inl trivial, trivial⟩

example : ¬ article365_dismissalApplicationTiming 20 29 :=
  fun timing => (by decide : ¬ 30 ≤ 29) timing.2

example : article366_mayDenyDismissalOnRecord False True := Or.inr trivial

example : ¬ article367_managementMeasureRequirements True False False .modifyCodeDeadlines :=
  fun measure => measure.2

example : article368_clerkMaySetHearingAndCalendar True True := ⟨trivial, trivial⟩

example : article369_informalRequestForChiefJusticeDirectives True True := ⟨trivial, trivial⟩

example : ¬ article370_partyAppealSubmissionRequirements True True True True False :=
  fun submission => submission.2.2.2 trivial

example : ¬ article371_incidentalAppealParticularsRequired True False := fun duty => duty trivial

example : ¬ article372_jointStatementRequirements True True 46 :=
  fun requirements => (by decide : ¬ 46 ≤ 45) requirements.2.2

end QuebecLaw.CivilProcedure
