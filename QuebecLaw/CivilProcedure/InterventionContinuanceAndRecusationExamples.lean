import QuebecLaw.CivilProcedure.InterventionContinuanceAndRecusation

namespace QuebecLaw.CivilProcedure

example : article184InterventionKind .partySeeksRecourseInWarrantyAgainstThirdPerson =
    .forced := rfl
example : article185VoluntaryInterventionRoute .onlyParticipationInTrialArgument =
    .friendOfCourt := rfl
example : article185BecomesParty .aggressive = true := rfl
example : article185BecomesParty .friendOfCourt = false := rfl
example : Article186DeclarationFacts.requirementsMet ⟨true, true, true, false⟩ = false := rfl
example : article186OppositionTimely true 10 = true := rfl
example : article186OppositionTimely true 11 = false := rfl
example : article186InterventionProcedureEffect false true true =
    .interestPresumedSufficientAndProcedureAccepted := rfl
example : article186InterventionProcedureEffect true true true =
    .intervenorPresentsDeclarationForCourtRuling := rfl
example : article187FriendOfCourtDeclarationCompliant true true true 4 = false := rfl
example : article187CourtMayAuthorizeFriendOfCourt true true false = false := rfl
example : Article188ForcedInterventionDeclaration.requirementsMet ⟨true, true, true, true, false⟩ =
    false := rfl
example : article188ThirdPersonAnsweredInTime 15 = true := rfl
example : article188ThirdPersonAnsweredInTime 16 = false := rfl
example : article188OtherPartyOppositionTimely true 10 = true := rfl
example : article189WarrantyKind .suedAsHolderOfThing = .formal := rfl
example : article189WarrantorMayTakeUpDefence .simple = false := rfl
example : article189SimpleWarrantorMayContestApplication .simple = true := rfl
example : article189FormalWarrantyPlaintiffMaySeekReliefFromDefending .formal = true := rfl
example : article189RelievedWarrantyPlaintiffMayRemainForPreservation true true = true := rfl
example : article189JudgmentEnforceableAgainstWarrantyPlaintiff true false = false := rfl
example : article190JointTreatmentApplies true false = true := rfl
example : article191DisavowalApplicationRequirementsMet (.afterJudgment false) true true =
    false := rfl
example : article191MaySeekRepudiation true = true := rfl
example : article191JudgmentExecutionStayed false = false := rfl
example : article191RepudiatedActsAnnulledAndPartiesRestored true = true := rfl
example : article192FormalNoticeRequired false .death = false := rfl
example : article192FormalNoticeRequired true .withdrawal = true := rfl
example : article192AnswerTimely 10 = true := rfl
example : article192PleadingOrJudgmentBarApplies true = true := rfl
example : article192MandateRevocationNotificationCompliant true false = false := rfl
example : article192SubstituteRepresentationStatementCompliant true true = true := rfl
example : article192ProceedingContinuesAsIfUnrepresented true = true := rfl
example : article192OtherPartyMayRequestWithoutPriorNotice true .defendant =
    some .dismissApplication := rfl
example : article192RepresentedPartyDeemedInformed true .otherLawyerDisqualified = true := rfl
example : article193LawyerMayBeDisqualified true (.calledToTestifyOnEssentialFacts false) =
    false := rfl
example : article193LawyerMayBeDisqualified true .unremediedConflictOfInterest = true := rfl
example : article194PreDateWithdrawalPermitted true false = false := rfl
example : article194PostDateWithdrawalOrSubstitutionPermitted true true = true := rfl
example : article195CourtMayAdjournForRepresentationChange true true = true := rfl
example : article196StayAfterTrialReadinessExtension .death false 10 = none := rfl
example : article196StayAfterTrialReadinessExtension .death true 10 = some 10 := rfl
example : article197LawyerMustNotifyOtherParties .statusOrCapacityChanged true = true := rfl
example : article197PleadingEffective false true = true := rfl
example : article197PleadingEffective false false = false := rfl
example : article198MayContinueProceeding .successorAcquiredDisputedRight = true := rfl
example : article199HeirsMustNotifyLiquidatorContacts true true = true := rfl
example : article199PleadingEffective true true = false := rfl
example : article199ProceedingStayed true false = true := rfl
example : article200ContinuanceNoticeCompliant true true false = false := rfl
example : article200ContinuanceContestationTimely 10 = true := rfl
example : article200ContinuanceDeemedAdmitted true true false = true := rfl
example : article200PartyMayGiveFormalNoticeToContinue true = true := rfl
example : article200DefaultLikeRequestAvailable true .plaintiff = some .setDownForJudgment := rfl
example : article201JudgeMustNotifyChiefWithoutDelay true = true := rfl
example : article201ChiefMustDesignateReplacementAndInformParties true = true := rfl
example : article201PartyStatementCompliant true false true = false := rfl
example : article201RecusationApplicationAvailable true true false = true := rfl
example : article201RecusationApplicationAvailable true true true = false := rfl
example : article201RecusationDocumentMustBeFiled true = true := rfl

end QuebecLaw.CivilProcedure
