namespace QuebecLaw.Property

structure CoownershipVoteTotals where
  approvingOwners : Nat
  allOwners : Nat
  approvingVotes : Nat
  allAvailableVotes : Nat

/-- Both thresholds use the full applicable electorate, not the attendees. -/
def qualifiedCoownershipMajority (totals : CoownershipVoteTotals) : Bool :=
  decide (0 < totals.allOwners ∧ totals.approvingOwners ≤ totals.allOwners ∧
    0 < totals.allAvailableVotes ∧ totals.approvingVotes ≤ totals.allAvailableVotes ∧
    3 * totals.allOwners ≤ 4 * totals.approvingOwners ∧
    9 * totals.allAvailableVotes ≤ 10 * totals.approvingVotes)

inductive SpecialCoownershipDecision where
  | changeDestination
  | alienateCommonPortionsNecessaryToDestination
  | allowPeriodicSuccessiveEnjoymentOfFraction

def article1098DecisionApproved (_decision : SpecialCoownershipDecision)
    (totals : CoownershipVoteTotals) : Bool :=
  qualifiedCoownershipMajority totals

/-- The reduction is the votes legally lost by the co-owner or developer. -/
def article1099AdjustedVoteTotal (originalTotal votesLost : Nat) : Option Nat :=
  if votesLost ≤ originalTotal then some (originalTotal - votesLost) else none

structure PrivateBoundaryAlteration where
  contiguousPortions : Bool
  hypothecaryCreditorsConsent : Bool
  syndicateConsents : Bool
  relativeGroupValueUnchanged : Bool
  groupVotingRightsUnchanged : Bool

def article1100AlterationWithoutGeneralMeeting (facts : PrivateBoundaryAlteration) : Bool :=
  facts.contiguousPortions && facts.hypothecaryCreditorsConsent && facts.syndicateConsents &&
    facts.relativeGroupValueUnchanged && facts.groupVotingRightsUnchanged

def article1100AmendmentRequirements
    (syndicateAmendedDeclarationAndCadastralPlan costsBorneByAffectedOwners
      creditorOwnerAndSyndicateConsentsAccompanyAmendment : Bool) : Bool :=
  syndicateAmendedDeclarationAndCadastralPlan && costsBorneByAffectedOwners &&
    creditorOwnerAndSyndicateConsentsAccompanyAmendment

def article1101StipulationDeemedUnwritten (declarationStipulationChangesChapterVoteCount : Bool) :
    Bool :=
  declarationStipulationChangesChapterVoteCount

def article1102DecisionWithoutEffect
    (syndicateDecisionContraryToDeclaration imposesChangeOfFractionValue
      imposesChangeOfPrivatePortionDestination : Bool) : Bool :=
  syndicateDecisionContraryToDeclaration &&
    (imposesChangeOfFractionValue || imposesChangeOfPrivatePortionDestination)

inductive CoownershipMeetingRecord where
  | minutes
  | writtenResolution

def article1102_1RecordSentOnTime (_record : CoownershipMeetingRecord)
    (sentByBoardToCoowners : Bool) (daysSinceMeetingOrResolution : Nat) : Bool :=
  sentByBoardToCoowners && decide (daysSinceMeetingOrResolution ≤ 30)

inductive GeneralMeetingChallengeGround where
  | bias
  | intentToInjure
  | disregardOfRights
  | voteCountingError

def article1103ChallengeAvailable (applicantIsCoowner : Bool)
    (_ground : GeneralMeetingChallengeGround) (daysSinceMeeting : Nat) : Bool :=
  applicantIsCoowner && decide (daysSinceMeeting ≤ 90)

def article1103ExceptionalAmendmentAvailable (challengeAvailable exceptionalCase : Bool) : Bool :=
  challengeAvailable && exceptionalCase

def article1103DamagesMayBeOrdered (actionFutileOrVexatious : Bool) : Bool :=
  actionFutileOrVexatious

def article1103_1CourtOrderAvailable
    (applicantIsCoowner coownersCannotActByRequiredMajorityOrProportion
      impedimentOrSystematicOppositionCausedInability : Bool) : Bool :=
  applicantIsCoowner && coownersCannotActByRequiredMajorityOrProportion &&
    impedimentOrSystematicOppositionCausedInability

def article1104BoardCallTimely (developerLostVotingMajority meetingCalledToAppointNewBoard : Bool)
    (daysSinceMajorityLost : Nat) : Bool :=
  developerLostVotingMajority && meetingCalledToAppointNewBoard &&
    decide (daysSinceMajorityLost ≤ 90)

def article1104CoownerMayCall
    (developerLostVotingMajority applicantIsCoowner noBoardCallWithin90Days : Bool)
    (daysSinceMajorityLost : Nat) : Bool :=
  developerLostVotingMajority && applicantIsCoowner && noBoardCallWithin90Days &&
    decide (90 < daysSinceMajorityLost)

def article1105SpecialMeetingReportsComplete
    (boardAccount financialStatements accountantsComments knownIrregularitiesDisclosed : Bool) :
    Bool :=
  boardAccount && financialStatements && accountantsComments && knownIrregularitiesDisclosed

def article1105AuditRequired (requestedByCoowners : Bool) (requestVotes totalVotes : Nat) : Bool :=
  requestedByCoowners &&
    decide (0 < totalVotes ∧ requestVotes ≤ totalVotes ∧ 2 * totalVotes ≤ 5 * requestVotes)

def article1106AccountantMayAccess
    (isAccountant documentIsCoownershipBookAccountOrVoucher : Bool) : Bool :=
  isAccountant && documentIsCoownershipBookAccountOrVoucher

def article1106AccountantMayRequireInformation
    (sourceIsDeveloperOrDirector accountantConsidersNeededForDuties : Bool) : Bool :=
  sourceIsDeveloperOrDirector && accountantConsidersNeededForDuties

structure DeveloperTurnoverDocuments where
  maintenanceLogAndContingencyFundStudy : Bool
  immovableNewOrRenovatedByDeveloper : Bool
  plansAndSpecificationsShowingAnySubstantialChanges : Bool
  availableOtherPlansAndSpecifications : Bool
  availableLocationCertificates : Bool
  privatePortionDescriptionUnderArticle1070 : Bool
  otherPrescribedDocumentsAndInformation : Bool

def article1106_1DeliverySatisfiesRequirements
    (deliveredToSyndicate : Bool) (daysAfterSpecialMeeting : Nat)
    (facts : DeveloperTurnoverDocuments) : Bool :=
  deliveredToSyndicate && decide (daysAfterSpecialMeeting ≤ 30) &&
    facts.maintenanceLogAndContingencyFundStudy &&
    (!facts.immovableNewOrRenovatedByDeveloper ||
      facts.plansAndSpecificationsShowingAnySubstantialChanges) &&
    facts.availableOtherPlansAndSpecifications && facts.availableLocationCertificates &&
    facts.privatePortionDescriptionUnderArticle1070 && facts.otherPrescribedDocumentsAndInformation

def article1106_1DeveloperLiable
    (failedToProvideRequiredMaterial resultingInjury : Bool) : Bool :=
  failedToProvideRequiredMaterial && resultingInjury

def article1107NewBoardMayTerminateWithoutPenalty
    (byNewBoard syndicateContractPredatesElection maintenanceOrOtherServiceContract
      termExceedsOneYear : Bool) (daysAfterElection : Nat) : Bool :=
  byNewBoard && syndicateContractPredatesElection && maintenanceOrOtherServiceContract &&
    termExceedsOneYear && decide (daysAfterElection ≤ 60)

def article1108TerminationDecisionRequirements (totals : CoownershipVoteTotals)
    (recordedInWriting signedBySyndicate signedByHypothecHolders
      registeredUnderCommonAndPrivatePortionNumbers : Bool) : Bool :=
  qualifiedCoownershipMajority totals && recordedInWriting && signedBySyndicate &&
    signedByHypothecHolders && registeredUnderCommonAndPrivatePortionNumbers

def article1109LegalPersonLiquidationRulesApply (syndicateBeingLiquidated : Bool) : Bool :=
  syndicateBeingLiquidated

inductive SyndicateLiquidationObject where
  | syndicateProperty
  | immovable
  | coownersRightsInImmovable
  | coownersObligationsInImmovable

def article1109LiquidatorSeized (_object : SyndicateLiquidationObject)
    (syndicateBeingLiquidated : Bool) : Bool :=
  syndicateBeingLiquidated

inductive SuperficiesOrigin where
  | divisionOfOwnershipSubject
  | transferOfRightOfAccession
  | renunciationOfBenefitOfAccession
  deriving DecidableEq

def article1110OriginRecognized (_origin : SuperficiesOrigin) : Bool := true

def article1111AgreementGovernsSubsoilUse (agreementExists : Bool) : Bool :=
  agreementExists

def article1111NecessaryServitudeApplies
    (noAgreement necessaryForUse useRightContinues : Bool) : Bool :=
  noAgreement && necessaryForUse && useRightContinues

def article1112PartyBearsCharge (chargeEncumbersSubjectOfThatPartysOwnership : Bool) : Bool :=
  chargeEncumbersSubjectOfThatPartysOwnership

inductive SuperficiesDuration where
  | perpetual
  | termFixedByAgreement

def article1113DurationRecognized (_duration : SuperficiesDuration) : Bool := true

def article1114SuperficiesTerminated
    (interestsUnitedInPerson thirdPartyRightsPreventTermination
      resolutiveConditionFulfilled termExpired : Bool) : Bool :=
  (interestsUnitedInPerson && !thirdPartyRightsPreventTermination) ||
    resolutiveConditionFulfilled || termExpired

def article1115TotalLossTerminates (origin : SuperficiesOrigin) (improvementsTotallyLost : Bool) :
    Bool :=
  decide (origin = .divisionOfOwnershipSubject) && improvementsTotallyLost

inductive SuperficiesExpropriatedObject where
  | improvements
  | subsoil

def article1115ExpropriationTerminates (_object : SuperficiesExpropriatedObject) : Bool :=
  false

def article1116SubsoilOwnerAcquiresByAccession (superficiesEnded paidImprovementValue : Bool) :
    Bool :=
  superficiesEnded && paidImprovementValue

def article1116SuperficiaryMayElect (superficiesEnded : Bool)
    (improvementValue subsoilValue : Nat) : Bool :=
  superficiesEnded && decide (subsoilValue ≤ improvementValue)

def article1116SuperficiaryAcquiresSubsoil (entitled electedPurchase paidSubsoilValue : Bool) :
    Bool :=
  entitled && electedPurchase && paidSubsoilValue

def article1116RemovalAlternativeSatisfied
    (entitled electedRemoval removedOwnImprovementsAtOwnExpense restoredSubsoil : Bool) : Bool :=
  entitled && electedRemoval && removedOwnImprovementsAtOwnExpense && restoredSubsoil

def article1117SubsoilOwnerRetainsImprovements (superficiesEnded : Bool)
    (exerciseDayAfterEnd : Option Nat) (daysSinceEnd : Nat) : Bool :=
  superficiesEnded && decide (90 < daysSinceEnd) &&
    match exerciseDayAfterEnd with
    | none => true
    | some day => decide (90 < day)

def article1118CourtMaySetAcquisitionTerms
    (disagreementOnPriceOrOtherAcquisitionTerms : Bool) : Bool :=
  disagreementOnPriceOrOtherAcquisitionTerms

def article1118JudgmentHasEffectOfTitle (judgmentFixesAcquisitionPriceAndTerms : Bool) : Bool :=
  judgmentFixesAcquisitionPriceAndTerms

def article1118CourtMaySetRemovalTerms (disagreementOnTermsOfRemoval : Bool) : Bool :=
  disagreementOnTermsOfRemoval

end QuebecLaw.Property
