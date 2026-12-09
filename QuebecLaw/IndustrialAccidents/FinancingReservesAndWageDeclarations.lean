namespace QuebecLaw.IndustrialAccidents.FinancingReservesAndWageDeclarations

def section281EmployerCollectionRequired (sumsRequiredForAdministrationOfAct : Bool) : Bool :=
  sumsRequiredForAdministrationOfAct

def section282FundAsset (sumCollectedOrRecoveredByCommissionUnderAct : Bool) : Bool :=
  sumCollectedOrRecoveredByCommissionUnderAct

def section283AccountingComplies (keptSeparateEmployerAccounts : Bool) : Bool :=
  keptSeparateEmployerAccounts

def section283FundAssetsIndivisibleForPaymentOfBenefits : Bool := true

def section284FinancingModeComplies
    (commissionConsidersAppropriateToMeetExpensesAsDue
      avoidsUndulyBurdeningFutureEmployersForPriorInjuries : Bool) : Bool :=
  commissionConsidersAppropriateToMeetExpensesAsDue &&
    avoidsUndulyBurdeningFutureEmployersForPriorInjuries

def section284_1AssessmentComplies
    (accountedForExperienceOfInsuredEmploymentInjuryRisk followedChapterRules : Bool) : Bool :=
  accountedForExperienceOfInsuredEmploymentInjuryRisk && followedChapterRules

inductive GroupAssessmentArrangement where
  | personalizedRates
  | retrospectiveAssessmentAdjustment
  | both

structure GroupAssessmentAgreement where
  groupConsideredAppropriateByCommission : Bool
  withinRegulatoryFramework : Bool
  specifiesConditionsAndCalculationProcedures : Bool
  providesArbitrationOfApplicationDisputes : Bool
  excludesOtherRemediesUnderActForThoseDisputes : Bool

def section284_2AgreementPermitted (_arrangement : GroupAssessmentArrangement)
    (agreement : GroupAssessmentAgreement) : Bool :=
  agreement.groupConsideredAppropriateByCommission && agreement.withinRegulatoryFramework &&
    agreement.specifiesConditionsAndCalculationProcedures &&
    agreement.providesArbitrationOfApplicationDisputes &&
    agreement.excludesOtherRemediesUnderActForThoseDisputes

def section284_2DepartureFromOrdinaryAssessmentRulesPermitted
    (withinValidAgreementAndRegulatoryFramework : Bool) : Bool :=
  withinValidAgreementAndRegulatoryFramework

def section284_2ArbitrationExclusiveUnderAct
    (disputeArisesFromApplyingSection284_2Agreement : Bool) : Bool :=
  disputeArisesFromApplyingSection284_2Agreement

def section285AnnualReserveValuationComplies
    (atYearEnd estimatedRequiredActuarialReserve tookElectedFinancingModeIntoAccount : Bool) : Bool :=
  atYearEnd && estimatedRequiredActuarialReserve && tookElectedFinancingModeIntoAccount

inductive ActuarialValuation
  | reserve
  | section304
  | section314
  | section454

def section286ActuaryQualified (_valuation : ActuarialValuation)
    (fellowOfCanadianInstituteOfActuaries equivalentStatusRecognizedByInstitute : Bool) : Bool :=
  fellowOfCanadianInstituteOfActuaries || equivalentStatusRecognizedByInstitute

/-- The remuneration input is base wages within the meaning of Taxation Act section 1159.1. -/
def section289GrossWages (baseWages baseWagesAttributableToSickLeaveAfterDay105 : Nat) : Nat :=
  baseWages - baseWagesAttributableToSickLeaveAfterDay105

def section289SickLeavePortionExcluded (consecutiveDayOfSickLeave : Nat) : Bool :=
  decide (105 < consecutiveDayOfSickLeave)

def section289RecognizedWages (grossWages maximumYearlyInsurableEarningsUnderSection66 : Nat) :
    Nat :=
  min grossWages maximumYearlyInsurableEarningsUnderSection66

def section289_1MinimumUnitPayrollShareMet (coveredPayroll unitGrossPayroll : Nat) : Bool :=
  decide (0 < unitGrossPayroll ∧ coveredPayroll ≤ unitGrossPayroll ∧
    2 * unitGrossPayroll ≤ 5 * coveredPayroll)

def section289_1WeeklyRuleApplies
    (inServiceOfEmployerCoveredByR20 performsSection19Paragraph1Subparagraph9Work : Bool)
    (coveredPayroll unitGrossPayroll : Nat) : Bool :=
  (inServiceOfEmployerCoveredByR20 || performsSection19Paragraph1Subparagraph9Work) &&
    section289_1MinimumUnitPayrollShareMet coveredPayroll unitGrossPayroll

def section289_1CountsAsWholeWorkweek (workedAnyPartOfWeek
    qualifyingWorkerOnAnnualVacationUnderApplicableAgreementDecreeOrContract : Bool) : Bool :=
  workedAnyPartOfWeek && !qualifyingWorkerOnAnnualVacationUnderApplicableAgreementDecreeOrContract

def section289_1RecognizedWagesForWeek (countsAsWholeWorkweek : Bool)
    (grossWages apportionedWeeklySection66Maximum : Nat) : Nat :=
  if countsAsWholeWorkweek then min grossWages apportionedWeeklySection66Maximum else 0

def section290StartOfOperationsNoticeComplies
    (employerStartedOperations notifiedCommissionAsPrescribedAndInTime : Bool) : Bool :=
  !employerStartedOperations || notifiedCommissionAsPrescribedAndInTime

def section291WageDeclarationComplies
    (declaredGrossWagesAndOtherPrescribedInformation followedPrescribedMannerConditionsAndTime
      regulationRequiresAttestation attestedByEmployerOrRepresentativeWithPersonalKnowledge : Bool) :
    Bool :=
  declaredGrossWagesAndOtherPrescribedInformation && followedPrescribedMannerConditionsAndTime &&
    (!regulationRequiresAttestation || attestedByEmployerOrRepresentativeWithPersonalKnowledge)

def section295FormUseComplies (prescribedFormApplies usedPrescribedForm : Bool) : Bool :=
  !prescribedFormApplies || usedPrescribedForm

inductive AssessmentRecordRequirement where
  | keepRegisters
  | createRecords
  | retainSupportingDocuments

def section296RecordkeepingRegulationPermitted (_requirement : AssessmentRecordRequirement)
    (forPurposesOfFinancingChapter : Bool) : Bool :=
  forPurposesOfFinancingChapter

inductive AssessmentRecordProduction where
  | makeAvailable
  | sendCopy
  | sendOriginal
  deriving DecidableEq

def section296ProductionComplies (commissionRequested : Option AssessmentRecordProduction)
    (supplied : Option AssessmentRecordProduction) : Bool :=
  commissionRequested.isNone || decide (supplied = commissionRequested)

end QuebecLaw.IndustrialAccidents.FinancingReservesAndWageDeclarations
