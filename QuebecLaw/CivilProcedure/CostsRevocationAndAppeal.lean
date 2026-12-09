namespace QuebecLaw.CivilProcedure

inductive Article338CorrectionGround where
  | writingCalculationOrOtherClericalError
  | obviousInadvertenceGrantingTooMuch
  | obviousInadvertenceOmittingRuling
  | other
  deriving Repr, DecidableEq

inductive Article338CorrectionRoute where
  | ownInitiative (executionNotBegun : Bool)
  | partyRequest (judgmentNotUnderAppeal : Bool)
  deriving Repr, DecidableEq

def article338CorrectionPermitted (ground : Article338CorrectionGround)
    (route : Article338CorrectionRoute) : Bool :=
  ground != .other &&
    match route with
    | .ownInitiative authorized | .partyRequest authorized => authorized

def article338CourtMaySubstitute (originalDecisionMakerLeftOfficeOrUnable : Bool) : Bool :=
  originalDecisionMakerLeftOfficeOrUnable

def article338AppealAndExecutionPeriodsRestart (correctsOperativePart : Bool) : Bool :=
  correctsOperativePart

inductive Article339Cost where
  | courtCostsAndFeesIncludingAppealBriefPreparation
  | serviceOrNotificationFeesAndExpenses
  | witnessIndemnitiesAndAllowances
  | expertFees
  | interpreterFees
  | landOrPersonalAndMovableRealRightsRegistration
  | takingAndTranscribingFiledTestimony (necessary : Bool)
  deriving Repr, DecidableEq

def article339CostCategoryCovered : Article339Cost → Bool
  | .takingAndTranscribingFiledTestimony necessary => necessary
  | _ => true

inductive Article339ExpertCost where
  | report
  | preparationOfTestimony (applicable : Bool)
  | timeTestifying
  | trialAttendance (useful : Bool)
  deriving Repr, DecidableEq

def article339ExpertCostCovered : Article339ExpertCost → Bool
  | .report | .timeTestifying => true
  | .preparationOfTestimony applicable | .trialAttendance applicable => applicable

def article339HearingCostExemptionAvailable (excessiveFinancialDifficultyPreventsEffectiveCase
    applicationOrPleadingClearlyUnfoundedFrivolousDilatoryOrAbusive : Bool) : Bool :=
  excessiveFinancialDifficultyPreventsEffectiveCase &&
    !applicationOrPleadingClearlyUnfoundedFrivolousDilatoryOrAbusive

def article339HearingCostsSuspended (exemptionRequestPending : Bool) : Bool :=
  exemptionRequestPending

def article339ExemptionDecisionAppealable : Bool :=
  false

def article339CourtMayRevisitExemption (significantFinancialChangeJustifies : Bool) : Bool :=
  significantFinancialChangeJustifies

inductive Article340Matter where
  | general
  | family
  | personalIntegrityOrStatus
  | personalCapacity
  deriving Repr, DecidableEq

inductive Article340CostAllocation where
  | owedToSuccessfulParty
  | eachPartyBearsOwn
  | applicantBears
  | personConcernedBears
  | courtDecidesOtherwise
  deriving Repr, DecidableEq

def article340CostAllocation (courtDecidesOtherwise : Bool) (matter : Article340Matter) :
    Article340CostAllocation :=
  if courtDecidesOtherwise then .courtDecidesOtherwise
  else match matter with
    | .general => .owedToSuccessfulParty
    | .family => .eachPartyBearsOwn
    | .personalIntegrityOrStatus => .applicantBears
    | .personalCapacity => .personConcernedBears

def article340CourtDeterminesRepresentationCosts
    (authorizedLawyerForChildOrIncapableAdult : Bool) : Bool :=
  authorizedLawyerForChildOrIncapableAdult

def article340JointApplicationCostsEqual (jointApplication contraryAgreement : Bool) : Bool :=
  jointApplication && !contraryAgreement

inductive Article341CostShiftGround where
  | proportionalityBreach
  | proceduralAbuse
  | preventSeriousPrejudice
  | fairApportionment
  | breachOfProceduralUndertaking
  | undueDelayInIncidentalApplicationOrDiscontinuance
  | needlessWitnessAttendance
  | refusalWithoutValidCauseOfTenderEvidenceAdmissionOrFamilyInformationSession
  | lateObjectionLeadingToExpertReportCorrectionRejectionOrNewOpinion
  | none
  deriving Repr, DecidableEq

def article341CourtMayShiftCostsToSuccessfulParty (ground : Article341CostShiftGround) : Bool :=
  ground != .none

inductive Article342Compensation where
  | lawyerProfessionalFees
  | timeSpentAndWorkByUnrepresentedParty
  deriving Repr, DecidableEq

def article342CompensationAvailable (partiesHeard substantialProceduralBreach
    consideredFairAndReasonable otherPartyRepresentedByLawyer : Bool) :
    Option Article342Compensation :=
  if partiesHeard && substantialProceduralBreach && consideredFairAndReasonable then
    if otherPartyRepresentedByLawyer then some .lawyerProfessionalFees
    else some .timeSpentAndWorkByUnrepresentedParty
  else none

def article342FamilyHistoryRequired (familyMatter : Bool) : Bool :=
  familyMatter

def article343InterestTerms (legalRate : Rate) (costsAwardJudgmentDate : Date) : Rate × Date :=
  (legalRate, costsAwardJudgmentDate)

def article343PayableToAwardRecipient (partyAwardedCosts : Bool) : Bool :=
  partyAwardedCosts

def article343DebtorsSolidarilyLiable (numberOfPartiesOrderedToPay : Nat) : Bool :=
  decide (2 ≤ numberOfPartiesOrderedToPay)

def article344BillPreparedAndNotified (basedOnTariffsInForce debtorNotified : Bool) : Bool :=
  basedOnTariffsInForce && debtorNotified

def article344OppositionTimely (daysAfterNotification : Nat) : Bool :=
  decide (daysAfterNotification ≤ 10)

inductive Article344TaxingClerk where
  | trialClerk
  | appellateClerk
  deriving Repr, DecidableEq

def article344TaxationOnOpposition (oppositionNotified onAppeal : Bool) :
    Option Article344TaxingClerk :=
  if !oppositionNotified then none
  else if onAppeal then some .appellateClerk else some .trialClerk

def article344ClerkMayRequireProofCostsIncurred (taxationPending : Bool) : Bool :=
  taxationPending

def article344MayRequestHomologation (billPrepared : Bool) : Bool :=
  billPrepared

def article344ReviewTimely (daysFromApplicableTrigger : Nat) : Bool :=
  decide (daysFromApplicableTrigger ≤ 10)

def article344BailiffReviewTimely (concernsBailiffCosts : Bool)
    (daysAfterAwareness : Nat) : Bool :=
  concernsBailiffCosts && decide (daysAfterAwareness ≤ 10)

def article344ProvisionalExecutionRulesApply (taxationOrHomologationDecision : Bool) : Bool :=
  taxationOrHomologationDecision

inductive Article345RevocationGround where
  | administrationOfJusticeWouldBeDiscredited
  | anotherPartysFraudFalseExhibitsOrDecisiveEvidencePrevented
  | reliefBeyondConclusionsOrOmission
  | noValidDefenceForProtectedPerson
  | invalidConsentOrUnauthorizedLaterDisavowedTender
  | newEvidence (probablyDifferentJudgment dueDiligence : Bool)
  | other
  deriving Repr, DecidableEq

def article345MayRevoke (partyApplied courtRenderedJudgment : Bool)
    (ground : Article345RevocationGround) : Bool :=
  partyApplied && courtRenderedJudgment &&
    match ground with
    | .newEvidence different diligent => different && diligent
    | .other => false
    | _ => true

def article346DefaultRevocationApplicationAvailable (defaultJudgment courtRenderedJudgment
    preventedFromDefendingByFraudSurpriseOrSufficientCause : Bool) : Bool :=
  defaultJudgment && courtRenderedJudgment && preventedFromDefendingByFraudSurpriseOrSufficientCause

def article346ApplicationContentsCompliant (revocationReasonsAndDefenceGroundsGiven : Bool) : Bool :=
  revocationReasonsAndDefenceGroundsGiven

inductive Article347ServiceTrigger where
  | causePreventingDefenceCeases
  | awarenessOfJudgmentEvidenceOrFact
  | postMajorityNotificationOfJudgment
  deriving Repr, DecidableEq

def article347TriggerQualifies (minorRuleApplies : Bool) (trigger : Article347ServiceTrigger) : Bool :=
  minorRuleApplies == (trigger == .postMajorityNotificationOfJudgment)

def article347ApplicationTimely (servedOnAllParties : Bool)
    (daysFromApplicableTriggerToService daysFromServiceToPresentation : Nat)
    (moreThanSixMonthsSinceJudgmentAtPresentation : Bool) : Bool :=
  servedOnAllParties && decide (daysFromApplicableTriggerToService ≤ 30) &&
    decide (daysFromServiceToPresentation ≤ 30) && !moreThanSixMonthsSinceJudgmentAtPresentation

def article348RestorationStayAndNewProtocol (reasonsFoundSufficientAtPresentation : Bool) : Bool :=
  reasonsFoundSufficientAtPresentation

def article348SimultaneousDecisionAvailable (circumstancesPermit : Bool) : Bool :=
  circumstancesPermit

def article349UncalledPersonMayApply (interestsAffected rightsPrejudiced
    personOrRepresentativeCalled : Bool) : Bool :=
  interestsAffected && rightsPrejudiced && !personOrRepresentativeCalled

def article349CommencementAndTimingCompliant (beforeCourtThatRenderedJudgment
    personalityRightsStatusOrCapacityAtIssue withinSixMonthsOfAwareness : Bool) : Bool :=
  beforeCourtThatRenderedJudgment &&
    (personalityRightsStatusOrCapacityAtIssue || withinSixMonthsOfAwareness)

def article349ServiceCompliant (servedPartiesToJudgment
    servedPersonsWhoRepresentedThem broughtWithinOneYearOfJudgment : Bool) : Bool :=
  servedPartiesToJudgment || (servedPersonsWhoRepresentedThem && broughtWithinOneYearOfJudgment)

def article350CourtStayPermitted (courtOrdered priorNotice urgent : Bool) : Bool :=
  courtOrdered && (priorNotice || urgent)

def article350ExecutingBailiffMustImmediatelyStay (notifiedOfApplicationAndOrder
    conservatoryMeasure : Bool) : Bool :=
  notifiedOfApplicationAndOrder && !conservatoryMeasure

def article351RightToAppeal (partyToFirstInstanceJudgment interest waived
    nonContentious thirdPersonNotified : Bool) : Bool :=
  (partyToFirstInstanceJudgment && interest && !waived) || (nonContentious && thirdPersonNotified)

def article352AppealInitiated (noticeFiledWithCourtOfAppeal proofOfServiceOnRespondentFiled :
    Bool) : Bool :=
  noticeFiledWithCourtOfAppeal && proofOfServiceOnRespondentFiled

structure Article353NoticeElements where
  partiesDesignated : Bool
  firstInstanceCourtJudgmentDateAndTrialDurationSpecified : Bool
  firstInstanceJudgmentCopyAttached : Bool
  lawOrFactGroundsSpecified : Bool
  conclusionsRequestedSpecified : Bool
  applicableValueSpecified : Bool
  deriving Repr

def article353NoticeCompliant (notice : Article353NoticeElements) : Bool :=
  notice.partiesDesignated && notice.firstInstanceCourtJudgmentDateAndTrialDurationSpecified &&
    notice.firstInstanceJudgmentCopyAttached && notice.lawOrFactGroundsSpecified &&
    notice.conclusionsRequestedSpecified && notice.applicableValueSpecified

inductive Article353TranscriptCertificate where
  | certifiesNoneNeeded
  | statesOfficialStenographerInstructed
  deriving Repr, DecidableEq

def article353CertificateTimely (certificate : Option Article353TranscriptCertificate)
    (daysAfterJudgment : Nat) : Bool :=
  certificate.isSome && decide (daysAfterJudgment ≤ 45)

def article354FirstInstanceNotificationCompliant (officeNotified judgeInformed : Bool) : Bool :=
  officeNotified && judgeInformed

def article354RecordTransferCompliant (appealsClerkRequested sentWithInventoryAndRegisterEntries
    concernsReleaseOrPersonalIntegrity sentWithinTwoDaysOfNotification sentWithoutDelay : Bool) :
    Bool :=
  !appealsClerkRequested ||
    (sentWithInventoryAndRegisterEntries &&
      if concernsReleaseOrPersonalIntegrity then sentWithinTwoDaysOfNotification else sentWithoutDelay)

end QuebecLaw.CivilProcedure
