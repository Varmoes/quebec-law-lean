namespace QuebecLaw.CivilProcedure

/-- Articles 256–257. Earlier discovery leaves examination and admissibility issues open. -/
def preservedDiscoveryMaterialMayBeUsed (proceedingIsOneAnticipatedByDiscovery : Bool) : Bool :=
  proceedingIsOneAnticipatedByDiscovery

def priorDiscoveryBarsReexaminationOrObjections : Bool := false

inductive PretrialPreservationTarget where
  | witness (absenceDeathOrIncapacityFeared : Bool)
  | property (mayBeLost conditionMayAffectDispute : Bool)

/-- Article 257. Parties agree on time and place and, for an inspection, any
    arrangements not already fixed by the court. -/
def partyMayPreserveEvidenceBeforeTrial
    (target : PretrialPreservationTarget) (beforeTrial courtAuthorized : Bool) : Bool :=
  beforeTrial && courtAuthorized && match target with
    | .witness feared => feared
    | .property risk relevant => risk && relevant

def preservationCostsFormPartOfLegalCosts (evidenceFiledInRecord : Bool) : Bool :=
  evidenceFiledInRecord

/-- Article 258. The authentic act must be intended for trial or already filed. -/
def partyMayChallengeAuthenticActAsForgery
    (qualifyingAuthenticAct beforeJudgment evidenceClosed noEarlierKnowledgeShown : Bool) :
    Bool :=
  qualifyingAuthenticAct && beforeJudgment && (!evidenceClosed || noEarlierKnowledgeShown)

inductive ForgeryNoticeOutcome where
  | awaitResponse
  | excludeOrRemoveAct
  | presentApplicationToCourt
  deriving DecidableEq

/-- Article 259. Evaluate the other parties' responses to a duly notified notice. -/
def forgeryNoticeOutcome
    (intentToUseDeclared refusalToUseDeclared responsePeriodExpired : Bool) : ForgeryNoticeOutcome :=
  if intentToUseDeclared then .presentApplicationToCourt
  else if refusalToUseDeclared || responsePeriodExpired then .excludeOrRemoveAct
  else .awaitResponse

def forgeryGroundsAffidavitMeetsArticle259
    (statesGrounds notifiedAllParties notifiedPublicOfficerHoldingOriginal : Bool) : Bool :=
  statesGrounds && notifiedAllParties && notifiedPublicOfficerHoldingOriginal

inductive ForgeryFilingOrder where
  | original
  | authenticCopy
  deriving DecidableEq

/-- Article 260. The filing order is discretionary, on request. -/
def requestedForgeryFilingOrder
    (originalNotInRecord custodianCannotSurrenderOriginal courtConsidersOriginalEssential : Bool) :
    Option ForgeryFilingOrder :=
  if !originalNotInRecord then none
  else if custodianCannotSurrenderOriginal && !courtConsidersOriginalEssential then
    some .authenticCopy
  else some .original

/-- Article 261. The certificate is issued by a covered officer or authorized notifier. -/
def partyMayChallengeNotificationCertificate
    (coveredCertificate allegedFalseOrInaccurate : Bool) : Bool :=
  coveredCertificate && allegedFalseOrInaccurate

def notificationCertificateCorrectionPermitted
    (courtAuthorized partiesConsentToOfficerCorrection beforeDecision : Bool) : Bool :=
  courtAuthorized || (partiesConsentToOfficerCorrection && beforeDecision)

inductive DocumentChallengeGround where
  | validityFormalitiesMissing
  | disowned
  | originDisputed
  | integrityDisputed

/-- Article 262. The precise setting-down boundary is supplied as a legal finding. -/
def documentChallengeMeetsArticle262
    (ground : DocumentChallengeGround)
    (withinSettingDownDeadline affidavitMakesOriginOrIntegrityClaimProbable : Bool) : Bool :=
  withinSettingDownDeadline && match ground with
    | .originDisputed | .integrityDisputed => affidavitMakesOriginOrIntegrityClaimProbable
    | _ => true

/-- Article 263. The party relying on the instrument must prove semi-authentic character. -/
def proponentMustProveDocumentSemiAuthentic
    (contestedSemiAuthenticAct onlyCopyFiled : Bool) : Bool :=
  contestedSemiAuthenticAct && onlyCopyFiled

inductive SemiAuthenticFilingOrder where
  | originalAgainstCertifiedCopy
  | certifiedCopy
  deriving DecidableEq

def semiAuthenticActFilingOrder (custodianCanSurrenderOriginal : Bool) : SemiAuthenticFilingOrder :=
  if custodianCanSurrenderOriginal then .originalAgainstCertifiedCopy else .certifiedCopy

/-- Article 264. For undisclosed evidence the notice must provide a representation
    or access particulars if representation is unavailable. -/
def formalAdmissionNoticeMeetsArticle264
    (alreadyDisclosed suitableRepresentationAttached unavailableRepresentationAndAccessDetails :
      Bool) (daysBeforeTrial : Nat) : Bool :=
  decide (30 ≤ daysBeforeTrial) &&
    (alreadyDisclosed || suitableRepresentationAttached || unavailableRepresentationAndAccessDetails)

def answerToAdmissionNoticeTimely
    (reasonedAffidavitAdmitsOrDenies notifiedRequestingParty : Bool) (daysAfterNotice : Nat) :
    Bool :=
  reasonedAffidavitAdmitsOrDenies && notifiedRequestingParty && decide (daysAfterNotice ≤ 10)

def silenceDeemsOriginAndIntegrityAdmitted
    (validNotice responsePeriodExpired noResponse : Bool) : Bool :=
  validNotice && responsePeriodExpired && noResponse

def silenceDeemsContentsTrue : Bool := false

inductive OrdinaryTrialStep where
  | burdenedPartyEvidence
  | otherPartyEvidence
  | rebuttalEvidence
  | burdenedPartyArgument
  | otherPartyArgument
  | reply
  | responseToNewPointOfLaw
  deriving DecidableEq

/-- Article 265. Rebuttal, reply and response are included only as applicable. -/
def ordinaryTrialSequence : List OrdinaryTrialStep :=
  [.burdenedPartyEvidence, .otherPartyEvidence, .rebuttalEvidence, .burdenedPartyArgument,
   .otherPartyArgument, .reply, .responseToNewPointOfLaw]

def additionalTrialAddressPermitted (courtGrantedLeave : Bool) : Bool := courtGrantedLeave

def courtMayAdjournTrialAsCircumstancesRequire (circumstancesRequire : Bool) : Bool :=
  circumstancesRequire

/-- Article 266. The court may adjourn for a necessary witness following diligent efforts. -/
def absentWitnessMayJustifyTrialAdjournment
    (partyProvedDiligence witnessNecessary absenceNotContrived : Bool) : Bool :=
  partyProvedDiligence && witnessNecessary && absenceNotContrived

def absentWitnessAdjournmentMayBeAvoided
    (opponentConsentsToSwornAccount opponentAdmitsFactsOrExpectedTestimony : Bool) : Bool :=
  opponentConsentsToSwornAccount && opponentAdmitsFactsOrExpectedTestimony

/-- Article 267. The court may instead ask a bailiff to ascertain the state of premises or things. -/
def courtMayDirectPremisesOrThingsInspection
    (evidenceStage appropriateToVerifyDisputedFacts : Bool) : Bool :=
  evidenceStage && appropriateToVerifyDisputedFacts

/-- Article 268. The court may set conditions when authorizing a remedy. -/
def courtMaySignalAndAuthorizeRemedyOfDeficiency
    (beforeJudgment deficiencyInProofOrProcedure : Bool) : Bool :=
  beforeJudgment && deficiencyInProofOrProcedure

inductive WitnessSubpoenaIssuer where
  | judge
  | clerk (actingAtPartysRequest : Bool)
  | lawyer
  | other

/-- Article 269. Ordinary period computed by days. A shortened period has a
    separate floor measured in hours from notification to appearance. -/
def witnessSubpoenaNotificationMeetsArticle269
    (issuer : WitnessSubpoenaIssuer) (daysBeforeAppearance hoursBeforeAppearance : Nat)
    (urgent judgeOrClerkShortened shorteningRecordedOnSubpoena : Bool) : Bool :=
  let authorized := match issuer with
    | .judge | .lawyer => true
    | .clerk requested => requested
    | .other => false
  authorized && (decide (10 ≤ daysBeforeAppearance) ||
    (urgent && judgeOrClerkShortened && shorteningRecordedOnSubpoena &&
      decide (24 ≤ hoursBeforeAppearance)))

def confinedWitnessCalledByValidOrder
    (issuedByJudgeOrClerk addressedToSeniorInstitutionalOfficerOrJailer : Bool) : Bool :=
  issuedByJudgeOrClerk && addressedToSeniorInstitutionalOfficerOrJailer

inductive WitnessPurpose where
  | personalKnowledge
  | expertOpinion
  | produceEvidence
  | notaryOrSurveyorSolelyProducingAuthenticMinuteCopy (forgeryAlleged : Bool)
  | bailiffFactsOrAdmissionsLearnedInNotification

/-- Article 270. -/
def witnessMayBeCalledForPurpose : WitnessPurpose → Bool
  | .notaryOrSurveyorSolelyProducingAuthenticMinuteCopy alleged => alleged
  | .bailiffFactsOrAdmissionsLearnedInNotification => false
  | _ => true

structure WitnessSubpoenaContents where
  statesNatureOfApplication : Bool
  specifiesTimeAndPlace : Bool
  mentionsRightToRequestAdvance : Bool
  compliesWithMinisterialModel : Bool
  explainsRoleRightsDutiesAndNonattendanceConsequences : Bool

/-- Article 271. -/
def WitnessSubpoenaContents.meetsArticle271 (facts : WitnessSubpoenaContents) : Bool :=
  facts.statesNatureOfApplication && facts.specifiesTimeAndPlace &&
    facts.mentionsRightToRequestAdvance && facts.compliesWithMinisterialModel &&
    facts.explainsRoleRightsDutiesAndNonattendanceConsequences

/-- Article 272. A person present cannot refuse to answer merely for lack of an advance. -/
def personAtHearingMayBeRequiredToTestify (presentAtHearing : Bool) : Bool := presentAtHearing

def lackOfExpenseAdvanceExcusesRefusalToAnswer : Bool := false

/-- Article 273. Applies per prescribed first-day indemnity or allowance item. -/
def callingPartyMustSendFirstDayWitnessAdvance
    (witnessIsAnotherParty coveredDirectly otherwiseCompensated : Bool) : Bool :=
  !witnessIsAnotherParty && !coveredDirectly && !otherwiseCompensated

/-- Article 274. Costs and a bailiff-executed warrant are discretionary.
    A detained witness's examination must begin without delay. -/
def calledWitnessSubjectToCompulsion (properlyCalled receivedPrescribedAdvance : Bool) : Bool :=
  properlyCalled && receivedPrescribedAdvance

def courtMayAwardNonattendanceCostsOrIssueWitnessWarrant
    (subjectToCompulsion failedToAttend courtConsidersTestimonyUseful : Bool) : Bool :=
  subjectToCompulsion && failedToAttend && courtConsidersTestimonyUseful

def witnessDetentionMayContinueUnderWarrant
    (warrantInForce hasTestified releasedOnCourtTerms : Bool) : Bool :=
  warrantInForce && !hasTestified && !releasedOnCourtTerms

def detainedWitnessExaminationMustBeginWithoutDelay (detainedUnderWarrant : Bool) : Bool :=
  detainedUnderWarrant

end QuebecLaw.CivilProcedure
