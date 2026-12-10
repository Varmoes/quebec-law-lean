import Std.Internal.Rat

namespace QuebecLaw.Securities.DisclosureDefencesAndDamages
open Std.Internal (Rat mkRat)

/-- Section 225.14 assigns an additional burden to the plaintiff for other defendants. -/
def additionalDisclosureBurdenMet (issuerFundManagerOrTheirOfficer
    knewChangeAndMaterialityAtDeadline deliberatelyAvoidedKnowledgeByDeadline
    grossFaultInTimelyDisclosureFailure : Prop) : Prop :=
  issuerFundManagerOrTheirOfficer ∨ knewChangeAndMaterialityAtDeadline ∨
    deliberatelyAvoidedKnowledgeByDeadline ∨ grossFaultInTimelyDisclosureFailure

inductive Circumstance where
  | issuerNature | defendantKnowledgeExperienceAndFunction | officeAsOfficer
  | otherIssuerRelationshipAsDirector | disclosureSystemAndReasonableReliance
  | reasonableRelianceOnInformedPersonnelAndOthers | statutoryDisclosurePeriod
  | applicableExpertStandards | knowledgeOfContentAndDissemination
  | roleInMakingReleaseOrVerification | roleInDecisionNotToDisclose

/-- Sections 225.15 and 225.18 require all relevant circumstances, including
applicable listed factors. -/
def circumstancesConsidered (relevant considered : Circumstance → Prop)
    (otherRelevantCircumstancesConsidered : Prop) : Prop :=
  (∀ factor, relevant factor → considered factor) ∧ otherRelevantCircumstancesConsidered

def mayCombineDisclosureClaims (commonSubjectMatterOrContentOfMisrepresentations
    commonSubjectMatterOfTimelyDisclosureFailures : Prop) : Prop :=
  commonSubjectMatterOrContentOfMisrepresentations ∨
    commonSubjectMatterOfTimelyDisclosureFailures

def knowledgeOrInvestigationDefence (plaintiffKnewAtTransaction
    defendantConductedOrCausedReasonableInvestigation
    noReasonableGroundsToExpectMisrepresentationOrFailure : Prop) : Prop :=
  plaintiffKnewAtTransaction ∨
    (defendantConductedOrCausedReasonableInvestigation ∧
      noReasonableGroundsToExpectMisrepresentationOrFailure)

def thirdPartySourceDefence (qualifyingUncorrectedThirdPartyFiling referenceIdentifiedSource
    noKnowledgeOrReasonableGroundsAtReleaseOrStatement : Prop) : Prop :=
  qualifyingUncorrectedThirdPartyFiling ∧ referenceIdentifiedSource ∧
    noKnowledgeOrReasonableGroundsAtReleaseOrStatement

def notificationDefence (defendantIsIssuer withoutKnowledgeOrConsent
    promptlyNotifiedBoardAfterAwarenessBeforeCorrectionOrDisclosure
    issuerCorrectedOrDisclosedWithinTwoWorkingDays notificationProhibited
    promptlyNotifiedAuthorityInWriting : Prop) : Prop :=
  ¬ defendantIsIssuer ∧ withoutKnowledgeOrConsent ∧
    promptlyNotifiedBoardAfterAwarenessBeforeCorrectionOrDisclosure ∧
    (issuerCorrectedOrDisclosedWithinTwoWorkingDays ∨ notificationProhibited ∨
      promptlyNotifiedAuthorityInWriting)

def apparentAuthorityDefence (defendantIsSpeaker
    noActualOrReasonablyExpectedAwarenessBeforeTransaction speakerHadOnlyApparentAuthority :
    Prop) : Prop :=
  ¬ defendantIsSpeaker ∧ noActualOrReasonablyExpectedAwarenessBeforeTransaction ∧
    speakerHadOnlyApparentAuthority

def forwardLookingDefence (requiredFinancialStatementOrIPO
    proximateRequiredWarningsAndAssumptions reasonableBasis : Prop) : Prop :=
  ¬ requiredFinancialStatementOrIPO ∧ proximateRequiredWarningsAndAssumptions ∧ reasonableBasis

def oralWarningDeemedSufficient (warnedOfForwardLookingInformation warnedOfMaterialDifference
    statedMaterialFactorsOrAssumptionsUsed identifiedAccessibleDocumentOfFurtherDetails :
    Prop) : Prop :=
  warnedOfForwardLookingInformation ∧ warnedOfMaterialDifference ∧
    statedMaterialFactorsOrAssumptionsUsed ∧ identifiedAccessibleDocumentOfFurtherDetails

def documentDeemedAccessible (filedWithAuthority otherwiseGenerallyDisclosed : Prop) : Prop :=
  filedWithAuthority ∨ otherwiseGenerallyDisclosed

def relianceOnExpertDefence (defendantIsExpert writtenConsentStillEffective
    noKnowledgeOrReasonableGrounds fairlyRepresentedExpertMaterial : Prop) : Prop :=
  ¬ defendantIsExpert ∧ writtenConsentStillEffective ∧ noKnowledgeOrReasonableGrounds ∧
    fairlyRepresentedExpertMaterial

def expertWithdrawalDefence (defendantIsExpert writtenConsentWithdrawnInWritingBeforeRelease :
    Prop) : Prop :=
  defendantIsExpert ∧ writtenConsentWithdrawnInWritingBeforeRelease

def releaseWithoutKnowledgeDefence (documentFilingRequired
    noKnowledgeOrReasonableGroundsToBelieveReleaseAtReleaseTime : Prop) : Prop :=
  ¬ documentFilingRequired ∧ noKnowledgeOrReasonableGroundsToBelieveReleaseAtReleaseTime

def confidentialFilingDefence (lawfulConfidentialFilingOnReasonableBasis
    stillMaterialAndBasisEnded promptlyPublicizedAtEnd noMisleadingReleaseOrStatement
    becamePublicOtherwise promptlyDisclosedAccordingToLaw : Prop) : Prop :=
  lawfulConfidentialFilingOnReasonableBasis ∧
    (stillMaterialAndBasisEnded → promptlyPublicizedAtEnd) ∧ noMisleadingReleaseOrStatement ∧
    (becamePublicOtherwise → promptlyDisclosedAccordingToLaw)

inductive DamageTiming where
  | noReversal | reversalByEndOfTenthTradingDay | laterReversal

/-- Common timing branches in sections 225.28 and 225.29. The two differences
are supplied on their respective statutory price, commission and hedging bases. -/
def assessDamages (timing : DamageTiming) (quantity : Nat)
    (perSecurityReferenceDifference reversalDifference : Rat) : Rat :=
  let marketMeasure := (mkRat (Int.ofNat quantity) 1) * perSecurityReferenceDifference
  match timing with
  | .noReversal => marketMeasure
  | .reversalByEndOfTenthTradingDay => reversalDifference
  | .laterReversal => if marketMeasure ≤ reversalDifference then marketMeasure else reversalDifference

def acquisitionDamages (timing : DamageTiming) (quantity : Nat)
    (averagePaidIncludingCommissions referencePrice adjustedSaleDifference : Rat) : Rat :=
  assessDamages timing quantity (averagePaidIncludingCommissions - referencePrice)
    adjustedSaleDifference

def dispositionDamages (timing : DamageTiming) (quantity : Nat)
    (referencePrice averageReceivedNetOfCommissions adjustedRepurchaseDifference : Rat) :
    Rat :=
  assessDamages timing quantity (referencePrice - averageReceivedNetOfCommissions)
    adjustedRepurchaseDifference

def removeProvenUnrelatedLoss (assessed provenUnrelatedAmount : Rat) : Rat :=
  assessed - provenUnrelatedAmount

def proportionalAward (assessed responsibilityFraction : Rat) : Rat :=
  assessed * responsibilityFraction

def wholeAwardPermitted (issuer knowingAuthorizationPermissionOrAcquiescence : Prop) :
    Prop :=
  ¬ issuer ∧ knowingAuthorizationPermissionOrAcquiescence

def solidaryWholeAwardApplies (numberDeterminedResponsibleForWholeAmount : Nat) : Prop :=
  2 ≤ numberDeterminedResponsibleForWholeAmount

def influentialPersonCapacityLiabilityPossible (liableAsIssuerDirectorOrOfficer : Prop) :
    Prop :=
  ¬ liableAsIssuerDirectorOrOfficer

inductive CapBasis where
  | issuerOrNonnaturalInfluentialPerson (marketCapitalization : Rat)
  | naturalNonexpert (statutoryTotalCompensation : Rat)
  | expert (statutoryRevenue : Rat)

def statutoryMaximum : CapBasis → Rat
  | .issuerOrNonnaturalInfluentialPerson cap => if cap / 20 ≤ 1000000 then 1000000 else cap / 20
  | .naturalNonexpert compensation => if compensation / 2 ≤ 25000 then 25000 else compensation / 2
  | .expert revenue => if revenue ≤ 1000000 then 1000000 else revenue

def damagesWithCap (basis : CapBasis) (assessed finalJudgmentAmounts settlementsPaid : Rat) :
    Rat :=
  let adjustedCap := statutoryMaximum basis - finalJudgmentAmounts - settlementsPaid
  if assessed ≤ adjustedCap then assessed else adjustedCap

inductive ProhibitedTransaction where
  | section187 | section189 | section189_1 | section190

def transactionInjuryLiability (_ : ProhibitedTransaction)
    (carriedOutInContravention injuryToOtherParty : Prop) : Prop :=
  carriedOutInContravention ∧ injuryToOtherParty

def disclosureInjuryLiability (contravenes188Or189 thirdPartyInjuryFromTransactionWithUser :
    Prop) : Prop :=
  contravenes188Or189 ∧ thirdPartyInjuryFromTransactionWithUser

inductive DisgorgementBeneficiary where
  | issuer | fundOrManagedPortfolioClient
  deriving DecidableEq

def disgorgementBeneficiary : ProhibitedTransaction → DisgorgementBeneficiary
  | .section190 => .fundOrManagedPortfolioClient
  | _ => .issuer

def disgorgementRequired (usedPrivilegedInformationInProhibitedTransaction
    harmAlreadyRepaired : Prop) : Prop :=
  usedPrivilegedInformationInProhibitedTransaction ∧ harmAlreadyRepaired

def holderMayExerciseDisgorgementAction (courtAuthorizes servedIssuerOrFund
    holderAtTransaction holderAtApplication actsForBeneficiaries : Prop) : Prop :=
  courtAuthorizes ∧ servedIssuerOrFund ∧ (holderAtTransaction ∨ holderAtApplication) ∧
    actsForBeneficiaries

end QuebecLaw.Securities.DisclosureDefencesAndDamages
