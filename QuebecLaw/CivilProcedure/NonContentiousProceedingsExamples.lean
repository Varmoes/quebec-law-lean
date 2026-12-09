import QuebecLaw.CivilProcedure.NonContentiousProceedings

namespace QuebecLaw.CivilProcedure

private def january31 : Std.Time.PlainDate := Std.Time.PlainDate.ofYearMonthDayClip 2026 1 31
private def february10 : Std.Time.PlainDate := Std.Time.PlainDate.ofYearMonthDayClip 2026 2 10
private def march31 : Std.Time.PlainDate := Std.Time.PlainDate.ofYearMonthDayClip 2026 3 31
private def april1 : Std.Time.PlainDate := Std.Time.PlainDate.ofYearMonthDayClip 2026 4 1

example : article302NonContentiousProcedureApplies true true .approvalOrAuthorizationOfAct =
    true := rfl
example : article302NonContentiousProcedureApplies false true .approvalOrAuthorizationOfAct =
    false := rfl
example : article303ListedCategoryEligible .filiationOfChildBornOfSurrogacyProject = true := rfl
example : article303ListedCategoryEligible .homologationOfDeFactoUnionTerminationAgreement =
    true := rfl
example : article303ListedCategoryEligible (.supportPaymentExemptionOrSuspension false) =
    false := rfl
example : article304ProcedureRoute true = .referralToCourtForBookTwoProcedure := rfl
example : article304DirectionAvailableAfterContest true .exemptionWithOtherConditions = true := rfl
example : article305ProtectedPersonStandardsMet true true false true = false := rfl
example : article306CourtPresentationNoticeCompliant true true true false = false := rfl
example : Article307SaleApplicationFacts.requirementsMet
    ⟨true, true, some .publicTender, true, true, true, none⟩ = true := rfl
example : Article307SaleApplicationFacts.requirementsMet
    ⟨true, true, some .auction, true, true, true, some false⟩ = false := rfl
example : article308PresentationDate (3 : Nat) (some 10) = 10 := rfl
example : article308WithinNominalPresentationWindow january31 february10 = true :=
  by native_decide
example : article308WithinNominalPresentationWindow january31 march31 = true :=
  by native_decide
example : article308WithinNominalPresentationWindow january31 april1 = false :=
  by native_decide
example : article309CourtVerificationRequirementsMet true false true = false := rfl
example : article309MeasureAvailable (.appointIndependentAppraiser false) = false := rfl
example : article309ProofMayBeMade true true .realEvidence = true := rfl
example : article310CourtMayInviteInformalRepresentations true true = true := rfl
example : article310CourtMustPostponeForContentiousProcedure true false = false := rfl
example : article311ParticipationAloneDoesNotMakeWitness
    .invitedToMakeRepresentationsOrParticipateInDeliberations = true := rfl
example : article311CourtMayOrderWitnessEquivalentCosts
    .summonedToFamilyConnectionsOrFriendsMeeting true .applicant = false := rfl
example : article312MayPresentToNotary (.minorTutorship true) = false := rfl
example : article312MayPresentToNotary (.probateOrLettersOfVerification true) = false := rfl
example : article312NotaryMayDecideAncillaryMatter true false = true := rfl
example : Article313NotarialIntakeFacts.requirementsMet ⟨true, false, true, true⟩ = false := rfl
example : article313FamilyMeetingRequired true = true := rfl
example : article313ConferenceMayBeCalled true = true := rfl
example : article313ConferenceInvitationsComplete true false = false := rfl
example : article313PublicNoticeFilingRequirementsMet true true = true := rfl
example : article313ClerkMustInformNotaryWithoutDelay true = true := rfl
example : article314RepresentationsRequirementsMet (.meetingOrConferenceHeld true false) =
    false := rfl
example : article314RepresentationsRequirementsMet (.meetingOrConferenceNotRequired true) =
    true := rfl
example : article315NotaryMayDetermineConclusionsOnIncapacity true true true false = false := rfl
example : article315MeetingDisclosureRequirementsMet true true = true := rfl
example : article315DocumentVerificationRequirementsMet .holographWill true true = true := rfl
example : article316NotaryMustInformInterestedPersons true = true := rfl
example : article316NotaryMayContinueInAssistanceCase true true false = false := rfl
example : article317NotaryMustWithdraw true true = true := rfl
example : article317TransferRequirementsMet true true true true false = false := rfl
example : article317TransferRequirementsMet true true true false false = true := rfl
example : article317CourtMayAssignEvidenceCollection true = true := rfl
example : article317CourtRefersBackToNotary true = true := rfl
example : Article318NotarialMinutesFacts.requirementsMet ⟨true, true, true, true, true, false⟩ =
    false := rfl
example : article319FilingOnlySecuresPublicNotice true = true := rfl
example : article319NotaryMustInformInterestedPersonsOfFiling true = true := rfl
example : article320MinutesNotificationRequired (.minorConcerned 13) = false := rfl
example : article320MinutesNotificationRequired (.minorConcerned 14) = true := rfl
example : article320OppositionWithinTenDaysBeforePlannedFiling 0 = false := rfl
example : article320OppositionWithinTenDaysBeforePlannedFiling 10 = true := rfl
example : article320OppositionWithinTenDaysBeforePlannedFiling 11 = false := rfl
example : article320FiledMinutesEffect true false .tutorOrTutorshipCouncilForMinor =
    .appointmentEffectiveAndClerkSendsAttestation := rfl
example : article320FiledMinutesEffect true true .tutorOrTutorshipCouncilForMinor =
    .noUnopposedFilingEffectEstablished := rfl
example : article320FiledMinutesEffect true false .otherMatterSubjectToCourtReviewUnderArticle320 =
    .courtMayGrantAmendOrRejectConclusions := rfl
example : article320AppointmentAttestationToBeSentWithoutDelay true .minor = true := rfl
example : article320ClerkMustSendJudgmentWithoutDelay true false = false := rfl

end QuebecLaw.CivilProcedure
