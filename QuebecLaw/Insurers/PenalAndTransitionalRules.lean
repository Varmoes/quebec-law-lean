namespace QuebecLaw.Insurers.PenalAndTransitionalRules

def directorOrOfficerFineBoundsCAD (naturalMinimum naturalMaximum : Nat) : Nat × Nat :=
  (2 * naturalMinimum, 2 * naturalMaximum)

def continuingOffenceCount (days : Nat) : Nat := days

def helperOrInducerLiable (offenceCommitted helpedOrInduced : Prop) : Prop :=
  offenceCommitted ∧ helpedOrInduced

def principalPresumedLiable (agentMandataryOrEmployeeCommittedOffence
    dueDiligenceEstablished : Prop) : Prop :=
  agentMandataryOrEmployeeCommittedOffence ∧ ¬ dueDiligenceEstablished

def directorPresumedLiable (director groupOrCoveredAgentCommittedOffence
    dueDiligenceEstablished : Prop) : Prop :=
  director ∧ groupOrCoveredAgentCommittedOffence ∧ ¬ dueDiligenceEstablished

def partnerPresumedDirector (partner specialPartner proofOfAlternativeManager : Prop) : Prop :=
  partner ∧ ¬ specialPartner ∧ ¬ proofOfAlternativeManager

inductive AggravatingFactor where
  | intentionalNegligentOrReckless | foreseeableOrWarningsIgnored
  | attemptedConcealmentOrFailureToTryToMitigate | intendedFinancialAdvantage
  | failedToTakeReasonablePreventiveOrMitigatingSteps

def reasonsRequired (aggravationPresent minimumFineImposed : Prop) : Prop :=
  aggravationPresent ∧ minimumFineImposed

def additionalFinePermitted (benefitCAD additionalFineCAD : Nat)
    (prosecutorAppliedWithStatement : Prop) : Prop :=
  prosecutorAppliedWithStatement ∧ additionalFineCAD ≤ benefitCAD

def inabilityToPayMayBeConsidered (higherFineOrPaymentTime assetsAndLiabilitiesProved : Prop) : Prop :=
  higherFineOrPaymentTime ∧ assetsAndLiabilitiesProved

def penalProceedingTimely (withinThreeYearsOfRecordOpening withinFiveYearsOfOffence : Prop) : Prop :=
  withinThreeYearsOfRecordOpening ∧ withinFiveYearsOfOffence

def certificateConclusive (secretaryCertifiedOpeningDate contraryEvidence : Prop) : Prop :=
  secretaryCertifiedOpeningDate ∧ ¬ contraryEvidence

def authorityMayProsecute (offenceUnderAct : Prop) : Prop := offenceUnderAct

def fineRemittedToAuthority (authorityTookCharge : Prop) : Prop := authorityTookCharge

def formerlyVoidableActMayBeAnnulledOnGivenGround (voidableAtTransition
    groundStillRecognized : Prop) : Prop :=
  voidableAtTransition ∧ groundStillRecognized

def insuranceTransitionDate : Nat := 20190613

inductive ConvertedLicenceStatus where
  | authorized | revokedButNotFinal
  deriving DecidableEq

def convertedLicenceStatus (heldLicenceOnJune12 onlyNewContractRestriction : Bool) :
    Option ConvertedLicenceStatus :=
  if heldLicenceOnJune12 then
    some (if onlyNewContractRestriction then .revokedButNotFinal else .authorized)
  else none

def transitionEthicsCommitteeExemption (authorizationRevokedUnder531
    funeralInsurerOnJune12_2019 : Prop) : Prop :=
  authorizationRevokedUnder531 ∧ funeralInsurerOnJune12_2019

def listedMutualBenefitAssociations : List Nat :=
  [1145106044, 1145703782, 1144727709, 1145122561, 1148945158,
   1149026875, 1145375250, 1168335322, 1145293107]

def eligibleMutualBenefitName (quebecBusinessNumber : Nat) : Prop :=
  quebecBusinessNumber ∈ listedMutualBenefitAssociations

inductive ContinuingForum where
  | administrativeTribunalOfQuebec | financialMarketsAdministrativeTribunal
  deriving DecidableEq

def forumForLegacySection366Proceeding (hearingCommencedByTransition : Bool) : ContinuingForum :=
  if hearingCommencedByTransition then .administrativeTribunalOfQuebec
  else .financialMarketsAdministrativeTribunal

inductive PriorInsuranceCompanyKind where
  | nonMutual | mutual | mutualInsuranceAssociation

inductive ContinuedEntityKind where
  | businessCorporation | mutualCompany
  deriving DecidableEq

def continuedEntity : PriorInsuranceCompanyKind → ContinuedEntityKind
  | .nonMutual => .businessCorporation
  | .mutual | .mutualInsuranceAssociation => .mutualCompany

def specifiedEntityDeeming (quebecBusinessNumber : Nat) : Option ContinuedEntityKind :=
  if quebecBusinessNumber = 1145104445 ∨ quebecBusinessNumber = 1141715509 then
    some .businessCorporation
  else if quebecBusinessNumber = 1142783258 then some .mutualCompany else none

def guaranteeFundTransferredToFederation (matchedFederationMembership : Prop)
    (date : Nat) : Prop :=
  matchedFederationMembership ∧ insuranceTransitionDate ≤ date

def firstNamedInsuredRemainsMember (formerCoveredMutualContract multipleInsureds
    firstNamed contractStillInForce : Prop) (contractDate : Nat) : Prop :=
  formerCoveredMutualContract ∧ multipleInsureds ∧ firstNamed ∧ contractStillInForce ∧
    contractDate < insuranceTransitionDate

def formerEthicsCommitteeContinues (appointedUnderFormerInsuranceAct : Prop) : Prop :=
  appointedUnderFormerInsuranceAct

def legacyParticipatingPolicy (insurerAlreadyBoundBeforeTransition grantsPolicyDividendRights : Prop)
    (contractDate : Nat) : Prop :=
  insurerAlreadyBoundBeforeTransition ∧ grantsPolicyDividendRights ∧
    contractDate < insuranceTransitionDate

def participatingHolderBoardRepresentationRequired (holderCount : Nat) : Prop :=
  100 ≤ holderCount

def boardRepresentationSatisfiesMinimum (holderElectedDirectors allDirectors : Nat) : Prop :=
  allDirectors ≤ 3 * holderElectedDirectors

def meetingSectionsExcepted (sectionNumber : Nat) : Prop :=
  sectionNumber ∈ ([177, 179, 180, 182, 191, 192] : List Nat) ∨
    (194 ≤ sectionNumber ∧ sectionNumber ≤ 206)

def substituteMeetingNoticeSufficient (prominentOnPremiumNoticeAndReceipt
    specifiesDateTimeAndPlace : Prop) : Prop :=
  prominentOnPremiumNoticeAndReceipt ∧ specifiesDateTimeAndPlace

def minimumParticipatingProfitPerMille (averageFundCAD : Nat) : Nat :=
  if averageFundCAD ≤ 250000000 then 900
  else if averageFundCAD ≤ 500000000 then 925
  else if averageFundCAD ≤ 1000000000 then 950
  else 975

def participatingBenefitDistributionComplies (policyBoardApproved distributionComplies
    actuarialOpinionConsidered : Prop) : Prop :=
  policyBoardApproved ∧ distributionComplies ∧ actuarialOpinionConsidered

def participatingFundTransferPolicyComplies (boardApproved computesRequiredSurplus
    accountsForPolicyholderObligations presentedAtMembersMeeting : Prop) : Prop :=
  boardApproved ∧ computesRequiredSurplus ∧ accountsForPolicyholderObligations ∧
    presentedAtMembersMeeting

def authorityMustReceivePolicyCopy (policyEstablishedUnder543Or544 : Prop) : Prop :=
  policyEstablishedUnder543Or544

def actuarialTransferReportTimely (daysBeforeTransfer : Nat) (actuaryCertifiesConformance : Prop) :
    Prop :=
  30 ≤ daysBeforeTransfer ∧ actuaryCertifiesConformance

def authorityMayRestrictTransfer (advisableInParticipatingPolicyholderInterest : Prop) : Prop :=
  advisableInParticipatingPolicyholderInterest

def authorityMayRequireTransferInformation (relevantToParticipatingPoliciesDivision : Prop) :
    Prop :=
  relevantToParticipatingPoliciesDivision

def surplusInstructionsPermitted (coveredCompany written advisable
    noticeGiven opportunityToComment : Prop) : Prop :=
  coveredCompany ∧ written ∧ advisable ∧ noticeGiven ∧ opportunityToComment

def sideAccountRuleApplies (contractDate : Nat) (individualLifeInsurance sideAccountOption : Prop) :
    Prop :=
  contractDate < 20210602 ∧ individualLifeInsurance ∧ sideAccountOption

def sideAccountLimitSatisfied (amount totalPremiumsIncludingCharges : Nat) : Prop :=
  4 * amount ≤ 5 * totalPremiumsIncludingCharges

def administrationCostsBorneByAuthority (governmentCostsUnderAct annuallyDetermined : Prop) :
    Prop :=
  governmentCostsUnderAct ∧ annuallyDetermined

def replacedChapter : String := "A-32"

inductive ResponsibleActor where
  | authority | ministerOfFinance
  deriving DecidableEq

def administeringBody : ResponsibleActor := .authority

def ministerChargedWithCarryingOutAct : ResponsibleActor := .ministerOfFinance

end QuebecLaw.Insurers.PenalAndTransitionalRules
