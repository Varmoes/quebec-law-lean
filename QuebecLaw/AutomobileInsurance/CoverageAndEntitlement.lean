namespace QuebecLaw.AutomobileInsurance.CoverageAndEntitlement

/-- Section 1. Power and adaptation for public highways distinguish automobiles. -/
def automobile (nonMuscularPower adaptedForPublicHighways adaptedForRails : Prop) : Prop :=
  nonMuscularPower ∧ adaptedForPublicHighways ∧ ¬ adaptedForRails

def automobileCausedDamage (vehicleUseLoadOrTrailerCause autonomousAnimalAct
    injuredPartyMaintenanceRelatedAct : Prop) : Prop :=
  vehicleUseLoadOrTrailerCause ∧ ¬ autonomousAnimalAct ∧ ¬ injuredPartyMaintenanceRelatedAct

def publicHighway (intendedForPublicAutomobileTraffic mainlyUsedByExcludedVehicles : Prop) :
    Prop :=
  intendedForPublicAutomobileTraffic ∧ ¬ mainlyUsedByExcludedVehicles

def owner (ownershipOrQualifyingTitle : Prop) (leaseMonths : Nat) : Prop :=
  ownershipOrQualifyingTitle ∨ 12 ≤ leaseMonths

/-- Section 2. De facto route permits a shorter period in a specified child case. -/
def spouse (marriedOrCivilUnionAndCohabiting deFactoCohabiting specifiedChildCase : Prop)
    (publicRepresentationYears : Nat) : Prop :=
  marriedOrCivilUnionAndCohabiting ∨
    (deFactoCohabiting ∧
      (3 ≤ publicRepresentationYears ∨ (specifiedChildCase ∧ 1 ≤ publicRepresentationYears)))

def dependant (spouseStatus separatedOrFormerPartnerWithSupportRight minorChildOrEquivalent
    eligibleAdultChildOrRelatedPerson : Prop) (supportBasisPoints : Nat) : Prop :=
  spouseStatus ∨ separatedOrFormerPartnerWithSupportRight ∨ minorChildOrEquivalent ∨
    (eligibleAdultChildOrRelatedPerson ∧ 5000 < supportBasisPoints)

def bodilyInjury (physicalOrMentalInjuryOrDeath wornClothingDamage : Prop) : Prop :=
  physicalOrMentalInjuryOrDeath ∨ wornClothingDamage

/-- Section 4. Reimbursement of qualifying Chapter V expenses forms part of compensation. -/
def expensesIncludedInCompensation (chapterVReimbursableExpense : Prop) : Prop :=
  chapterVReimbursableExpense

/-- Section 5. Fault does not enter the general Title II grant rule. -/
def noFaultGrant (titleIIEntitled : Prop) : Prop := titleIIEntitled

/-- Section 6. Injury must be suffered in an accident. -/
def victim (accident bodilyInjurySuffered : Prop) : Prop :=
  accident ∧ bodilyInjurySuffered

/-- Sections 7–8. The registration deeming rule and the ordinary residence route. -/
def deemedResident (quebecRegistration accidentInQuebec ownerDriverOrPassenger : Prop) : Prop :=
  quebecRegistration ∧ accidentInQuebec ∧ ownerDriverOrPassenger

def ordinaryResidence (livesInQuebec ordinarilyInQuebec citizenPermanentResidentOrLawfulVisitor
    section195Exception : Prop) : Prop :=
  livesInQuebec ∧ ordinarilyInQuebec ∧ citizenPermanentResidentOrLawfulVisitor ∧ ¬ section195Exception

def residentEntitlement (residentVictim claimantVictimOrDependant titleIIRequirements : Prop) :
    Prop :=
  residentVictim ∧ claimantVictimOrDependant ∧ titleIIRequirements

/-- Section 9. An agreement may replace the default nonresponsibility share. -/
def nonresidentCompensationBasisPoints (nonresponsibilityShare : Nat)
    (agreedShare : Option Nat) : Nat :=
  agreedShare.getD nonresponsibilityShare

def responsibilityRemedyTimely (nonresidentQuebecAccident disagreement competentCourt : Prop)
    (daysAfterDecision : Nat) : Prop :=
  nonresidentQuebecAccident ∧ disagreement ∧ competentCourt ∧ daysAfterDecision ≤ 180

/-- Section 10. The other moving automobile exception applies only to categories 2, 3 and 5. -/
def compensationExcluded (independentDeviceWhileNotMovingOnPublicHighway
    specifiedFarmEquipmentOffPublicHighway snowmobileOrOffRoadVehicle qualifyingMotorsport
    specifiedPersonalMobilityVehicle otherQualifyingMovingAutomobileInvolved : Prop) : Prop :=
  independentDeviceWhileNotMovingOnPublicHighway ∨ qualifyingMotorsport ∨
    ((specifiedFarmEquipmentOffPublicHighway ∨ snowmobileOrOffRoadVehicle ∨
      specifiedPersonalMobilityVehicle) ∧ ¬ otherQualifyingMovingAutomobileInvolved)

/-- Section 11. Time calculations use the legally applicable start date and deadline. -/
def ordinaryPrescriptionYears : Nat := 3

def lateApplicationCanBeAllowed (unableToActSooner seriousAndValidReasons : Prop) : Prop :=
  unableToActSooner ∧ seriousAndValidReasons

def civilPrescriptionInterrupted (validApplicationFiled finalDecisionRendered : Prop) : Prop :=
  validApplicationFiled ∧ ¬ finalDecisionRendered

/-- Section 12. Assignment is absolutely null and payment gives the transferor recourse. -/
def assignmentAbsolutelyNull (titleIIIndemnityAssigned : Prop) : Prop := titleIIIndemnityAssigned

def assignmentRecoveryAvailable (titleIIIndemnityAssigned indemnityTransferredToRecipient :
    Prop) : Prop :=
  titleIIIndemnityAssigned ∧ indemnityTransferredToRecipient

/-- Section 12.1. The Société is a required party when automobile causation is at issue. -/
def societeMustBeImpleaded (actionDeterminesAutomobileCausedBodilyInjury : Prop) : Prop :=
  actionDeterminesAutomobileCausedBodilyInjury

/-- Sections 13 and 18. The two employment subdivisions share this student/age gate. -/
def employmentSubdivisionApplies (ageYears : Nat) (fullTimeSecondaryOrPostsecondary : Prop) :
    Prop :=
  16 ≤ ageYears ∧ ¬ fullTimeSecondaryOrPostsecondary

def regularFullTimeIndemnityAvailable (subdivisionApplies regularFullTimeAtAccident
    accidentPreventsHoldingEmployment : Prop) : Prop :=
  subdivisionApplies ∧ regularFullTimeAtAccident ∧ accidentPreventsHoldingEmployment

/-- Section 15. Gross income basis before other indemnity calculations. -/
def employmentGrossIncomeBasis (actualGross : Nat) (sameClassRegulatoryGross : Option Nat) :
    Nat :=
  match sameClassRegulatoryGross with
  | none => actualGross
  | some regulatoryGross => max actualGross regulatoryGross

def additionalBenefitIndemnityAvailable (entitledAtAccident qualifyingFederalBenefit
    accidentDeprivesBenefit : Prop) : Prop :=
  entitledAtAccident ∧ qualifyingFederalBenefit ∧ accidentDeprivesBenefit

/-- Section 16. Lost gross income contributions use the section 15 bases. -/
def multipleEmploymentIndemnityAvailable (subdivisionApplies multipleRegularJobs
    atLeastOneFullTime accidentPreventsHoldingAtLeastOne : Prop) : Prop :=
  subdivisionApplies ∧ multipleRegularJobs ∧ atLeastOneFullTime ∧ accidentPreventsHoldingAtLeastOne

def aggregateLostGrossIncome (section15BasesForLostJobs : List Nat) : Nat :=
  section15BasesForLostJobs.foldl Nat.add 0

/-- Section 17. Higher gross income basis on proven counterfactual employment. -/
def higherEmploymentBasisAvailable (subdivisionApplies provenButForSpecialCircumstances
    regularFullTime compatibleOnAccidentDate accidentPreventsHolding : Prop)
    (actualGross counterfactualGross : Nat) : Prop :=
  subdivisionApplies ∧ provenButForSpecialCircumstances ∧ regularFullTime ∧
    compatibleOnAccidentDate ∧ accidentPreventsHolding ∧ actualGross < counterfactualGross

/-- Section 19. A continuing inability during the first 180 days following the accident. -/
def temporaryOrPartTimeIndemnityAvailable (subdivisionApplies regularTemporaryOrPartTimeAtAccident
    stillUnableBecauseOfAccident : Prop) (daysAfterAccident : Nat) : Prop :=
  subdivisionApplies ∧ regularTemporaryOrPartTimeAtAccident ∧ stillUnableBecauseOfAccident ∧
    0 < daysAfterAccident ∧ daysAfterAccident ≤ 180

end QuebecLaw.AutomobileInsurance.CoverageAndEntitlement
