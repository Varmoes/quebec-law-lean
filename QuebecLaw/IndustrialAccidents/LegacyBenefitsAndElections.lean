import Std

namespace QuebecLaw.IndustrialAccidents

open Std.Internal (Rat)

/-- Section 552. Applies to the extent of consistency, while neither replaced nor repealed. -/
def formerWorkersCompensationRegulationContinuesUnderAct
    (madeUnderFormerAct consistentWithNewAct replacedOrRepealed : Bool) : Bool :=
  madeUnderFormerAct && consistentWithNewAct && !replacedOrRepealed

inductive TransitionalApplicabilityEvent where
  | industrialAccidentOrDeath (occurredOnOrAfterCommencement section555Exception : Bool)
  | diseaseClaim (filedOnOrAfterCommencement section555Or576Exception : Bool)
  | classificationOrAssessment (year : Nat)
  | imputation (onOrAfterCommencement : Bool)

/-- Section 553. -/
def TransitionalApplicabilityEvent.newActApplies : TransitionalApplicabilityEvent → Bool
  | .industrialAccidentOrDeath timely excepted | .diseaseClaim timely excepted => timely && !excepted
  | .classificationOrAssessment year => decide (1986 ≤ year)
  | .imputation timely => timely

/-- Section 554. -/
def legacyPermanentDisabilityBenefitsContinue
    (receivedAtChapterThreeCommencement electedUnderSection562 : Bool) : Bool :=
  receivedAtChapterThreeCommencement && !electedUnderSection562

/-- Section 555. -/
def recurrenceRelapseOrAggravationQualifiesUnderSection555
    (preCommencementAccidentOrOccupationalDiseaseClaimUnderFormerAct
      recurrenceRelapseOrAggravationOnOrAfterChapterThreeCommencement : Bool) : Bool :=
  preCommencementAccidentOrOccupationalDiseaseClaimUnderFormerAct &&
    recurrenceRelapseOrAggravationOnOrAfterChapterThreeCommencement

def section555IncomeReplacementExcluded
    (holdsEmployment receivesFormerActPermanentTotalDisabilityBenefits
      receivesSocialStabilizationAssistance : Bool) (age : Nat) : Bool :=
  receivesSocialStabilizationAssistance ||
    (!holdsEmployment && (decide (65 ≤ age) || receivesFormerActPermanentTotalDisabilityBenefits))

/-- Section 556. The fallback total is earned in the 12 months before incapacity in ordinary work. -/
def section555RecurrentInjuryGrossIncome
    (incomeOfEmploymentAtRecurrence : Option Nat) (priorTwelveMonthsEmploymentIncome : Nat) :
    Nat :=
  incomeOfEmploymentAtRecurrence.getD priorTwelveMonthsEmploymentIncome

/-- Section 557. -/
def adaptedSection89AppliesToLegacyPermanentDisability
    (section555Worker priorRecognitionUnderFormerActFromInjuryCausingRecurrence : Bool) : Bool :=
  section555Worker && priorRecognitionUnderFormerActFromInjuryCausingRecurrence

/-- Section 558. Continued application of A-3 excludes s.36(2) and s.49. -/
def legacyDeathIndemnityContinues
    (entitledAtChapterThreeCommencement deathBeforeThatCommencement
      electedUnderSection559Or562 : Bool) : Bool :=
  entitledAtChapterThreeCommencement && deathBeforeThatCommencement && !electedUnderSection559Or562

/-- Section 559. The election date is deemed the date of death for the computation. -/
def legacySpouseMayElectNewDeathIndemnities
    (section558SurvivingSpouseEntitledToLifePension : Bool) (age : Nat) : Bool :=
  section558SurvivingSpouseEntitledToLifePension && decide (age < 65)

def electedDeathIndemnityGrossAnnualIncome
    (revalorizedEmploymentIncomeAtOption maxInsurableEarningsAtOption
      revalorizedStatutory25000Floor : Nat) : Nat :=
  max (min revalorizedEmploymentIncomeAtOption maxInsurableEarningsAtOption)
    revalorizedStatutory25000Floor

/-- Section 560. -/
def minorChildReceivesSection102Instead
    (survivingSpouseElectedUnderSection559 childMinorAtElection
      spouseReceivedFormerActDeathBenefitsForChildAtElection : Bool) : Bool :=
  survivingSpouseElectedUnderSection559 && childMinorAtElection &&
    spouseReceivedFormerActDeathBenefitsForChildAtElection

/-- Section 561. Section 41 revalorization applies to the resulting monthly share. -/
def adultDependantKeepsMonthlyShareAfterSection559Election
    (survivingSpouseElectedUnderSection559 adultDependantAtElection
      spouseReceivedFormerActDeathBenefitsForDependantAtElection : Bool) : Bool :=
  survivingSpouseElectedUnderSection559 && adultDependantAtElection &&
    spouseReceivedFormerActDeathBenefitsForDependantAtElection

/-- Sections 561 and 566. Percentage inputs use whole percentage points.
    Supply the section 35(2) percentage for the relevant dependency count,
    including the spouse, and the divisor excluding the spouse. -/
def legacyDependantSharePercent (section35Paragraph2Percentage : Rat)
    (nonSpouseDependants : Nat) : Option Rat :=
  if nonSpouseDependants = 0 then none
  else some ((section35Paragraph2Percentage - 55) / (Std.Internal.mkRat (Int.ofNat nonSpouseDependants) 1))

inductive LegacyMonthlyBenefitElection where
  | redistribution
  | smoothing

/-- Section 562. -/
def legacyBeneficiaryMayElectMonthlyRecalculation
    (_election : LegacyMonthlyBenefitElection) (age : Nat)
    (receivingPermanentDisabilityAtChapterThreeCommencement
      section558SurvivingSpouseWithLifePension writtenNoticeSentToCommission : Bool) : Bool :=
  decide (age < 65) && writtenNoticeSentToCommission &&
    (receivingPermanentDisabilityAtChapterThreeCommencement || section558SurvivingSpouseWithLifePension)

structure LegacyRedistributionAmounts where
  beforeAge65 : Rat
  fromAge65 : Rat

/-- Section 563. The Schedule VIII factor and cap are supplied. A capped branch
    with factor one is outside the domain of the statutory formula. -/
def legacyRedistributionAmounts (formerMonthlyBenefits factor monthlyInsurableCap : Rat) :
    Option LegacyRedistributionAmounts :=
  let multiplied := formerMonthlyBenefits * factor
  if monthlyInsurableCap < multiplied then
    if factor = 1 then none else
      some ⟨monthlyInsurableCap,
        formerMonthlyBenefits - (monthlyInsurableCap - formerMonthlyBenefits) / (factor - 1)⟩
  else some ⟨multiplied, 0⟩

/-- Section 564. The pension totals reflect the applicable age and benefit rules. -/
def legacySmoothingReferenceBenefits
    (formerMonthlyBenefits projectedRetirementAndOldAgePensions applicablePensionsAlreadyReceived :
      Rat) : Rat :=
  let pensionDifference := projectedRetirementAndOldAgePensions - applicablePensionsAlreadyReceived
  if formerMonthlyBenefits < pensionDifference then formerMonthlyBenefits else pensionDifference

def legacySmoothingBenefitsBefore65 (formerMonthlyBenefits referenceBenefits scheduleIXFactor :
    Rat) : Rat :=
  formerMonthlyBenefits + referenceBenefits * scheduleIXFactor

def legacySmoothingBenefitsFrom65 (formerMonthlyBenefitsAt65 referenceBenefits scheduleIXFactor :
    Rat) : Rat :=
  formerMonthlyBenefitsAt65 - referenceBenefits + referenceBenefits * scheduleIXFactor

/-- Section 565. Applies to the surviving spouse of a worker who died after 31 December 1978. -/
def legacySpouseMonthlyBasisForRedistributionOrSmoothing (revalorizedSection35Paragraph1 : Rat) :
    Rat :=
  55 / 100 * revalorizedSection35Paragraph1

/-- Section 566. Each qualifying dependant's share stems from the surplus above 55%. -/
def dependantEligibleAfterLegacySpouseRedistributionOrSmoothing
    (spouseElected deathAfterDecember31_1978 nonSpouseDependantCoveredAtElection : Bool) : Bool :=
  spouseElected && deathAfterDecember31_1978 && nonSpouseDependantCoveredAtElection

/-- Section 567. -/
def legacyMonthlyBenefitsMustBeRevalorizedUnderFormerSection41
    (monthlyBenefitsUnderRedistributionSmoothingOrSection566 : Bool) : Bool :=
  monthlyBenefitsUnderRedistributionSmoothingOrSection566

/-- Section 568. -/
def legacyDependantRecoversUnelectedMonthlyBenefit
    (survivingSpouseElectedUnder559Or562AndDied stillDependantOfPredeceasedWorker : Bool) : Bool :=
  survivingSpouseElectedUnder559Or562AndDied && stillDependantOfPredeceasedWorker

/-- Section 569. -/
def commissionMustSupportInformedLegacyBenefitElection (mayElectUnder559Or562 : Bool) : Bool :=
  mayElectUnder559Or562

/-- Section 570. Covered programs include economic stabilization, social stabilization
    and rehabilitation benefits. The particular program's conditions still apply. -/
def legacyProgramBenefitMayContinueOrBegin
    (alreadyBenefitingOnAugust19_1985 preAugust19AccidentOrDiseaseClaim
      entitledToTemporaryTotalDisabilityOnAugust19 programConditionsMet : Bool) : Bool :=
  programConditionsMet && (alreadyBenefitingOnAugust19_1985 ||
    (preAugust19AccidentOrDiseaseClaim && entitledToTemporaryTotalDisabilityOnAugust19))

def legacyProgramValidDespiteContraryJudgment (establishedUnderFormer56Or56_1 : Bool) : Bool :=
  establishedUnderFormer56Or56_1

def commissionMayAmendOrReplaceLegacyProgramByRegulation
    (compliesWithFormerAct56_1And124And125 : Bool) : Bool :=
  compliesWithFormerAct56_1And124And125

/-- Section 570.1. Review is for covered program decisions, without adding a review of
    a former-act temporary or permanent disability decision. -/
def legacyProgramDecisionMayBeReviewedOrContested
    (coveredProgramDecision formerActDisabilityDecision : Bool) : Bool :=
  coveredProgramDecision && !formerActDisabilityDecision

inductive LegacyProgramDecisionMaker where
  | commission
  | administrativeLabourTribunal
  deriving DecidableEq

/-- The French text identifies the Commission; English identifies the Tribunal. -/
def legacyProgramInterimEffectDecisionMaker
    (frenchText : Bool) : LegacyProgramDecisionMaker :=
  if frenchText then .commission else .administrativeLabourTribunal

/-- Section 570.2. Offsets stabilization overpayment against the permanent disability
    benefit owed under the final former-act decision. -/
def legacyPermanentDisabilityAmountAfterOffset
    (amountOwed stabilizationOverpayment : Nat) : Nat :=
  amountOwed - stabilizationOverpayment

end QuebecLaw.IndustrialAccidents
