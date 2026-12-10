namespace QuebecLaw.Securities.ReviewAndFinalRules

def mayRectifyOnRecord (clericalCalculationOrOtherFormError actorTookPartInDecision : Prop) :
    Prop :=
  clericalCalculationOrOtherFormError ∧ actorTookPartInDecision

def delegatedDecisionMayBeReviewed (isOriginalDelegatedDecisionMaker newFactJustifiesReview : Prop) :
    Prop :=
  isOriginalDelegatedDecisionMaker ∧ newFactJustifiesReview

inductive DeemingScope where
  | financialSectorActSection81 | section283 | sections318To319 | section321
  deriving DecidableEq

def deemedDelegatedDecisionMaker (_scope : DeemingScope) (exercisesPowerSubdelegatedUnder62 : Prop) :
    Prop :=
  exercisesPowerSubdelegatedUnder62

def tribunalReviewAvailable (daysElapsed : Nat)
    (directlyAffected authorityOrRecognizedDecisionMaker decisionProvidesPenalty penaltyImposed : Prop) :
    Prop :=
  directlyAffected ∧ authorityOrRecognizedDecisionMaker ∧ daysElapsed ≤ 30 ∧
    (decisionProvidesPenalty → penaltyImposed)

def tribunalMayRelyOnPriorFactWithoutRehearing (listedPower priorFactUnder318_2
    renewedHearingConcernsThatFact : Prop) : Prop :=
  listedPower ∧ priorFactUnder318_2 ∧ ¬ renewedHearingConcernsThatFact

def urgentDecisionInAbsenceAuthorized (urgentActionRequired irreparableInjuryPrevention : Prop) :
    Prop :=
  urgentActionRequired ∨ irreparableInjuryPrevention

def postDecisionHearingOpportunityTimely (daysElapsed : Nat) : Prop := daysElapsed ≤ 15

def authorityBearsAdministrationCost (governmentIncurredForAct annuallyDeterminedByGovernment : Prop) :
    Prop :=
  governmentIncurredForAct ∧ annuallyDeterminedByGovernment

def recognizedOrganizationCost (minimumContribution regulatedActualCost : Nat) : Nat :=
  max minimumContribution regulatedActualCost

inductive NamedFund where
  | fondsSolidariteFTQ | fondaction | capitalRegionalEtCooperatifDesjardins
  deriving DecidableEq

def namedFundCostProvision : NamedFund → List Nat
  | .fondsSolidariteFTQ => [30]
  | .fondaction => [37, 38]
  | .capitalRegionalEtCooperatifDesjardins => [33]

def namedFundBearsCost (fund : NamedFund) (sectionNumber : Nat)
    (incurredByAuthorityOrDesignatedPerson : Prop) : Prop :=
  sectionNumber ∈ namedFundCostProvision fund ∧ incurredByAuthorityOrDesignatedPerson

inductive Section331Subject where
  | procedure | closedCompany | contractualPlans | inspectableMarketParticipants
  | feesAndPayment | investorTransactionFees | prescribedRates
  | administrativePenaltyConditions | definitions
  deriving DecidableEq

def authoritySection331RegulationApproved (_topic : Section331Subject)
    (submittedToGovernment governmentApprovesWithOrWithoutAmendment : Prop) : Prop :=
  submittedToGovernment ∧ governmentApprovesWithOrWithoutAmendment

def governmentMayActUnder331 (authorityFailedWithinTimeFixedByGovernment : Prop) : Prop :=
  authorityFailedWithinTimeFixedByGovernment

inductive SelectedSection331_1Subject where
  | documentFormAndContent | filingTechnology | timeLimits
  | fundClassification | distributionClassification | transmissionConditions
  | prospectusDisclosure | prospectusReceipt | deemedReceipt | prospectusAmendments
  | rescissionConditions | cancellationRight | distributionDuration
  deriving DecidableEq

def section331_1RegulatoryHeadNumber : SelectedSection331_1Subject → String
  | .documentFormAndContent => "1"
  | .filingTechnology => "2"
  | .timeLimits => "3"
  | .fundClassification => "3.1"
  | .distributionClassification => "4"
  | .transmissionConditions => "4.1"
  | .prospectusDisclosure => "5"
  | .prospectusReceipt => "6"
  | .deemedReceipt => "6.0.1"
  | .prospectusAmendments => "6.1"
  | .rescissionConditions => "6.1.1"
  | .cancellationRight => "6.1.2"
  | .distributionDuration => "6.2"

def draftUnder331_1MayAdvance (elapsedDays : Nat)
    (bulletinPublicationAndNotice specialIntergovernmentalNoticeRequired
      favourableIntergovernmentalNotice : Prop) : Prop :=
  bulletinPublicationAndNotice ∧ 30 ≤ elapsedDays ∧
    (specialIntergovernmentalNoticeRequired → favourableIntergovernmentalNotice)

def regulationUnder331_1EffectiveDate (gazettePublicationDate : Nat)
    (specifiedDate : Option Nat) : Nat :=
  max gazettePublicationDate (specifiedDate.getD gazettePublicationDate)

def ministerMayMakeRegulationUnder331_1 (authorityFailedWithinTimeFixedByMinister : Prop) : Prop :=
  authorityFailedWithinTimeFixedByMinister

inductive GovernmentRegulationSubject where
  | additionalInvestmentForms | remuneratedBusinessUnder149
  deriving DecidableEq

def governmentHeadUnder332 : GovernmentRegulationSubject → Nat
  | .additionalInvestmentForms => 1
  | .remuneratedBusinessUnder149 => 2

inductive PermittedClassification where
  | persons | securities | transactions
  deriving DecidableEq

def mayPrescribeClassRules (_class : PermittedClassification)
    (actsWithinRegulatoryAuthority : Prop) : Prop :=
  actsWithinRegulatoryAuthority

def mayConferDiscretionOnAuthority (regulationMadeUnderAct : Prop) : Prop :=
  regulationMadeUnderAct

def bulletinPublicationRequired (draftOrEnactedRegulationUnder331 : Prop) : Prop :=
  draftOrEnactedRegulationUnder331

inductive PreservedDecisionKind where
  | registration | distributionPermission | prospectusPermission | otherDecision

def priorDecisionPreserved (_kind : PreservedDecisionKind) (madeUnderFormerSecuritiesAct : Prop) :
    Prop :=
  madeUnderFormerSecuritiesAct

def priorOffenceProceedingUsesFormerAct (offenceAgainstFormerSecuritiesAct : Prop) : Prop :=
  offenceAgainstFormerSecuritiesAct

def historicalPublicDistributionDeemed (date : Nat)
    (authorizedDistributionUnderFiledProspectus filedExchangeBidCircular : Prop) : Prop :=
  (19550501 ≤ date ∧ date ≤ 19830119 ∧ authorizedDistributionUnderFiledProspectus) ∨
  (19730706 ≤ date ∧ date ≤ 19830119 ∧ filedExchangeBidCircular)

def authorityMayRegularizeDistribution (date : Nat)
    (formalitiesOmitted wouldHaveIssuedReceiptOrGrantedExemption : Prop) : Prop :=
  date < 19830406 ∧ formalitiesOmitted ∧ wouldHaveIssuedReceiptOrGrantedExemption

inductive ResponsibleMinister where
  | finance
  deriving DecidableEq

def responsibleMinister : ResponsibleMinister := .finance

inductive FundingSource where
  | transferredFormerAppropriations | consolidatedRevenueFund | annualParliamentaryAppropriations
  deriving DecidableEq

inductive FundingKind where
  | previouslyVoted | supplementary1982To1983 | laterFiscalPeriods
  deriving DecidableEq

def fundingSource : FundingKind → FundingSource
  | .previouslyVoted => .transferredFormerAppropriations
  | .supplementary1982To1983 => .consolidatedRevenueFund
  | .laterFiscalPeriods => .annualParliamentaryAppropriations

end QuebecLaw.Securities.ReviewAndFinalRules
