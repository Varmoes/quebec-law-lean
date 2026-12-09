import QuebecLaw.CivilProcedure.PersonalStatusAndFamilyProceedings

namespace QuebecLaw.CivilProcedure

example : article391PersonalHearingRequired true true false false true = false := rfl
example : article392CourtDelegateEligible (.practisingNotaryInResidenceDistrict false) = false := rfl
example : article392OmissionRecordingComplies false false = false := rfl
example : article393SubjectMustBeServed (.minor 10) false true = true := by decide
example : article393SubjectMustBeServed (.minor 13) true false = false := by decide
example : article394NotifyPublicCuratorWithExhibits (.suppletiveTutorship 40000) = false := by decide
example : article394NotifyPublicCuratorWithExhibits (.suppletiveTutorship 40001) = true := by decide
example : article395CareOrAlienationPresentationAllowed (.ordinary true) 4 = false := by decide
example : article396PsychiatricConfinementPresentationAllowed (.publicCurator true true) 2 = true :=
  by decide
example : article397ConfinementJudgmentImmediatelyExecutable true = false := rfl
example : article398HabeasCorpusApplicationAvailable true true true = false := rfl
example : article399AttorneyGeneralAdjournmentRequirements true true 4 = false := by decide
example : article400AttendanceAndComplianceConditionsAvailable true false = false := rfl
example : article401HabeasOrderNotificationValid false false true = false := rfl
example : article402DecisionExecutable false true true false = false := rfl
example : article402DecisionExecutable false true false false = true := rfl
example : article403CivilStatusReviewWithinTime 30 = true := by decide
example : article403_1YouthProtectionDirectorMustBeNotified true false = false := rfl
example : article404AdultTutorshipOrRepresentationNoticeComplete false false 2 = true := by decide
example : article404ProtectionMandateNoticeComplete true 1 = false := by decide
example : article404_1ProposedRepresentativeDisclosureComplete ⟨true, true, false, true⟩ = false :=
  rfl
example : article405MeetingNoticeRequirements true true true true 9 = false := by decide
example : article406PublicCuratorMayApplyAndPropose true true 31 = false := by decide
example : article407ChallengeStanding false true true false = false := rfl
example : article408CostsAllocation true true = .personalDebtOfPersonsFormingLegalPerson := rfl
example : article409GeneralJudicialRulesApply true true = false := rfl
example : article409_1ChiefFavoursSameJudgeForRecord = true := rfl
example : article410DeclarationRequired false true = true := rfl
example : article411ExclusiveApplicationMayBePresented true 9 = false := by decide

end QuebecLaw.CivilProcedure
