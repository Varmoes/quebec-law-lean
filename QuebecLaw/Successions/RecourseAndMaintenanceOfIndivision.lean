namespace QuebecLaw.Successions

inductive Article831Charge where
  | usufructOnLegacy
  | servitudeOnLegacy
  deriving Repr, DecidableEq

inductive Article831Bearer where
  | bareOwnershipLegateeWithoutRecourse
  | chargedPropertyLegateeWithoutRecourse
  deriving Repr, DecidableEq

def article831ChargeBearer : Article831Charge → Article831Bearer
  | .usufructOnLegacy => .bareOwnershipLegateeWithoutRecourse
  | .servitudeOnLegacy => .chargedPropertyLegateeWithoutRecourse

inductive Article832RecourseTreatment where
  | consideredInCompositionOfShares
  | copartitionerWarrantyRules
  | contraryPartitionTerms
  deriving Repr, DecidableEq

def article832OverpaymentRecourse (underlyingUnpaidClaimExercised paidMoreThanShare
    beforePartition contraryPartitionTerms : Bool) : Option Article832RecourseTreatment :=
  if !underlyingUnpaidClaimExercised || !paidMoreThanShare then none
  else if beforePartition then some .consideredInCompositionOfShares
  else if contraryPartitionTerms then some .contraryPartitionTerms
  else some .copartitionerWarrantyRules

inductive Article833ModificationSubject where
  | debtPaymentMannerOrProportion
  | reductionOfLegaciesMannerOrProportion
  deriving Repr, DecidableEq

def article833ModificationEffective (_subject : Article833ModificationSubject)
    (testatorModified allocationBetweenHeirsAndParticularLegatees : Bool) : Bool :=
  testatorModified && allocationBetweenHeirsAndParticularLegatees

def article834PersonalPropertyExposed (assumedDebtsBeyondValueTaken
    otherwiseLiableBeyondValueTaken unpaidShareRemains : Bool) : Bool :=
  (assumedDebtsBeyondValueTaken || otherwiseLiableBeyondValueTaken) && unpaidShareRemains

def article835MayApplyForReductionOrLimit (assumedDebtsOrLiableUnderTitle
    heirWasInGoodFaith substantiallyChangedExtent : Bool) : Bool :=
  assumedDebtsOrLiableUnderTitle && heirWasInGoodFaith && substantiallyChangedExtent

def article836PartitionMayProceedOrBeSought (liquidationTerminated : Bool) : Bool :=
  liquidationTerminated

def article837TestatorMayDefer (seriousAndLegitimateGround limitedTime
    anotherTitleNeededForLiquidatorOfficesToFulfilIntent : Bool) : Bool :=
  (seriousAndLegitimateGround && limitedTime) || anotherTitleNeededForLiquidatorOfficesToFulfilIntent

inductive Article838PartitionMethod where
  | liquidatorsFinalAccountProposal
  | unanimouslyChosenAlternative
  | chapterAndProcedureRoute (chapterConditionsAndCivilProcedureFormMet : Bool)
  deriving Repr, DecidableEq

def article838MethodAvailable (allHeirsAgree : Bool) : Article838PartitionMethod → Bool
  | .liquidatorsFinalAccountProposal | .unanimouslyChosenAlternative => allHeirsAgree
  | .chapterAndProcedureRoute rulesMet => !allHeirsAgree && rulesMet

inductive Article839EnterpriseProperty where
  | familyEnterprise (deceasedOperatedIt : Bool)
  | relatedSharesOrSecurities (deceasedWasPrincipalPartnerOrShareholder : Bool)
  | other
  deriving Repr, DecidableEq

def article839IndivisionAvailable : Article839EnterpriseProperty → Bool
  | .familyEnterprise eligible | .relatedSharesOrSecurities eligible => eligible
  | .other => false

inductive Article840HouseholdProperty where
  | familyResidence
  | householdMovables
  | other
  deriving Repr, DecidableEq

inductive Article840SurvivingSpousesGrant where
  | ownership
  | usufruct
  | use
  deriving Repr, DecidableEq

def article840IndivisionAvailable (property : Article840HouseholdProperty)
    (_grantToMarriedCivilUnionOrParentalUnionSpouse : Option Article840SurvivingSpousesGrant) :
    Bool :=
  property != .other

def article841HeirMayApply (heir activelyOperatedEnterpriseBeforeDeath
    livedInFamilyResidenceBeforeDeath : Bool) : Bool :=
  heir && (activelyOperatedEnterpriseBeforeDeath || livedInFamilyResidenceBeforeDeath)

structure Article842DecisionFacts where
  testamentaryProvisionsConsidered : Bool
  relevantInterestsConsidered : Bool
  familyAndHeirsLivelihoodFromUndividedPropertyConsidered : Bool
  applicableAgreementsOfDeceasedWithPartnersOrShareholdersRespected : Bool
  deriving Repr

def article842DecisionConditions (facts : Article842DecisionFacts) : Bool :=
  facts.testamentaryProvisionsConsidered && facts.relevantInterestsConsidered &&
    facts.familyAndHeirsLivelihoodFromUndividedPropertyConsidered &&
    facts.applicableAgreementsOfDeceasedWithPartnersOrShareholdersRespected

def article843CourtMayStayToAvoidLoss (heirApplied stayWouldAvoidLoss : Bool) : Bool :=
  heirApplied && stayWouldAvoidLoss

def article844DurationPermitted (underCourtTerms termNoMoreThanFiveYears
    allInterestedPersonsAgree : Bool) : Bool :=
  underCourtTerms && (termNoMoreThanFiveYears || allInterestedPersonsAgree)

inductive Article844RenewalEndpoint where
  | deathOfMarriedCivilUnionOrParentalUnionSpouse
  | majorityOfYoungestChild
  deriving Repr, DecidableEq

def article844RenewalWithinEndpoint (_endpoint : Article844RenewalEndpoint)
    (renewedTermDoesNotExtendPastEndpoint : Bool) : Bool :=
  renewedTermDoesNotExtendPastEndpoint

def article845CourtMayOrderPartition (causesCeased indivisionIntolerable
    presentsGreatRisksForHeirs : Bool) : Bool :=
  causesCeased || indivisionIntolerable || presentsGreatRisksForHeirs

def article846ResidueMayBePartitioned (applicationIsLimitedToSpecifiedProperty : Bool) : Bool :=
  applicationIsLimitedToSpecifiedProperty

inductive Article846ObjectorSatisfaction where
  | heirsPayShare
  | otherSuccessionPropertyGranted (afterEvaluation : Bool)
  deriving Repr, DecidableEq

def article846ObjectorSatisfactionPermitted : Article846ObjectorSatisfaction → Bool
  | .heirsPayShare => true
  | .otherSuccessionPropertyGranted evaluated => evaluated

def article847EnjoymentOnlyHolderMayParticipate (provisionalPartition : Bool) : Bool :=
  provisionalPartition

end QuebecLaw.Successions
