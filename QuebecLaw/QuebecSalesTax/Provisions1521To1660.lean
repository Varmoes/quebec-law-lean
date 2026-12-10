import Std.Internal.Rat

namespace QuebecLaw.QuebecSalesTax.Provisions1521To1660

open Std.Internal

/-- The caller verifies the edition and any governing transitional rules for the facts. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

private def smaller (a b : Rat) : Rat := if a < b then a else b

private def greater (a b : Rat) : Rat := if a < b then b else a

/-- T-0.1, s. 458.0.1.1. Identifies investment plans eligible for the special instalment rule. -/
def nonStratifiedPlanInstalmentGateway (law : Applicability)
    (selectedListedFinancialInstitution nonStratifiedPlan unitsOfferedAsSpecified : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (selectedListedFinancialInstitution ∧ nonStratifiedPlan ∧ unitsOfferedAsSpecified)

/-- T-0.1, s. 458.0.2. Uses lesser of the two statutory net-tax amounts. -/
def ordinaryInstalmentBaseMinimum (law : Applicability)
    (currentAnnualizedOrReported precedingAnnualized base : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (base = smaller currentAnnualizedOrReported precedingAnnualized)

/-- T-0.1, s. 458.0.2.1. Identifies separate stratified plan instalment rule. -/
def stratifiedInstalmentBaseGate (law : Applicability)
    (selectedListedFinancialInstitution stratifiedPlan exemptedPlan : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (selectedListedFinancialInstitution ∧ stratifiedPlan ∧ ¬ exemptedPlan)

/-- T-0.1, s. 458.0.3. Deems a base strictly below $3,000 nil. -/
def smallInstalmentBaseDeemedNil (law : Applicability)
    (base deemed : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (base < 3000 ∧ deemed = 0)

/-- T-0.1, s. 458.0.3.1. Identifies non-investment-plan category for paragraph 458.0.1(1)(2). -/
def specialInstalmentClassificationGate (law : Applicability)
    (investmentPlan nonPlanStatutoryClass : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ investmentPlan ∧ nonPlanStatutoryClass)

/-- T-0.1, s. 458.0.4. Interest trigger on overdue instalment balance. -/
def lateInstalmentInterestGate (law : Applicability)
    (instalmentPayable remainedUnpaidByDeadline : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (instalmentPayable ∧ remainedUnpaidByDeadline)

/-- T-0.1, s. 458.0.5. Models cap on ordinary late instalment interest. -/
def instalmentInterestCap (law : Applicability)
    (computedInterest maximumStatutoryInterest payableInterest : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (payableInterest = smaller computedInterest maximumStatutoryInterest)

/-- T-0.1, s. 458.1.1. Limits number and ordinary lengths of fiscal quarters. -/
def fiscalQuarterLimits (law : Applicability)
    (quarterCount days : Nat)
    (firstOrLast : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (quarterCount ≤ 4 ∧ days < 120 ∧ (¬ firstOrLast → 83 < days))

/-- T-0.1, s. 458.1.2. Models statutory duration limits and authorized exceptions. -/
def fiscalMonthLength (law : Applicability)
    (days : Nat)
    (firstOrLast longMonthAuthorized shortMonthAuthorized : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((days < 36 ∨ longMonthAuthorized) ∧ (27 < days ∨ firstOrLast ∨ shortMonthAuthorized))

/-- T-0.1, s. 458.2. Requires notice of fiscal period boundaries. -/
def registrantFiscalPeriodNotice (law : Applicability)
    (registrantDuringYear notifiedBoundaryDays : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrantDuringYear → notifiedBoundaryDays)

/-- T-0.1, s. 458.2.1. Identifies noncompliance triggering Minister’s determination. -/
def ministerialFiscalPeriodDeterminationGate (law : Applicability)
    (failedToDetermineUnder45811Or45812 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (failedToDetermineUnder45811Or45812)

/-- T-0.1, s. 458.4. Requires prescribed form and information for fiscal election. -/
def fiscalElectionForm (law : Applicability)
    (electionMade prescribedFormAndInformation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (electionMade → prescribedFormAndInformation)

/-- T-0.1, s. 458.5. Requires prescribed form and information for revocation. -/
def fiscalElectionRevocationForm (law : Applicability)
    (revocationMade prescribedFormAndInformation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (revocationMade → prescribedFormAndInformation)

/-- T-0.1, s. 458.5.1. Identifies institutions subject to the special fiscal-year rule. -/
def specialInstitutionFiscalYearGate (law : Applicability)
    (listedParagraph6Or9 selectedListedFinancialInstitution : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (listedParagraph6Or9 ∧ selectedListedFinancialInstitution)

/-- T-0.1, s. 458.5.2. Identifies exception to section 458.5.1. -/
def alternateInstitutionFiscalYearGate (law : Applicability)
    (listedParagraph6Or9 selectedListedFinancialInstitution qualifiesForException : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (listedParagraph6Or9 ∧ selectedListedFinancialInstitution ∧ qualifiesForException)

/-- T-0.1, s. 458.5.3. Identifies institution class and special criteria for fiscal-year provision. -/
def selectedInstitutionAdditionalFiscalRule (law : Applicability)
    (listedParagraph6Or9 selectedListedFinancialInstitution furtherStatutoryCriteria : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (listedParagraph6Or9 ∧ selectedListedFinancialInstitution ∧ furtherStatutoryCriteria)

/-- T-0.1, s. 458.5.4. Identifies investment limited partnership fiscal-year transition. -/
def investmentPartnershipTransition (law : Applicability)
    (investmentLimitedPartnership startsIn2018 includesJanuary2019 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (investmentLimitedPartnership ∧ startsIn2018 ∧ includesJanuary2019)

/-- T-0.1, s. 458.6. Identifies person subject to override of Section 459.0.1. -/
def registrantReportingRuleGateway (law : Applicability)
    (registrantInFiscalYear section4587Exclusion : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrantInFiscalYear ∧ ¬ section4587Exclusion)

/-- T-0.1, s. 458.7. Models one exclusion from section 458.6. -/
def clothingManufacturerReportingExclusion (law : Applicability)
    (clothingManufacturerUnder35048 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (clothingManufacturerUnder35048)

/-- T-0.1, s. 458.8. Identifies straddling reporting period for statutory transition. -/
def reportingPeriod2013Transition (law : Applicability)
    (wouldStraddle2013Cutover : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (wouldStraddle2013Cutover)

/-- T-0.1, s. 459. Ordinary nonregistrant calendar-month reporting. -/
def nonregistrantCalendarMonth (law : Applicability)
    (notRegistrant exceptions466Or467 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (notRegistrant ∧ ¬ exceptions466Or467)

/-- T-0.1, s. 459.0.1. Identifies default reporting period provision for registrant. -/
def ordinaryRegistrantReportingGateway (law : Applicability)
    (registrantAtRelevantTime statutoryException : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrantAtRelevantTime ∧ ¬ statutoryException)

/-- T-0.1, s. 459.2. Identifies election for fiscal-month reporting. -/
def monthlyReportingElection (law : Applicability)
    (validMonthlyElection : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (validMonthlyElection)

/-- T-0.1, s. 459.2.1. Identifies when this monthly election route is available. -/
def monthlyElectionAfterAnnualCeases (law : Applicability)
    (annualElectionCeasesAtSpecifiedQuarter : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (annualElectionCeasesAtSpecifiedQuarter)

/-- T-0.1, s. 459.3. Monthly election continues before a replacement election takes effect. -/
def monthlyElectionDurationGate (law : Applicability)
    (electedUnder4592Or45921 replacingElectionEffective : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (electedUnder4592Or45921 ∧ ¬ replacingElectionEffective)

/-- T-0.1, s. 459.4. Allows quarterly election for a qualifying charity or threshold no higher than $6 million. -/
def quarterlyElectionThreshold (law : Applicability)
    (charityOnFirstFiscalDay : Prop)
    (annualThreshold : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (charityOnFirstFiscalDay ∨ annualThreshold ≤ 6000000)

/-- T-0.1, s. 459.5. Models earliest applicable end date from classified trigger dates. -/
def quarterlyElectionEarliestEnd (law : Applicability)
    (firstTriggerDay secondTriggerDay endDay : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (endDay = min firstTriggerDay secondTriggerDay)

/-- T-0.1, s. 460. Allows annual election for registrant charity or threshold no higher than $1.5 million. -/
def annualElectionThreshold (law : Applicability)
    (registrant charityOnFirstFiscalDay : Prop)
    (annualThreshold : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ (charityOnFirstFiscalDay ∨ annualThreshold ≤ 1500000))

/-- T-0.1, s. 461. Models earliest applicable termination from classified trigger dates. -/
def annualElectionEarliestEnd (law : Applicability)
    (firstTriggerDay secondTriggerDay endDay : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (endDay = min firstTriggerDay secondTriggerDay)

/-- T-0.1, s. 461.1. Identifies conditions for a special reporting period when annual election expires. -/
def annualElectionSpecialShortPeriodGateway (law : Applicability)
    (electedAnnual ceasedAtSpecifiedQuarter : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (electedAnnual ∧ ceasedAtSpecifiedQuarter)

/-- T-0.1, s. 462. Identifies annual threshold calculation for listed sections. -/
def annualThresholdAmountGateway (law : Applicability)
    (annualThresholdUseUnderListedSections calculatedAsRequired : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (annualThresholdUseUnderListedSections → calculatedAsRequired)

/-- T-0.1, s. 462.1. Identifies quarterly threshold calculation for listed purposes. -/
def quarterlyThresholdAmountGateway (law : Applicability)
    (quarterlyThresholdUseUnderListedSections calculatedAsRequired : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (quarterlyThresholdUseUnderListedSections → calculatedAsRequired)

/-- T-0.1, s. 462.1.1. Incorporates federal Canada place-of-supply for threshold rules. -/
def federalCanadianSupplyDefinition (law : Applicability)
    (supplyInCanadaUnderExcisePartIX : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (supplyInCanadaUnderExcisePartIX)

/-- T-0.1, s. 462.3. Requires prescribed form, particulars and filing of the reporting election. -/
def reportingElectionFiling (law : Applicability)
    (electionUnderListedSection prescribedFormAndInformation filedWithMinister : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (electionUnderListedSection → (prescribedFormAndInformation ∧ filedWithMinister))

/-- T-0.1, s. 466. Deems separate periods on registration. -/
def registrationChangeSeparatesPeriods (law : Applicability)
    (becomesRegistrant separateReportingPeriods : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (becomesRegistrant → separateReportingPeriods)

/-- T-0.1, s. 467. Deems separate periods on deregistration. -/
def deregistrationSeparatesPeriods (law : Applicability)
    (ceasesRegistrant separateReportingPeriods : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ceasesRegistrant → separateReportingPeriods)

/-- T-0.1, s. 467.1. Incorporates definitions of investment plan and manager. -/
def investmentManagerDefinition (law : Applicability)
    (classificationUses433151 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (classificationUses433151)

/-- T-0.1, s. 468. Requires each reporting-period return from registrant. -/
def registrantPeriodReturn (law : Applicability)
    (registrant filesReturnForPeriod : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant → filesReturnForPeriod)

/-- T-0.1, s. 469. Identifies nonresident admission supply subject to return exception. -/
def nonresidentAdmissionReturnGateway (law : Applicability)
    (nonresidentQuebec taxableAdmissionInQuebec : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (nonresidentQuebec ∧ taxableAdmissionInQuebec)

/-- T-0.1, s. 470. Requires a return for nonregistrant periods with net tax remittable. -/
def nonregistrantReturnGateway (law : Applicability)
    (notRegistrant netTaxRemittable filesReturn : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((notRegistrant ∧ netTaxRemittable) → filesReturn)

/-- T-0.1, s. 470.1. Identifies special filing period for listed institutions. -/
def financialInstitutionReturnTimingGate (law : Applicability)
    (selectedListedFinancialInstitution periodMeetsFiscalCondition : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (selectedListedFinancialInstitution ∧ periodMeetsFiscalCondition)

/-- T-0.1, s. 470.2. Identifies parties to joint plan-management election. -/
def investmentPlanManagerElectionGate (law : Applicability)
    (planIsSelectedListedInstitution managerOfPlan jointElection : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (planIsSelectedListedInstitution ∧ managerOfPlan ∧ jointElection)

/-- T-0.1, s. 470.3. Identifies joint election subject to cessation rule. -/
def planManagerElectionEndGateway (law : Applicability)
    (existingElection planAndManager : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (existingElection ∧ planAndManager)

/-- T-0.1, s. 470.4. Identifies event affecting an existing election. -/
def planManagerChangedElectionEvent (law : Applicability)
    (jointPlanManagerElection prescribedChangeOccurred : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (jointPlanManagerElection ∧ prescribedChangeOccurred)

/-- T-0.1, s. 470.5. Requires at least two plans with individual elections and common manager. -/
def multiPlanManagerJointElectionGate (law : Applicability)
    (planCount : Nat)
    (eachPlanJointlyElected managerJoinsElection : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (2 ≤ planCount ∧ eachPlanJointlyElected ∧ managerJoinsElection)

/-- T-0.1, s. 470.6. Identifies plan electing withdrawal from multi-plan reporting. -/
def individualPlanWithdrawalGateway (law : Applicability)
    (participatesInMultiPlanElection electedWithdrawal : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (participatesInMultiPlanElection ∧ electedWithdrawal)

/-- T-0.1, s. 470.7. Permits joint revocation by plans. -/
def multiPlanJointRevocationGate (law : Applicability)
    (existingMultiPlanElection plansJointlyRevoke : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (existingMultiPlanElection ∧ plansJointlyRevoke)

/-- T-0.1, s. 470.8. Identifies management or plan transition affecting multi-plan reporting. -/
def multiPlanElectionChangeGateway (law : Applicability)
    (managerPlanElection applicableChangeOccurred : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (managerPlanElection ∧ applicableChangeOccurred)

/-- T-0.1, s. 471. Requires prescribed form, particulars and manner of filing. -/
def returnPrescribedForm (law : Applicability)
    (filesReturnUnderSubdivision prescribedFormAndInformation filedAsPrescribed : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (filesReturnUnderSubdivision → (prescribedFormAndInformation ∧ filedAsPrescribed))

/-- T-0.1, s. 472. Identifies registrant return and payment branch. -/
def importedServiceTaxReturnGateway (law : Applicability)
    (taxUnder18To18012Payable registrant : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (taxUnder18To18012Payable ∧ registrant)

/-- T-0.1, s. 473. Requires section 17 filing when tax becomes payable. -/
def section17TaxReturnTiming (law : Applicability)
    (liableUnder17 : Prop)
    (taxPayableDate filingDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (liableUnder17 ∧ filingDate = taxPayableDate)

/-- T-0.1, s. 473.1. Identifies covered vehicle tax and filing gateway. -/
def vehicleTaxReturnGateway (law : Applicability)
    (liableSection16 coveredSupplyUnder201OrOtherRule : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (liableSection16 ∧ coveredSupplyUnder201OrOtherRule)

/-- T-0.1, s. 473.1.1. Identifies special motor-vehicle filing branch. -/
def vehicleAlternativeTaxFilingGate (law : Applicability)
    (liableSection16 coveredMotorVehicleSupply : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (liableSection16 ∧ coveredMotorVehicleSupply)

/-- T-0.1, s. 473.2. Aggregates classified components of cumulative amount. -/
def deferralCumulativeAmountSum (law : Applicability)
    (classifiedComponents : List Rat)
    (amount : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (amount = classifiedComponents.foldl (· + ·) 0)

/-- T-0.1, s. 473.3. Written ministerial designation follows registrant application. -/
def eligibleReportingDesignation (law : Applicability)
    (registrantApplied ministerDesignatedInWriting : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrantApplied ∧ ministerDesignatedInWriting)

/-- T-0.1, s. 473.4. Models ordinary reporting relief gateway subject to tax administration safeguards. -/
def designatedReturnFilingReliefGate (law : Applicability)
    (registrant designatedPeriod subjectToOverride : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ designatedPeriod ∧ ¬ subjectToOverride)

/-- T-0.1, s. 473.5. Carries a cumulative amount not exceeding $1,000 in designated period. -/
def smallCumulativeAmountCarryForward (law : Applicability)
    (designatedPeriod : Prop)
    (cumulative added : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (designatedPeriod ∧ cumulative ≤ 1000 ∧ added = cumulative)

/-- T-0.1, s. 473.6. Identifies power to revoke designated period. -/
def designationRevocationGateway (law : Applicability)
    (previouslyDesignated statutoryRevocationGround : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (previouslyDesignated ∧ statutoryRevocationGround)

/-- T-0.1, s. 473.7. Requires written notice of designation revocation. -/
def designationRevocationWrittenNotice (law : Applicability)
    (revokedUnder4736 sentWrittenNotice : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (revokedUnder4736 → sentWrittenNotice)

/-- T-0.1, s. 473.8. Identifies later designations linked to earlier period status. -/
def subsequentDesignationGateway (law : Applicability)
    (subsequentDesignatedPeriod earlierPeriodAffected : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (subsequentDesignatedPeriod ∧ earlierPeriodAffected)

/-- T-0.1, s. 473.9. Identifies statutory deadline references subject to deeming. -/
def modifiedReturnDeadlineGateway (law : Applicability)
    (referenceToRequiredFilingDate internalSection4732To4738 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (referenceToRequiredFilingDate ∧ ¬ internalSection4732To4738)

/-- T-0.1, s. 474. Allows prescribed application for separate branch filing. -/
def branchSeparateFilingApplicationGate (law : Applicability)
    (registrant separateBranchesCommercialActivity appliedAsPrescribed : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ separateBranchesCommercialActivity ∧ appliedAsPrescribed)

/-- T-0.1, s. 475. Identifies authorized separate filing when Minister satisfied. -/
def branchSeparateFilingAuthorizationGate (law : Applicability)
    (applicationUnder474 ministerSatisfiedStatutoryConditions : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (applicationUnder474 ∧ ministerSatisfiedStatutoryConditions)

/-- T-0.1, s. 476. Identifies one revocation ground. -/
def branchAuthorizationRevocationGateway (law : Applicability)
    (authorizedUnder475 failedAuthorizationCondition : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (authorizedUnder475 ∧ failedAuthorizationCondition)

/-- T-0.1, s. 477. Requires written notice with effective date. -/
def branchRevocationWrittenNotice (law : Applicability)
    (revokedUnder476 writtenNotice specifiesEffectiveDate : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (revokedUnder476 → (writtenNotice ∧ specifiesEffectiveDate))

/-- T-0.1, s. 477.1. Identifies incorporation of federal branch authorization. -/
def federalBranchAuthorizationGateway (law : Applicability)
    (registrant federalAuthorizationUnder239 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (registrant ∧ federalAuthorizationUnder239)

/-- T-0.1, s. 477.2. Identifies key accommodation platform definition facts. -/
def accommodationPlatformDefinitionGateway (law : Applicability)
    (digitalPlatform facilitatesShortTermAccommodation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (digitalPlatform ∧ facilitatesShortTermAccommodation)

/-- T-0.1, s. 477.3. Identifies actors subject to the residence rule. -/
def residenceDeterminationGateway (law : Applicability)
    (personUnder47743Or4776 determinesRecipientUsualResidence : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (personUnder47743Or4776 ∧ determinesRecipientUsualResidence)

/-- T-0.1, s. 477.4. Identifies specified supply governed by overriding location rule. -/
def specifiedSupplyOverrideGateway (law : Applicability)
    (specifiedSupply coveredSupplier : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (specifiedSupply ∧ coveredSupplier)

/-- T-0.1, s. 477.4.1. Identifies ordinary registrant within special place rules. -/
def generallyRegisteredSupplierOverrideGateway (law : Applicability)
    (divisionIRegistered coveredSupply : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (divisionIRegistered ∧ coveredSupply)

/-- T-0.1, s. 477.4.2. Identifies special deemed supply rule linked to collection mandatary. -/
def divisionIIMandataryElectionGate (law : Applicability)
    (divisionIIRegistered jointElectionWith4102Registrant : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (divisionIIRegistered ∧ jointElectionWith4102Registrant)

/-- T-0.1, s. 477.4.3. Sums classified amounts for the threshold period. -/
def specifiedThresholdSum (law : Applicability)
    (includedConsideration : List Rat)
    (threshold : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (threshold = includedConsideration.foldl (· + ·) 0)

/-- T-0.1, s. 477.5. Identifies potentially liable specified registration class. -/
def specifiedSupplierRegistrationGateway (law : Applicability)
    (registrant businessInQuebec specifiedSupplierOrPlatform : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ registrant ∧ ¬ businessInQuebec ∧ specifiedSupplierOrPlatform)

/-- T-0.1, s. 477.5.1. Identifies supply, platform, supplier and consumer conditions for deeming. -/
def platformDeemingSpecifiedQuebecConsumer (law : Applicability)
    (specifiedSupply throughSpecifiedDistributionPlatform specifiedSupplier specifiedQuebecConsumer : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (specifiedSupply ∧ throughSpecifiedDistributionPlatform ∧ specifiedSupplier ∧ specifiedQuebecConsumer)

/-- T-0.1, s. 477.5.2. Identifies general registrant platform operator branch. -/
def platformDeemingRegisteredOperatorGate (law : Applicability)
    (specifiedSupply throughSpecifiedDistributionPlatform otherPersonRegisteredUnderDivisionI : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (specifiedSupply ∧ throughSpecifiedDistributionPlatform ∧ otherPersonRegisteredUnderDivisionI)

/-- T-0.1, s. 477.5.3. Identifies Québec short-term accommodation subject to deeming. -/
def accommodationPlatformDeemingGateway (law : Applicability)
    (taxableShortTermAccommodation inQuebec throughAccommodationPlatform : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (taxableShortTermAccommodation ∧ inQuebec ∧ throughAccommodationPlatform)

/-- T-0.1, s. 477.5.4. Identifies distinct operator branch for short-term accommodation. -/
def alternateAccommodationPlatformDeemingGateway (law : Applicability)
    (taxableShortTermAccommodation inQuebec throughAccommodationPlatform alternateOperatorClass : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (taxableShortTermAccommodation ∧ inQuebec ∧ throughAccommodationPlatform ∧ alternateOperatorClass)

/-- T-0.1, s. 477.5.5. Identifies a qualifying corporeal platform supply. -/
def platformCorporealPropertyGateway (law : Applicability)
    (qualifyingOrDesignatedCorporealSupply throughSpecifiedDistributionPlatform : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingOrDesignatedCorporealSupply ∧ throughSpecifiedDistributionPlatform)

/-- T-0.1, s. 477.5.6. Identifies persons subject to rule due to antecedent exclusion as supplier. -/
def derivativePlatformDeemingGateway (law : Applicability)
    (deemedNotSupplierUnderListedProvision : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deemedNotSupplierUnderListedProvision)

/-- T-0.1, s. 477.6. Identifies foreign-supplier collection gateway. -/
def foreignSpecifiedSupplierCollectsTax (law : Applicability)
    (foreignSpecifiedSupplier divisionIIRegistered specifiesSupplyInQuebec specifiedQuebecConsumer : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (foreignSpecifiedSupplier ∧ divisionIIRegistered ∧ specifiesSupplyInQuebec ∧ specifiedQuebecConsumer)

/-- T-0.1, s. 477.6.1. Identifies exception from specified tax collection. -/
def specifiedCollectionExceptionGate (law : Applicability)
    (liableInListedClass coveredException : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (liableInListedClass ∧ coveredException)

/-- T-0.1, s. 477.7. Requires disclosure of tax in invoice or receipt. -/
def specifiedTaxInvoiceDisclosure (law : Applicability)
    (mustCollectUnder4776 invoiceOrReceiptIssued taxIndicated : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((mustCollectUnder4776 ∧ invoiceOrReceiptIssued) → taxIndicated)

/-- T-0.1, s. 477.8. Identifies ordinary reporting period regime for specified registrant. -/
def divisionIIReportingPeriodGate (law : Applicability)
    (divisionIIRegistered splitUnder4779 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (divisionIIRegistered ∧ ¬ splitUnder4779)

/-- T-0.1, s. 477.9. Creates separate reporting periods upon specified registration. -/
def specifiedRegistrationSplitsPeriods (law : Applicability)
    (becameDivisionIIRegistrant splitReportingPeriods : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (becameDivisionIIRegistrant → splitReportingPeriods)

/-- T-0.1, s. 477.10. Requires each specified return within following month. -/
def specifiedReturnDeadline (law : Applicability)
    (divisionIIRegistered : Prop)
    (monthsAfterPeriodEnd : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (divisionIIRegistered ∧ monthsAfterPeriodEnd ≤ 1)

/-- T-0.1, s. 477.11. Computes specified net tax or refund from classified totals. -/
def specifiedNetTaxFormula (law : Applicability)
    (collectibleAndAdditions eligibleDeductions net : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (net = collectibleAndAdditions - eligibleDeductions)

/-- T-0.1, s. 477.12. Identifies amounts excluded from specified net tax total. -/
def specifiedNetTaxExclusionGateway (law : Applicability)
    (amountWithinExcludedClass : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (amountWithinExcludedClass)

/-- T-0.1, s. 477.13. Requires determination of net tax in specified return. -/
def specifiedReturnNetTaxDuty (law : Applicability)
    (requiredReturnUnder47710 determinedSpecifiedNetTax : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (requiredReturnUnder47710 → determinedSpecifiedNetTax)

/-- T-0.1, s. 477.14. Requires prompt payment of claimed payable tax refund. -/
def specifiedNetTaxRefundPayment (law : Applicability)
    (validClaimForPayableRefund ministerPaysWithDueDispatch : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (validClaimForPayableRefund → ministerPaysWithDueDispatch)

/-- T-0.1, s. 477.15. Identifies foreign-currency supply subject to conversion for specified net tax. -/
def specifiedForeignCurrencyGateway (law : Applicability)
    (collectsUnder4776 supplyConsiderationInForeignCurrency : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (collectsUnder4776 ∧ supplyConsiderationInForeignCurrency)

/-- T-0.1, s. 477.16. Identifies eligible actors for specified credit or adjustment. -/
def specifiedRegistrantTaxAdjustmentGate (law : Applicability)
    (divisionIIRegistered generalRegistrantWith4101Election : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (divisionIIRegistered ∨ generalRegistrantWith4101Election)

/-- T-0.1, s. 477.17. Identifies Canadian recipient for specified supply rebate. -/
def residentRecipientSpecifiedRebateGateway (law : Applicability)
    (residentCanada recipientOfForeignSpecifiedSupply : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (residentCanada ∧ recipientOfForeignSpecifiedSupply)

/-- T-0.1, s. 477.18. Identifies supplies excluded from section 353.0.3 rebate. -/
def ordinaryIntangibleRebateBar (law : Applicability)
    (paidSection16Tax onSupplyWithin47717 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (paidSection16Tax ∧ onSupplyWithin47717)

/-- T-0.1, s. 477.18.1. Classifies taxes subject to broad refund or rebate bar. -/
def specifiedTaxRecoveryBarGateway (law : Applicability)
    (amountWithinSpecifiedRecoveryBar : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (amountWithinSpecifiedRecoveryBar)

/-- T-0.1, s. 477.18.2. Models excluded nonresident, nonregistrant category. -/
def specifiedRecipientExclusion (law : Applicability)
    (nonresidentQuebec notRegistrant : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (nonresidentQuebec ∧ notRegistrant)

/-- T-0.1, s. 477.18.3. Identifies classes subject to special registration. -/
def nonresidentOrPlatformRegistrationGate (law : Applicability)
    (nonresidentQuebec noBusinessSuppliesInQuebec coveredPlatform : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((nonresidentQuebec ∧ noBusinessSuppliesInQuebec) ∨ coveredPlatform)

/-- T-0.1, s. 477.18.4. Identifies qualifying sale made through platform. -/
def corporealPropertyPlatformDeemingGateway (law : Applicability)
    (qualifyingOrDesignatedCorporealSupply madeThroughCoveredPlatform : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingOrDesignatedCorporealSupply ∧ madeThroughCoveredPlatform)

/-- T-0.1, s. 477.18.5. Identifies participants subject to further legal deeming. -/
def excludedPlatformSupplierFollowOnGateway (law : Applicability)
    (deemedNotSupplierUnder477184 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deemedNotSupplierUnder477184)

/-- T-0.1, s. 477.18.6. Identifies warehouse service provider class. -/
def warehouseServiceReportingGate (law : Applicability)
    (notPrescribedPerson suppliesBusinessStorageService relevantGoods : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (notPrescribedPerson ∧ suppliesBusinessStorageService ∧ relevantGoods)

/-- T-0.1, s. 477.18.7. Identifies platform operators within reporting obligation. -/
def platformInformationReturnGateway (law : Applicability)
    (notPrescribedPerson registrantDuringCalendarYear distributionPlatformOperator : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (notPrescribedPerson ∧ registrantDuringCalendarYear ∧ distributionPlatformOperator)

/-- T-0.1, s. 477.18.8. Identifies classes subject to information-return duty. -/
def specifiedRegistrantsInformationReturnGateway (law : Applicability)
    (notPrescribedPerson divisionIIRegisteredOrRequired otherQualifyingPerson : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (notPrescribedPerson ∧ (divisionIIRegisteredOrRequired ∨ otherQualifyingPerson))

/-- T-0.1, s. 477.18.9. Models prohibition on supplying disallowed evidence for a consumer supply. -/
def consumerStatusEvidenceRestriction (law : Applicability)
    (consumerSupply gaveProhibitedEvidence : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (consumerSupply → ¬ gaveProhibitedEvidence)

/-- T-0.1, s. 477.19. Penalty is greater of $250 and half affected tax. -/
def specifiedRecipientEvasionPenalty (law : Applicability)
    (establishedStatutoryViolation : Prop)
    (affectedTax penalty : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (establishedStatutoryViolation ∧ penalty = greater 250 (affectedTax/2))

/-- T-0.1, s. 478. Identifies three tax-benefit categories. -/
def taxBenefitSelectedCategories (law : Applicability)
    (reducesTax avoidsTax defersTax : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (reducesTax ∨ avoidsTax ∨ defersTax)

/-- T-0.1, s. 479. Applies reasonable consequences to deny avoidance benefit. -/
def reasonableTaxBenefitDenial (law : Applicability)
    (avoidanceTransaction consequencesReasonablyDenyBenefit : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (avoidanceTransaction → consequencesReasonablyDenyBenefit)

/-- T-0.1, s. 480. Models benefit and bona fide purpose gateway. -/
def avoidanceTransactionGateway (law : Applicability)
    (directOrIndirectTaxBenefit partOfTaxBenefitSeries primarilyBonaFideNonTaxPurpose : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((directOrIndirectTaxBenefit ∨ partOfTaxBenefitSeries) ∧ ¬ primarilyBonaFideNonTaxPurpose)

/-- T-0.1, s. 481. Requires qualifying benefit and misuse or abuse for section 479. -/
def misuseOrAbuseRequirement (law : Applicability)
    (taxBenefitWithoutChapter misuseOrAbuse : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (taxBenefitWithoutChapter ∧ misuseOrAbuse)

/-- T-0.1, s. 482. Identifies determination of consequences despite other provisions. -/
def avoidanceRecharacterizationGateway (law : Applicability)
    (taxConsequencesUnder479 appropriateDetermination : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (taxConsequencesUnder479 ∧ appropriateDetermination)

/-- T-0.1, s. 483. Identifies other person potentially entitled to request adjustment. -/
def otherPersonAdjustmentRequestGateway (law : Applicability)
    (assessmentUnder479Sent anotherEligiblePerson : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (assessmentUnder479Sent ∧ anotherEligiblePerson)

/-- T-0.1, s. 484. Limits determination of consequences to statutory assessment route. -/
def assessmentOnlyForAvoidanceConsequences (law : Applicability)
    (consequencesUnderChapter determinedByProperAssessment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (consequencesUnderChapter → determinedByProperAssessment)

/-- T-0.1, s. 485. Requires prompt consideration of section 483 requests. -/
def ministerConsidersAdjustmentRequest (law : Applicability)
    (receivedRequestUnder483 considersPromptly : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (receivedRequestUnder483 → considersPromptly)

/-- T-0.1, s. 485.1. Identifies offence under designated regulatory provision. -/
def regulatoryOffenceGateway (law : Applicability)
    (regulationUnder677Paragraph22 violationDesignatedOffence : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (regulationUnder677Paragraph22 ∧ violationDesignatedOffence)

/-- T-0.1, s. 485.2. Identifies legal authority to take action in classified offence. -/
def regulatoryOffenceEnforcementGateway (law : Applicability)
    (offenceUnder4851 enforcementActorAuthorized : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (offenceUnder4851 ∧ enforcementActorAuthorized)

/-- T-0.1, s. 485.3. Models fine range for listed contraventions. -/
def invoiceOffenceFineRange (law : Applicability)
    (contravenes4254251Or42511 : Prop)
    (fine : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (contravenes4254251Or42511 ∧ 200 ≤ fine ∧ fine ≤ 5000)

/-- T-0.1, s. 486. Incorporates the referenced statutory definition of beer. -/
def beerIncorporatedDefinition (law : Applicability)
    (beerUnderReferencedAct : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (beerUnderReferencedAct)

/-- T-0.1, s. 487. Applies tax in cents per millilitre by beverage class. -/
def retailAlcoholSpecificTax (law : Applicability)
    (beer : Bool)
    (millilitres taxCents : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (taxCents = millilitres * (if beer then 63/1000 else 140/1000))

/-- T-0.1, s. 488. Identifies qualifying imported beverage transaction. -/
def importedAlcoholSpecificTaxGate (law : Applicability)
    (carriesOnBusinessOrOrdinarilyResidesQuebec bringsOrCausesAlcoholImport forUseOrConsumption : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (carriesOnBusinessOrOrdinarilyResidesQuebec ∧ bringsOrCausesAlcoholImport ∧ forUseOrConsumption)

/-- T-0.1, s. 488.1. Identifies user of untaxed alcohol in Québec. -/
def untaxedAlcoholUseGateway (law : Applicability)
    (usesOrConsumesInQuebec priorSpecificTaxPaid : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (usesOrConsumesInQuebec ∧ ¬ priorSpecificTaxPaid)

/-- T-0.1, s. 489.1. Identifies Québec-produced beer for special rate rule. -/
def quebecBeerReducedRateGateway (law : Applicability)
    (beerProducedInQuebec producerMeetsStatutoryConditions : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (beerProducedInQuebec ∧ producerMeetsStatutoryConditions)

/-- T-0.1, s. 490. Identifies exempt transactions under special alcohol tax. -/
def alcoholTaxExemptionGateway (law : Applicability)
    (transactionInListedExemption : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (transactionInListedExemption)

/-- T-0.1, s. 491. Identifies statutory exemption for qualifying import or consumption. -/
def alcoholImportExemptionExtent (law : Applicability)
    (taxUnder488Or4881 exemptExtent prescribedExemptionApplies : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (taxUnder488Or4881 ∧ exemptExtent ∧ prescribedExemptionApplies)

/-- T-0.1, s. 492. Requires vendor collection of specific tax as mandatary at sale. -/
def vendorCollectsSpecificTax (law : Applicability)
    (coveredVendorSale collectsAsMinisterMandatary : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredVendorSale → collectsAsMinisterMandatary)

/-- T-0.1, s. 492.1. Identifies vendor class for special exemption administration. -/
def firstNationsAlcoholExemptionVendorGate (law : Applicability)
    (vendorHoldsCertificate eligibleEstablishment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (vendorHoldsCertificate ∧ eligibleEstablishment)

/-- T-0.1, s. 492.2. Identifies qualifying applicant and filing requirement. -/
def firstNationsProgramCertificateApplication (law : Applicability)
    (firstNationsMember submittedRequiredApplication : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (firstNationsMember ∧ submittedRequiredApplication)

/-- T-0.1, s. 493. Prohibits sales by covered roles without certificate. -/
def alcoholSaleCertificateRequirement (law : Applicability)
    (coveredSeller sellsAlcoholInQuebec certificateIssued : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((coveredSeller ∧ sellsAlcoholInQuebec) → certificateIssued)

/-- T-0.1, s. 494. Requires account of specific tax collected. -/
def alcoholVendorAccountingDuty (law : Applicability)
    (vendor maintainsSpecificTaxAccount : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (vendor → maintainsSpecificTaxAccount)

/-- T-0.1, s. 494.0.1. Identifies reserve retail sale and date gate under special reporting. -/
def reserveAlcoholRetailGateway (law : Applicability)
    (vendor reserveRetailSale withinMinisterPeriod onPremisesConsumption : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (vendor ∧ reserveRetailSale ∧ withinMinisterPeriod ∧ ¬ onPremisesConsumption)

/-- T-0.1, s. 495. Requires purchaser accounting at sale if vendor did not collect. -/
def purchaserAccountsForUncollectedAlcoholTax (law : Applicability)
    (vendorDidNotCollect purchaserAccountsAtSale : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (vendorDidNotCollect → purchaserAccountsAtSale)

/-- T-0.1, s. 496. Classifies ordinary Québec alcoholic beverage seller as collection officer. -/
def alcoholSellerCollectionOfficerGateway (law : Applicability)
    (sellsAlcoholInQuebec specifiedException : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (sellsAlcoholInQuebec ∧ ¬ specifiedException)

/-- T-0.1, s. 497. Collection officer must collect amount equal to specific tax. -/
def registeredCollectionOfficerAmount (law : Applicability)
    (registeredCollectionOfficer : Prop)
    (specificTax amountCollected : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (registeredCollectionOfficer ∧ amountCollected = specificTax)

end QuebecLaw.QuebecSalesTax.Provisions1521To1660
