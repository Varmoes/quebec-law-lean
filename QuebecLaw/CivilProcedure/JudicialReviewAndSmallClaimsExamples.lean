import QuebecLaw.CivilProcedure.JudicialReviewAndSmallClaims

namespace QuebecLaw.CivilProcedure

example : article530ReviewPresentationMeetsRequirements true true 14 = false := rfl
example : article531AppellateJudgeMayStay true true = true := rfl
example : article532CourtMayConferOfficeOnAnother true true false = false := rfl
example : article533ExecutionRule true true = .municipalElectionStatuteGovernsProvisionalExecution :=
  rfl
example : article534NewHolderMayExerciseOffice true true false = false := rfl
example : article535CoveredMunicipalElectionChallengePermittedUnderChapter false = false := rfl
example : article535_1SpecialCourtOfQuebecRulesApply true false 10000000 = false := rfl
example : article535_2CaseProtocolRequired = false := rfl
example : article535_3OriginatingApplicationPageLimitMet 6 false = false := rfl
example : article535_4PlaintiffCompletionTimelyAndComplete 20 true true = true := rfl
example : article535_5PreliminaryDisclosureTimelyAndComplete 46 true true = false := rfl
example : article535_6DefencePageLimitMet 7 true false = true := rfl
example : article535_7FilingDeadline 51 = .fortyFiveDayLateNotificationRule := rfl
example : article535_8ConferenceRequired true false false = true := rfl
example : article535_9EntitledToOneOralPretrialExamination 4999999 = false := rfl
example : article535_9EntitledToOneOralPretrialExamination 5000000 = true := rfl
example : article535_10OriginOrIntegrityPresumedAdmitted true true = false := rfl
example : article535_11CourtMayOrderParticularsOrStrikeImmaterialAllegations false = false := rfl
example : article535_12SettlementConferenceWindowMet 160 = true := rfl
example : article535_13SettingDownDue false true = true := rfl
example : article535_14WitnessAffidavitMayReplaceTestimony true true 6 = true := rfl
example : article535_15JointExpertOpinionRequired 4999999 false = true := rfl
example : article535_15JointExpertOpinionRequired 5000000 false = false := rfl
example : article536QualifiesUnderMonetaryRule 1500000
    (.contractResolutionResiliationOrCancellation 1500000 1500001) = false := rfl
example : article537Excluded .dwellingLease = true := rfl
example : article538ImpermissibleClaimDivision true true = false := rfl
example : article539CreditorsMayJoin true [1000000, 1500001] 1500000 = false := rfl
example : article539_1Timeline 2027 100000 = some ⟨100000, 2028, 9, 1, 8, 1⟩ := rfl
example : article539_2DecisionRoute true true = .hearParties := rfl
example : article540ConciliationConsequence false false =
    .managementMeasuresButJudgeCannotTryOrDecideIncidentalApplications := rfl
example : article541AvailableRoutes true = [.transferToCompetentCourt, .proceedUnderTitleOnePointOne] :=
  rfl
example : article542CourtMayAuthorizeLawyerRepresentation true false = false := rfl
example : article543ClerkHelpPermitted true .legalAdvice = false := rfl
example : SmallClaimsApplicationContents.article544RequirementsMet
    ⟨true, true, true, true, true, false⟩ = false := rfl
example : article545ReviewApplicationTimely 16 = false := rfl
example : article546DefaultJudgmentMayBeRenderedWithoutFurtherNotice true false true = false := rfl

end QuebecLaw.CivilProcedure
