import QuebecLaw.CivilProcedure.PublicProceedingsTimeAndRepresentation

namespace QuebecLaw.CivilProcedure

inductive Article514AppealedInjunction where
  | injunctionUnderAppeal
  | interlocutoryInjunctionDissolvedOnMerits (applicantAppealed : Bool)
  deriving Repr, DecidableEq

def article514RemainsInForce (injunction : Article514AppealedInjunction)
    (courtOfAppealJudgeProvisionallyStayedForCurrentTime : Bool) : Bool :=
  !courtOfAppealJudgeProvisionallyStayedForCurrentTime &&
    match injunction with
    | .injunctionUnderAppeal => true
    | .interlocutoryInjunctionDissolvedOnMerits applicantAppealed => applicantAppealed

def article514AppealJudgeMayGrantSpecifiedProvisionalStay (coveredInjunctionAppeal : Bool) :
    Bool :=
  coveredInjunctionAppeal

/-- A restorative order may direct destruction or removal of work done
contrary to the injunction for which contempt is sanctioned. -/
def article515CourtMayOrderDestructionOrRemoval
    (contemptSanctionImposedForViolatingInjunction thingDoneContraryToInjunction : Bool) :
    Bool :=
  contemptSanctionImposedForViolatingInjunction && thingDoneContraryToInjunction

inductive Article515_1ProtectiveDirection where
  | refrain
  | cease
  | performSpecifiedAct
  deriving Repr, DecidableEq

def article515_1OrderWithinProtectiveScope
    (directedToNaturalPerson toProtectAnotherNaturalPersonFearingThreatToLifeHealthOrSafety : Bool)
    (_direction : Article515_1ProtectiveDirection) : Bool :=
  directedToNaturalPerson && toProtectAnotherNaturalPersonFearingThreatToLifeHealthOrSafety

inductive Article515_1ProtectionApplicationForm where
  | briefOutlineOfAllegedFacts
  | ministerOfJusticeForm
  deriving Repr, DecidableEq

inductive Article515_1ProtectionApplicant where
  | personFearingThreat
  | otherPersonOrBody (protectedPersonsConsent courtAuthorized : Bool)
  deriving Repr, DecidableEq

def article515_1ApplicationRouteAvailable (_form : Article515_1ProtectionApplicationForm) :
    Article515_1ProtectionApplicant → Bool
  | .personFearingThreat => true
  | .otherPersonOrBody consent authorized => consent || authorized

def article515_1ApplicationDeemedUnderOath (applicationForProtectionOrder : Bool) : Bool :=
  applicationForProtectionOrder

def article515_2OrdinaryNoticeRequirementsMet
    (otherPartiesNotifiedOfApplication presentationNoticeIncluded : Bool) : Bool :=
  otherPartiesNotifiedOfApplication && presentationNoticeIncluded

def article515_2WithoutNotificationDurationPermitted (orderDurationInDays : Nat) : Bool :=
  decide (0 < orderDurationInDays ∧ orderDurationInDays ≤ 10)

/-- Applies before trial on the merits. The general protection order duration
cap and applicable court conditions are assessed separately. -/
def article515_2MayExtendOrIssueBeyondTenDaysBeforeTrial
    (applicationNotified beforeTrialOnMerits : Bool) : Bool :=
  applicationNotified && beforeTrialOnMerits

def article515_3ApplicationRequiresUrgentTrialAndDecision (applicationForProtectionOrder : Bool) :
    Bool :=
  applicationForProtectionOrder

/-- The initial five-year cap is computed as 60 calendar months from issue. -/
def article515_3DurationWithinInitialCap
    (issueDate expiryDate : Std.Time.PlainDate) : Bool :=
  compare expiryDate issueDate != .lt &&
    compare expiryDate (article83NominalLastDay issueDate (.calendarMonths 60)) != .gt

inductive Article515_3SubsequentOrderRoute where
  | renew
  | extend
  | issueAnew
  deriving Repr, DecidableEq

def article515_3SubsequentOrderRouteAvailable (_route : Article515_3SubsequentOrderRoute) : Bool :=
  true

structure Article515_4ClerkNotificationFacts where
  notifiedWithoutDelay : Bool
  notifiedParties : Bool
  notifiedOthersIdentifiedInJudgment : Bool
  notifiedPoliceAtPlaintiffsDomicile : Bool
  deriving Repr

def Article515_4ClerkNotificationFacts.requirementsMet
    (facts : Article515_4ClerkNotificationFacts) : Bool :=
  facts.notifiedWithoutDelay && facts.notifiedParties && facts.notifiedOthersIdentifiedInJudgment &&
    facts.notifiedPoliceAtPlaintiffsDomicile

def article515_4TechnologicalNotificationPermitted (notificationOfJudgmentGrantingOrder : Bool) :
    Bool :=
  notificationOfJudgmentGrantingOrder

/-- This concerns contempt provisions only. -/
def article515_4ContemptProvisionsInapplicable (disobedienceOfProtectionOrder : Bool) : Bool :=
  disobedienceOfProtectionOrder

def article515_4OrderRemainsEnforceableDespiteContestOrAppeal (courtOrderedOtherwise : Bool) :
    Bool :=
  !courtOrderedOtherwise

inductive Article516SeizureStage where
  | beforeProceeding
  | duringProceeding
  | underAppeal (trialCourtAuthorized : Bool)
  deriving Repr, DecidableEq

/-- Assumes the seizure otherwise qualifies under the applicable provisions. -/
def article516SeizurePermittedAtStage : Article516SeizureStage → Bool
  | .beforeProceeding | .duringProceeding => true
  | .underAppeal authorized => authorized

inductive Article516Custodian where
  | thirdPerson
  | personFromWhomPropertyWasSeized
  deriving Repr, DecidableEq

def article516Custody (seizorAuthorizedBailiffToLeaveWithSeizedPerson : Bool) :
    Article516Custodian :=
  if seizorAuthorizedBailiffToLeaveWithSeizedPerson then .personFromWhomPropertyWasSeized
  else .thirdPerson

def article516PostjudgmentSeizureRulesApply
    (specialRuleOfPrejudgmentSeizureDisplacesGeneralRule : Bool) : Bool :=
  !specialRuleOfPrejudgmentSeizureDisplacesGeneralRule

inductive Article517MovableSeizureGround where
  | plaintiffMayRevendicateMovable
  | entitledToPreferenceOnPrice (useJeopardizesRealizationOfPriorClaim : Bool)
  | lawPermitsSeizureToSecureExerciseOfRightsInMovable
  | other
  deriving Repr, DecidableEq

def article517SeizurePermitted (ground : Article517MovableSeizureGround)
    (technologicalMediumOrStoredDocument courtAuthorized : Bool) : Bool :=
  let qualifies := match ground with
    | .plaintiffMayRevendicateMovable | .lawPermitsSeizureToSecureExerciseOfRightsInMovable =>
      true
    | .entitledToPreferenceOnPrice jeopardized => jeopardized
    | .other => false
  qualifies && (!technologicalMediumOrStoredDocument || courtAuthorized)

def article518SeizurePermitted
    (defendantsProperty reasonToFearRecoveryJeopardizedWithoutSeizure courtAuthorized : Bool) :
    Bool :=
  defendantsProperty && reasonToFearRecoveryJeopardizedWithoutSeizure && courtAuthorized

inductive Article519SpousalProceeding where
  | nullityOfMarriageOrCivilUnion
  | separationFromBedAndBoardOrAsToProperty
  | divorce
  | dissolutionOfCivilUnion
  | paymentOfCompensatoryAllowance
  | partitionOfParentalUnionPatrimony
  deriving Repr, DecidableEq

def article519SpouseMaySeizeOwnMovables (_proceeding : Article519SpousalProceeding)
    (movablesBelongToSeizingSpouse inOtherSpousesOrThirdPersonsHands : Bool) : Bool :=
  movablesBelongToSeizingSpouse && inOtherSpousesOrThirdPersonsHands

/-- The authorized seizure secures the prospective share in the applicable
regime dissolution or partition. The court determines custody. -/
def article519SpouseMaySeizeOtherSpousesProperty (_proceeding : Article519SpousalProceeding)
    (propertyBelongsToOtherSpouse prospectiveShareUnderRegimeOrPatrimony
      courtAuthorizedSeizure : Bool) : Bool :=
  propertyBelongsToOtherSpouse && prospectiveShareUnderRegimeOrPatrimony &&
    courtAuthorizedSeizure

def article519CourtDeterminesCustody (authorizedSeizureOfOtherSpousesProperty : Bool) : Bool :=
  authorizedSeizureOfOtherSpousesProperty

inductive Article520SeizureInstructionScope where
  | allDefendantsMovables
  | specifiedMovablesOrImmovables
  deriving Repr, DecidableEq

structure Article520PrejudgmentExecutionFacts where
  noticeOfExecutionPrepared : Bool
  seizorsInstructions : Option Article520SeizureInstructionScope
  affidavitAffirmsClaimAndFactsJustifyingSeizure : Bool
  applicableInformationSourcesSpecified : Bool
  courtAuthorizationRequired : Bool
  courtAuthorizationAppearsOnAffidavit : Bool
  bailiffServedNoticeAndAffidavitOnDefendant : Bool
  deriving Repr

def Article520PrejudgmentExecutionFacts.requirementsMet (facts : Article520PrejudgmentExecutionFacts) :
    Bool :=
  facts.noticeOfExecutionPrepared && facts.seizorsInstructions.isSome &&
    facts.affidavitAffirmsClaimAndFactsJustifyingSeizure && facts.applicableInformationSourcesSpecified &&
    (!facts.courtAuthorizationRequired || facts.courtAuthorizationAppearsOnAffidavit) &&
    facts.bailiffServedNoticeAndAffidavitOnDefendant

/-- The day counts run from service of the notice of execution. -/
def article521FilingAndServiceTimelyIfRequired
    (seizedBeforeServiceOfOriginatingApplication : Bool)
    (filingAndServiceDaysFromNotice : Option (Nat × Nat)) : Bool :=
  !seizedBeforeServiceOfOriginatingApplication ||
    match filingAndServiceDaysFromNotice with
    | some (filed, served) => decide (filed ≤ 5 ∧ served ≤ 5)
    | none => false

def article522DefendantMaySeekQuashing
    (defendantAllegesInsufficientOrFalseAffidavit : Bool) (daysFromServiceOfNotice : Nat) :
    Bool :=
  defendantAllegesInsufficientOrFalseAffidavit && decide (daysFromServiceOfNotice ≤ 5)

inductive Article522QuashingDisposition where
  | quashSeizure
  | confirmSeizureWithScopeRevisionAvailable
  deriving Repr, DecidableEq

def article522QuashingDisposition (allegationsProvedInsufficientOrFalse : Bool) :
    Article522QuashingDisposition :=
  if allegationsProvedInsufficientOrFalse then .quashSeizure
  else .confirmSeizureWithScopeRevisionAvailable

inductive Article523GuaranteeKind where
  | moneyDeposit
  | guaranteeOfFinancialInstitutionDoingBusinessInQuebec
  | insuranceGuaranteeingDefendantsPerformance
  | other
  deriving Repr, DecidableEq

inductive Article523GuaranteeAmountBasis where
  | amountClaimed (amount : Nat)
  | valueOfSeizedProperty (amount : Nat)
  deriving Repr, DecidableEq

def article523GuaranteeAmount : Article523GuaranteeAmountBasis → Nat
  | .amountClaimed amount | .valueOfSeizedProperty amount => amount

/-- A sufficient guarantee can prevent removal, obtain release, or recover
the seized property. Its applicable amount basis is assessed separately. -/
def article523RecognizedGuaranteeSufficient (kind : Article523GuaranteeKind)
    (amountSufficientOnApplicableBasis : Bool) : Bool :=
  kind != .other && amountSufficientOnApplicableBasis

def article523DefendantMayReferRefusedGuaranteeToCourt (bailiffRefusedGuarantee : Bool) :
    Bool :=
  bailiffRefusedGuarantee

def article524CourtMayOrderSequestration
    (disputedProperty necessaryToPreservePartiesRights : Bool) : Bool :=
  disputedProperty && necessaryToPreservePartiesRights

inductive Article524SequestratorSelection where
  | courtDesignation
  | partiesConvenedOnSpecifiedDateToChoose
  deriving Repr, DecidableEq

def article524SelectionRequirementsMet (sequestrationOrdered : Bool)
    (selection : Option Article524SequestratorSelection) : Bool :=
  !sequestrationOrdered || selection.isSome

def article524TrialCourtMayOrderWhileAppealed (appealInitiated disputedProperty
    necessaryToPreservePartiesRights : Bool) : Bool :=
  appealInitiated && article524CourtMayOrderSequestration disputedProperty
    necessaryToPreservePartiesRights

def article525SequestratorPossessionRequirementsMet
    (oathBeforeClerk bailiffPlacedSequestratorInPossession bailiffMinutesDescribeProperty
      bailiffAndSequestratorAuthenticatedMinutes : Bool) : Bool :=
  oathBeforeClerk && bailiffPlacedSequestratorInPossession && bailiffMinutesDescribeProperty &&
    bailiffAndSequestratorAuthenticatedMinutes

def article526ConventionalObligationsApply (courtDecidedOtherwise : Bool) : Bool :=
  !courtDecidedOtherwise

def article526ClerkTaxesCostsAndRemuneration (sequestratorCostsOrRemuneration : Bool) : Bool :=
  sequestratorCostsOrRemuneration

def article526PartiesSolidarilyOweCostsAndRemuneration (courtDecidedOtherwise : Bool) :
    Bool :=
  !courtDecidedOtherwise

def article527DisputedApplicationPresentationRequirementsMet
    (presentedOnDateInAttachedPresentationNotice : Bool) (daysAfterNotification : Nat) :
    Bool :=
  presentedOnDateInAttachedPresentationNotice && decide (5 ≤ daysAfterNotification)

inductive Article528HomologableAct where
  | juridicalDecision
  | juridicalAgreement
  deriving Repr, DecidableEq

def article528HasForceOfCourtJudgment (courtHomologated : Bool) (_act : Article528HomologableAct) :
    Bool :=
  courtHomologated

def article528ReviewScopeCompliant
    (examinedLegality consideredAdvisabilityOrMerits specialProvisionEmpowersBroaderReview : Bool) :
    Bool :=
  examinedLegality && (!consideredAdvisabilityOrMerits || specialProvisionEmpowersBroaderReview)

inductive Article529ReviewConclusion where
  | declarationRuleInapplicableInvalidOrInoperative
  | evokePendingCaseOnPartysApplication (lackOrExcessOfJurisdiction seriousProceduralIrregularity : Bool)
  | reviewOrQuashCoveredJudgmentOrDecision (lackOrExcessOfJurisdiction seriousProceduralIrregularity : Bool)
  | compelQualifiedOfficeholder (legallyRequiredAct purelyPrivate : Bool)
  | dismissPersonOccupyingOrExercisingQualifiedOfficeWithoutRight
  deriving Repr, DecidableEq

/-- The statutory conclusion types are in the Superior Court. A covered
decision-maker and other independent review conditions are assessed separately. -/
def article529ConclusionAvailable : Article529ReviewConclusion → Bool
  | .declarationRuleInapplicableInvalidOrInoperative |
    .dismissPersonOccupyingOrExercisingQualifiedOfficeWithoutRight => true
  | .evokePendingCaseOnPartysApplication deficiency irregularity |
    .reviewOrQuashCoveredJudgmentOrDecision deficiency irregularity => deficiency || irregularity
  | .compelQualifiedOfficeholder duty privateAct => duty && !privateAct

def article529ReviewRequirementsMet
    (lackOrExcessOfJurisdiction challengedJudgmentOrDecisionAppealableOrContestable
      servedWithinReasonableTimeAfterUnderlyingActOrFact : Bool) : Bool :=
  servedWithinReasonableTimeAfterUnderlyingActOrFact &&
    (lackOrExcessOfJurisdiction || !challengedJudgmentOrDecisionAppealableOrContestable)

end QuebecLaw.CivilProcedure
