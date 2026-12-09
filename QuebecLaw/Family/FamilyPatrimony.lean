namespace QuebecLaw.Family

def article414_marriageEstablishesFamilyPatrimony
    (married familyPatrimonyEstablished : Prop) : Prop :=
  married → familyPatrimonyEstablished

inductive FamilyPatrimonyItem where
  | residenceOrUseRight | householdFurnishingOrDecoration | familyTravelMotorVehicle
  | retirementBenefits | registeredPensionEarnings

inductive RetirementPlanCategory where
  | quebecSupplementalOrVoluntary | wouldBeCoveredAtPlaceOfWork
  | similarNonQuebecLegislation | establishedByLegislation | retirementSavingsPlan
  | instrumentReceivingTransferredPlanSums

def article415_retirementPlanCategoryQualifies (_category : RetirementPlanCategory) : Prop := True

def article415_accrualRecognized (paidPensionContributions performedRecognizedService : Prop) :
    Prop :=
  paidPensionContributions ∨ performedRecognizedService

def article415_included (item : FamilyPatrimonyItem)
    (ownedByEitherSpouse benefitsOrEarningsDuringMarriage devolvedByGiftOrSuccession
      marriageDissolvedByDeath statutoryPlanGivesSurvivingSpouseDeathBenefits : Prop) : Prop :=
  ¬ devolvedByGiftOrSuccession ∧
  match item with
  | .residenceOrUseRight | .householdFurnishingOrDecoration | .familyTravelMotorVehicle =>
    ownedByEitherSpouse
  | .retirementBenefits =>
    ownedByEitherSpouse ∧ benefitsOrEarningsDuringMarriage ∧
      ¬ (marriageDissolvedByDeath ∧ statutoryPlanGivesSurvivingSpouseDeathBenefits)
  | .registeredPensionEarnings => benefitsOrEarningsDuringMarriage ∧ ¬ marriageDissolvedByDeath

inductive FamilyPatrimonyDebtPurpose where
  | acquisition | improvement | maintenance | preservation | other

def familyPatrimonyDebtQualifies (purpose : FamilyPatrimonyDebtPurpose)
    (relatesToIncludedProperty : Prop) : Prop :=
  relatesToIncludedProperty ∧
  match purpose with
  | .other => False
  | _ => True

inductive FamilyPatrimonyPartitionEvent where
  | separationFromBedAndBoard | dissolutionByDeath | otherDissolution | nullity

inductive FamilyPatrimonyPartitionParties where
  | spouses | survivorAndHeirs
  deriving DecidableEq

def article416_partitionParties : FamilyPatrimonyPartitionEvent → FamilyPatrimonyPartitionParties
  | .dissolutionByDeath => .survivorAndHeirs
  | _ => .spouses

def article416_equalPartition (netPartitionableValue firstShare secondShare : Int) : Prop :=
  firstShare = secondShare ∧ firstShare + secondShare = netPartitionableValue

def article416_subsequentPartitionAllowed
    (partitionAlreadyOnSeparation voluntarilyResumedCommunityOfLife : Prop) : Prop :=
  partitionAlreadyOnSeparation → voluntarilyResumedCommunityOfLife

def article416_newPartitionReferenceDate (dateCommunityOfLifeResumed : Nat) : Nat :=
  dateCommunityOfLifeResumed

inductive FamilyPatrimonyValuationTrigger where
  | death (date : Nat) | institutionOfProceedings (date : Nat)

def article417_defaultValuationDate : FamilyPatrimonyValuationTrigger → Nat
  | .death date | .institutionOfProceedings date => date

def article417_cessationDateAvailable
    (requestedBySpouseOrSuccessor courtOrdersUseOfCessationDate : Prop) : Prop :=
  requestedBySpouseOrSuccessor ∧ courtOrdersUseOfCessationDate

def article417_netValue (aggregateMarketValue qualifyingDebtsAtValuation : Int) : Int :=
  aggregateMarketValue - qualifyingDebtsAtValuation

inductive Article418DeductionSource where
  | includedPropertyOwnedAtMarriage
  | duringMarriageAcquisitionOrImprovementFromGiftOrSuccessionOrReinvestment
  | duringMarriageReinvestmentOfIncludedPropertyOwnedAtMarriage

def article418_baseDeduction (_source : Article418DeductionSource) (qualifyingNetValue : Int) :
    Int :=
  qualifyingNetValue

/-- Cross-multiplication gives exact proportional appreciation in a common value unit.
Adapted reinvestments and the zero denominator case require separate treatment. -/
def article418_appreciationDeduction
    (grossAtRelevantDate proportionalBasis appreciation deduction : Int) : Prop :=
  0 < grossAtRelevantDate ∧ 0 ≤ appreciation ∧
    deduction * grossAtRelevantDate = appreciation * proportionalBasis

inductive FamilyPatrimonyPaymentMethod where
  | money | givingInPayment

def article419_partitionMethodAvailable (_method : FamilyPatrimonyPaymentMethod) : Prop := True

def article419_otherPropertyTransferAllowed (givingInPayment spousesAgree : Prop) : Prop :=
  givingInPayment ∧ spousesAgree

def article420_installmentOrderGround (neededToAvoidInjury termAtMostTenYears : Prop) : Prop :=
  neededToAvoidInjury ∧ termAtMostTenYears

inductive FamilyPatrimonyExecutionMeasure where
  | propertyAwardAtPartition | securityForPerformance | otherAppropriateMeasure

def article420_executionMeasureGround (atPartition appropriateForExecution : Prop) :
    FamilyPatrimonyExecutionMeasure → Prop
  | .propertyAwardAtPartition => atPartition
  | .securityForPerformance | .otherAppropriateMeasure => appropriateForExecution

def article421_compensatoryPaymentGround
    (formerlyIncluded claimantWouldBenefit withinPrecedingYear alienated misappropriated
      replaced moreThanOneYearBefore intendedToReduceClaimantsShare : Prop) : Prop :=
  formerlyIncluded ∧ claimantWouldBenefit ∧
    ((withinPrecedingYear ∧ (alienated ∨ misappropriated) ∧ ¬ replaced) ∨
      (moreThanOneYearBefore ∧ alienated ∧ intendedToReduceClaimantsShare))

inductive FamilyPatrimonyInjusticeRelief where
  | unequalPartition | noPartitionOfRegisteredPensionEarnings

def article422_courtMayGrantInjusticeRelief
    (application partitionWouldBeUnjust : Prop) (_relief : FamilyPatrimonyInjusticeRelief) : Prop :=
  application ∧ partitionWouldBeUnjust

inductive FamilyPatrimonyRenunciationExtent where
  | whole | part

inductive FamilyPatrimonyRenunciationMethod where
  | notarialActEnMinute | recordedJudicialDeclaration | other

def article423_renunciationRouteQualified (deathOrQualifyingJudgmentOccurred
    inProceedingsForDivorceSeparationOrNullity : Prop)
    (_extent : FamilyPatrimonyRenunciationExtent) : FamilyPatrimonyRenunciationMethod → Prop
  | .notarialActEnMinute => deathOrQualifyingJudgmentOccurred
  | .recordedJudicialDeclaration => inProceedingsForDivorceSeparationOrNullity
  | .other => False

def article423_renunciationRegistrationSatisfied (registeredInPersonalAndMovableRealRightsRegister
    withinOneYearOfPartitionRightArising : Prop) : Prop :=
  registeredInPersonalAndMovableRealRightsRegister ∧ withinOneYearOfPartitionRightArising

def article423_renouncingSpouseDeemedToAccept (timelyRegistration : Prop) : Prop :=
  ¬ timelyRegistration

def article424_renunciationAnnulmentGround
    (notarialRenunciation lesion otherContractNullityGround : Prop) : Prop :=
  notarialRenunciation ∧ (lesion ∨ otherContractNullityGround)

def article425_administratorPartitionsUnderPlanAct (coveredRegisteredEarnings planActHasPartitionRules :
    Prop) : Prop :=
  coveredRegisteredEarnings ∧ planActHasPartitionRules

inductive PensionBenefitPartitionRules where
  | statutoryValuationAndDevolution | courtDetermined
  deriving DecidableEq

def article426_partitionRules (statutoryValuationAndDevolutionRulesExist : Bool) :
    PensionBenefitPartitionRules :=
  if statutoryValuationAndDevolutionRulesExist then .statutoryValuationAndDevolution
  else .courtDetermined

def article426_benefitPartitionWithinLimits
    (totalValueBeforeOrDuringMarriage valueHolderLoses : Nat)
    (beneficiaryReceivesNoMoreBenefitsThanHolderHas : Prop) : Prop :=
  2 * valueHolderLoses ≤ totalValueBeforeOrDuringMarriage ∧
    beneficiaryReceivesNoMoreBenefitsThanHolderHas

def article426_transferAndSeizurePermitted
    (pensionPlanBenefits betweenOrForBenefitOfSpouses forFamilyPatrimonyPartition : Prop) : Prop :=
  pensionPlanBenefits ∧ betweenOrForBenefitOfSpouses ∧ forFamilyPatrimonyPartition

end QuebecLaw.Family
