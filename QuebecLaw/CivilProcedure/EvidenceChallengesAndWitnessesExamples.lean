import QuebecLaw.CivilProcedure.EvidenceChallengesAndWitnesses

namespace QuebecLaw.CivilProcedure

example : preservedDiscoveryMaterialMayBeUsed true = true := rfl
example : priorDiscoveryBarsReexaminationOrObjections = false := rfl
example : partyMayPreserveEvidenceBeforeTrial (.property true false) true true = false := rfl
example : partyMayChallengeAuthenticActAsForgery true true true false = false := rfl
example : forgeryNoticeOutcome false false true = .excludeOrRemoveAct := rfl
example : requestedForgeryFilingOrder true true true = some .original := rfl
example : notificationCertificateCorrectionPermitted false true false = false := rfl
example : documentChallengeMeetsArticle262 .originDisputed true false = false := rfl
example : proponentMustProveDocumentSemiAuthentic true true = true := rfl
example : semiAuthenticActFilingOrder false = .certifiedCopy := rfl
example : formalAdmissionNoticeMeetsArticle264 false false true 30 = true := by decide
example : answerToAdmissionNoticeTimely true true 11 = false := by decide
example : silenceDeemsOriginAndIntegrityAdmitted true true true = true := rfl
example : silenceDeemsContentsTrue = false := rfl
example : ordinaryTrialSequence.head? = some .burdenedPartyEvidence := rfl
example : absentWitnessAdjournmentMayBeAvoided true false = false := rfl
example : courtMayDirectPremisesOrThingsInspection true true = true := rfl
example : courtMaySignalAndAuthorizeRemedyOfDeficiency false true = false := rfl
example : witnessSubpoenaNotificationMeetsArticle269 .lawyer 1 24 true true true = true := by decide
example : witnessSubpoenaNotificationMeetsArticle269 .lawyer 0 23 true true true = false := by decide
example : witnessMayBeCalledForPurpose (.notaryOrSurveyorSolelyProducingAuthenticMinuteCopy false) =
    false := rfl
example : WitnessSubpoenaContents.meetsArticle271 ⟨true, true, true, true, false⟩ = false := rfl
example : personAtHearingMayBeRequiredToTestify true = true := rfl
example : callingPartyMustSendFirstDayWitnessAdvance false true false = false := rfl
example : courtMayAwardNonattendanceCostsOrIssueWitnessWarrant false true true = false := rfl
example : detainedWitnessExaminationMustBeginWithoutDelay true = true := rfl

end QuebecLaw.CivilProcedure
