namespace QuebecLaw.MunicipalTaxation.Provisions881To920

/-- F-2.1, s. 487. -/
def scheduleARepealApplies (listed scheduledExtentCovers : Prop) : Prop :=
  listed ∧ scheduledExtentCovers

/-- F-2.1, s. 488. -/
def municipalTaxationActBindsEntity (state stateMandatary : Prop) : Prop :=
  state ∨ stateMandatary

/-- F-2.1, s. 490. -/
def formerAssessmentActReferenceRedirected
    (coveredActOrDocument refersToFormerActOrProvision : Prop) : Prop :=
  coveredActOrDocument ∧ refersToFormerActOrProvision

/-- F-2.1, s. 491. -/
def propertyTaxImmovableReferenceMeansUnit
    (coveredInstrument qualifyingImmovableReference contextIndicatesOtherwise : Prop) : Prop :=
  coveredInstrument ∧ qualifyingImmovableReference ∧ ¬ contextIndicatesOtherwise

/-- F-2.1, s. 492. -/
def formerForestStructureCoverageGate
    (historicalRuleApplicable coveredStructure publicBodyOwner publicBodyAdministersOrManages : Prop) : Prop :=
  historicalRuleApplicable ∧ coveredStructure ∧ publicBodyOwner ∧ publicBodyAdministersOrManages

/-- F-2.1, s. 493. -/
def historicLavalLoanChargeApplies
    (historicalScopeVerified listedLavalLoan frontageTaxFinancing : Prop) (municipalFiscalYear : Nat) : Prop :=
  historicalScopeVerified ∧ listedLavalLoan ∧ 1980 ≤ municipalFiscalYear ∧ ¬ frontageTaxFinancing

/-- F-2.1, s. 494. -/
def hydroQuebecSection40InoperativeForTaxation (municipalTaxationActPurpose : Prop) : Prop :=
  municipalTaxationActPurpose

/-- F-2.1, s. 495. -/
def schoolTaxPowerWithinStatutoryLimits
    (withinTaxationAct withinApplicableEducationAct : Prop) : Prop :=
  withinTaxationAct ∧ withinApplicableEducationAct

/-- F-2.1, s. 495.2. -/
def ministerialDataCarrierSendingAuthorized
    (sendingByOrToMinister providedByActOrRegulation partiesAgree qualifyingCarrier : Prop) : Prop :=
  sendingByOrToMinister ∧ providedByActOrRegulation ∧ partiesAgree ∧ qualifyingCarrier

/-- F-2.1, s. 496. -/
def ordinaryMunicipalFiscalEffectApplies
    (municipalFiscalYear : Nat) (otherwiseProvided : Prop) : Prop :=
  1980 ≤ municipalFiscalYear ∧ ¬ otherwiseProvided

/-- F-2.1, s. 497. -/
def pre1980RecoveryRightPreserved
    (priorRightEstablished coveredCharge relevantPeriodBeganBefore1980 : Prop) : Prop :=
  priorRightEstablished ∧ coveredCharge ∧ relevantPeriodBeganBefore1980

/-- F-2.1, s. 498. -/
def historicalSchoolTaxRecoveryAllowed
    (historic1979To1980BoardFiscalPeriod excessNetExpenseTax otherTaxForJulyThroughDecember1979 : Prop) : Prop :=
  historic1979To1980BoardFiscalPeriod ∧ (excessNetExpenseTax ∨ otherTaxForJulyThroughDecember1979)

/-- F-2.1, s. 499. -/
def historicalSchoolTaxHalfRefund (taxAmount : Nat) : Nat × Nat :=
  (taxAmount, 2)

/-- F-2.1, s. 500. -/
def historicalExcessReductionFraction (schoolYearStart : Nat) : Option (Nat × Nat) :=
  match schoolYearStart with
  | 1980 => some (1, 5)
  | 1981 => some (1, 4)
  | 1982 => some (1, 3)
  | 1983 => some (1, 2)
  | 1984 => some (1, 1)
  | _ => none

/-- F-2.1, s. 502. -/
def historicalTransportExpenseShare
    (totalExpense boardTaxableValue totalTaxableValue : Nat) : Option (Nat × Nat) :=
  if totalTaxableValue = 0 then none else some (totalExpense * boardTaxableValue, totalTaxableValue)

/-- F-2.1, s. 503. -/
def historicalFirstRollSpecialOrderAvailable
    (historicalScopeVerified coveredMunicipalCorporation requested : Prop) : Prop :=
  historicalScopeVerified ∧ coveredMunicipalCorporation ∧ requested

/-- F-2.1, s. 504. -/
def historicalEarlierRollResolutionSatisfied
    (section503Order appliesToEarlierFiscalPeriod timelyResolution copySentPromptly publicNotice : Prop) : Prop :=
  section503Order ∧
    appliesToEarlierFiscalPeriod ∧ timelyResolution ∧ copySentPromptly ∧ publicNotice

/-- F-2.1, s. 505. -/
def transitionalOrderBindsAssessor (orderOrResolutionUnder503Or504 : Prop) : Prop :=
  orderOrResolutionUnder503Or504

/-- F-2.1, s. 505.1. -/
def historicalFirstNewRollDeadline1988 (subjectToGeneralOrder fiscal1984RollWasNew : Prop) : Prop :=
  subjectToGeneralOrder ∧ ¬ fiscal1984RollWasNew

/-- F-2.1, s. 506. -/
def firstNewRollFollowingIncorporation
    (incorporatedAfter1982 contraryIncorporationProvision : Prop) : Prop :=
  incorporatedAfter1982 ∧ ¬ contraryIncorporationProvision

/-- F-2.1, s. 507. -/
def olderRollAssessmentProvisionApplies
    (precedesFirstNewRoll concernsAssessmentRoll excludedStatutoryOrRegulatoryProvision : Prop) : Prop :=
  precedesFirstNewRoll ∧ concernsAssessmentRoll ∧ ¬ excludedStatutoryOrRegulatoryProvision

/-- F-2.1, s. 508. -/
def historicalAssessmentActValidationApplies
    (sinceJan1972 compliantWithFormerAct eligibleMunicipalAct alreadyPendingOrDecidedByNov1979 : Prop) : Prop :=
  sinceJan1972 ∧
    compliantWithFormerAct ∧ eligibleMunicipalAct ∧ ¬ alreadyPendingOrDecidedByNov1979

/-- F-2.1, s. 509. -/
def formerDelegationAgreementContinues
    (formerCoveredAgreementOrTransfer beforeExpiration terminatedByCommission : Prop) : Prop :=
  formerCoveredAgreementOrTransfer ∧ beforeExpiration ∧ ¬ terminatedByCommission

end QuebecLaw.MunicipalTaxation.Provisions881To920
