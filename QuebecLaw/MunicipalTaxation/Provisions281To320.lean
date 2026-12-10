namespace QuebecLaw.MunicipalTaxation.Provisions281To320

/-- F-2.1, s. 198.1. -/
def assessmentAccessionEffective
    (agreementAllows councilResolution adoptedConditionsMet allRequiredApprovals : Prop) : Prop :=
  agreementAllows ∧ councilResolution ∧ adoptedConditionsMet ∧ allRequiredApprovals

/-- F-2.1, s. 199. -/
def delegationDismissalProhibited
    (employeeWorksExclusivelyOnCoveredMatter delegationSoleReason : Prop) : Prop :=
  employeeWorksExclusivelyOnCoveredMatter ∧ delegationSoleReason

/-- F-2.1, s. 200. -/
def delegationComplaintTimely
    (resolutionServed writtenTribunalComplaint : Prop) (elapsedDays : Nat) : Prop :=
  resolutionServed ∧ writtenTribunalComplaint ∧ elapsedDays ≤ 30

/-- F-2.1, s. 201. -/
def employeeBenefitsTransferAvailable
    (employeeUnder199 transferredToAnotherPartyUnderAgreement requested conditionsMet : Prop) : Prop :=
  employeeUnder199 ∧ transferredToAnotherPartyUnderAgreement ∧ requested ∧ conditionsMet

/-- F-2.1, s. 202. -/
def delegationChapterDisplacesContraryRule
    (chapterApplies inconsistentGeneralOrSpecialStatute : Prop) : Prop :=
  chapterApplies ∧ inconsistentGeneralOrSpecialStatute

/-- F-2.1, s. 203. -/
def ordinaryImmovableTaxable (enteredOnPropertyRoll : Prop) : Prop :=
  enteredOnPropertyRoll

/-- F-2.1, s. 204. -/
def stateOwnedUnitPropertyTaxExemption (unitEnteredInNameOfStateOrSQI : Prop) : Prop :=
  unitEnteredInNameOfStateOrSQI

/-- F-2.1, s. 204.0.1. -/
def paragraphSevenOnlyReferenceIncluded
    (mentionedSolelyUnderParagraphSeven expresslyReferencesParagraphSeven : Prop) : Prop :=
  mentionedSolelyUnderParagraphSeven ∧ expresslyReferencesParagraphSeven

/-- F-2.1, s. 204.0.2. -/
def discretionaryExemptionLossAvailable
    (qualifiedApplicant eligibleEntity ownsSection204Property directorOrOfficerGuiltyOfListedOffence reasonableGroundsResourcesUsed : Prop) : Prop :=
  qualifiedApplicant ∧
    eligibleEntity ∧ ownsSection204Property ∧ directorOrOfficerGuiltyOfListedOffence ∧ reasonableGroundsResourcesUsed

/-- F-2.1, s. 204.1. -/
def crossExemptUserContinuationAvailable
    (unitEnteredInNameOfSection204Person usedByAnotherCoveredPerson paragraphSeventeenUseCompliantOrInapplicable : Prop) : Prop :=
  unitEnteredInNameOfSection204Person ∧
    usedByAnotherCoveredPerson ∧ paragraphSeventeenUseCompliantOrInapplicable

/-- F-2.1, s. 204.1.1. -/
def section255PartialUnitExemptionApplies
    (notEnteredInNameOfSection204Person includesSection255Immovable : Prop) : Prop :=
  notEnteredInNameOfSection204Person ∧ includesSection255Immovable

/-- F-2.1, s. 204.1.2. -/
def mixedOwnerShareMustBeRecorded
    (groupOwnsImmovable includesSection255Person entireGroupSection255Persons : Prop) : Prop :=
  groupOwnsImmovable ∧ includesSection255Person ∧ ¬ entireGroupSection255Persons

/-- F-2.1, s. 204.1.3. -/
def rollOwnerReferenceDisplaced
    (specificallyConcernsSection204Owner particularParagraphMatchesOrAbsent coveredBy204point1point1Or204point1point2 : Prop) : Prop :=
  specificallyConcernsSection204Owner ∧
    particularParagraphMatchesOrAbsent ∧ coveredBy204point1point1Or204point1point2

/-- F-2.1, s. 205. -/
def municipalServicesCompensationAuthority
    (adoptedBylaw localProperty listedAsset noOwnerExemption : Prop) : Prop :=
  adoptedBylaw ∧ localProperty ∧ listedAsset ∧ noOwnerExemption

/-- F-2.1, s. 205.1. -/
def municipalServiceLandRateWithinCap (selectedPartsPerMillion generalPartsPerMillion : Nat) : Prop :=
  selectedPartsPerMillion ≤ min generalPartsPerMillion 10000

/-- F-2.1, s. 206. -/
def municipalServicesAgreementAvailable
    (coveredLocalProperty eligibleOwner municipalityAndOwnerAgree : Prop) : Prop :=
  coveredLocalProperty ∧ eligibleOwner ∧ municipalityAndOwnerAgree

/-- F-2.1, s. 208. -/
def ordinaryParagraphOneOccupantTaxGate
    (paragraphOneOrOnePointOneImmovable occupiedByNonExemptNonMandatary sqiOwner federalSubsidyException : Prop) : Prop :=
  paragraphOneOrOnePointOneImmovable ∧
    occupiedByNonExemptNonMandatary ∧ ¬ sqiOwner ∧ ¬ federalSubsidyException

/-- F-2.1, s. 210. -/
def twoRecognitionRetroactiveDate (firstDate secondDate : Nat) : Nat :=
  max firstDate secondDate

/-- F-2.1, s. 210.1. -/
def combinedGrantFamilyIncome (personIncome eligibleSpouseIncome : Int) : Int :=
  personIncome + eligibleSpouseIncome

/-- F-2.1, s. 210.2. -/
def grantResidenceEstablished (residentForTaxationAct : Prop) : Prop :=
  residentForTaxationAct

/-- F-2.1, s. 210.3. -/
def nonresidentGrantIncomeDeemingTriggered (notResidentInCanadaThroughoutYear : Prop) : Prop :=
  notResidentInCanadaThroughoutYear

/-- F-2.1, s. 210.4. -/
def grantIndexFactorNonnegative (rawIndexFactor : Int) : Int :=
  max 0 rawIndexFactor

/-- F-2.1, s. 210.5. -/
def ordinaryAssessmentGrantEligibility
    (qualifyingSingleDwelling quebecResidentAtPriorYearEnd priorOwnershipCondition accountSent principalResidenceWhenSent familyIncomeWithinApplicableLimit : Prop) (eligibilityYear ageBeforeYear : Nat) : Prop :=
  2015 < eligibilityYear ∧
    65 ≤ ageBeforeYear ∧ qualifyingSingleDwelling ∧ quebecResidentAtPriorYearEnd ∧ priorOwnershipCondition ∧ accountSent ∧ principalResidenceWhenSent ∧ familyIncomeWithinApplicableLimit

/-- F-2.1, s. 210.6. -/
def formerSpouseOwnershipCarryoverAvailable
    (formerSpouseOwnedBeforeTransfer qualifyingInstrumentAndSettlement : Prop) : Prop :=
  formerSpouseOwnedBeforeTransfer ∧ qualifyingInstrumentAndSettlement

/-- F-2.1, s. 210.7. -/
def assessmentGrantCappedProduct (nonnegativeProductCents priorGrantCents : Nat) : Nat :=
  min nonnegativeProductCents 50000 + priorGrantCents

/-- F-2.1, s. 210.8. -/
def roundNonnegativeGrantAtTenths (wholeUnits firstDecimalDigit : Nat) : Nat :=
  wholeUnits + (if 4 < firstDecimalDigit then 1 else 0)

/-- F-2.1, s. 210.9. -/
def grantAveragingProductRatio (years yearOrdinal : Nat) : Option (Nat × Nat) :=
  if years = 3 ∧
    yearOrdinal = 1 then some (1, 3) else if years = 3 ∧ yearOrdinal = 2 then some (2, 3) else if years = 2 ∧ yearOrdinal = 1 then some (1, 2) else none

/-- F-2.1, s. 210.10. -/
def assessmentGrantFormRequired (taxAccountSpecifiesPotentialGrant : Prop) : Prop :=
  ¬ taxAccountSpecifiesPotentialGrant

/-- F-2.1, s. 210.11. -/
def laterGrantValuationAdjustmentApplies
    (afterDeposit reduction nonSection210point12Alteration yearBeginsAfterChange rollAppliesThatYear : Prop) : Prop :=
  afterDeposit ∧
    reduction ∧ nonSection210point12Alteration ∧ yearBeginsAfterChange ∧ rollAppliesThatYear

/-- F-2.1, s. 210.12. -/
def alteredGrantReviewTimely (elapsedDaysSinceApplicableSending : Nat) : Prop :=
  elapsedDaysSinceApplicableSending ≤ 60

/-- F-2.1, s. 210.13. -/
def assessmentGrantApplicationDeadlineSatisfied (grantYear filingYear : Nat) : Prop :=
  filingYear ≤ grantYear + 4

/-- F-2.1, s. 210.14. -/
def jointAssessmentGrantWithinCap (grantSum soleOwnerEntitlement : Nat) : Prop :=
  grantSum ≤ soleOwnerEntitlement

/-- F-2.1, s. 210.15. -/
def assessmentGrantDeterminationDutySatisfied
    (promptlyExamined amountDetermined determinationNoticeSent : Prop) : Prop :=
  promptlyExamined ∧ amountDetermined ∧ determinationNoticeSent

/-- F-2.1, s. 210.16. -/
def assessmentGrantRedeterminationAvailable
    (withinThreeYearsOfSending qualifyingMisrepresentationOrFraud prescribedWaiverFiled : Prop) : Prop :=
  withinThreeYearsOfSending ∨ qualifyingMisrepresentationOrFraud ∨ prescribedWaiverFiled

/-- F-2.1, s. 210.17. -/
def taxAdministrationAssessmentRuleIncorporated
    (relatesToAssessmentOrReassessment adaptedRuleApplies : Prop) : Prop :=
  relatesToAssessmentOrReassessment ∧ adaptedRuleApplies

end QuebecLaw.MunicipalTaxation.Provisions281To320
