import Std

namespace QuebecLaw.TaxationAct.Provisions281To380

/-- Applicability is independently established for the event and legal text. -/
structure Applicability where
  verifiedTextForEvent : Prop
  verifiedTemporalAndPlanScope : Prop

def Applicability.verified (a : Applicability) : Prop :=
  a.verifiedTextForEvent ∧ a.verifiedTemporalAndPlanScope

/-- Section 21.35.1. QST refund or rebate treatment for Part I, excluding the expressly excepted sections. -/
def qstRefundPartTreatment (a : Applicability) (claimedInputRefundOrRebate prescribedException purposesOfCoveredPart : Prop) : Prop :=
  a.verified ∧ (claimedInputRefundOrRebate ∧ ¬ prescribedException ∧ purposesOfCoveredPart)

/-- Section 21.36. Special federal input tax credit treatment for covered vehicles. -/
def federalVehicleTaxCreditScope (a : Applicability) (eligibleVehicle federalInputTaxCredit statutoryConditions : Prop) : Prop :=
  a.verified ∧ (eligibleVehicle ∧ federalInputTaxCredit ∧ statutoryConditions)

/-- Section 21.36.1. Special QST input tax refund treatment for covered vehicles. -/
def quebecVehicleTaxRefundScope (a : Applicability) (eligibleVehicle quebecInputTaxRefund statutoryConditions : Prop) : Prop :=
  a.verified ∧ (eligibleVehicle ∧ quebecInputTaxRefund ∧ statutoryConditions)

/-- Section 21.36.2. Deemed federal credit claimed in reporting period containing assessment. -/
def federalCreditAssessmentReportingPeriod (a : Applicability) (deemedCreditUnderExcise296_5 periodContainsAssessment : Prop) : Prop :=
  a.verified ∧ (deemedCreditUnderExcise296_5 ∧ periodContainsAssessment)

/-- Section 21.36.3. Deemed QST refund claimed in period containing allocation assessment. -/
def quebecRefundAssessmentReportingPeriod (a : Applicability) (deemedRefundUnderTaxAdministration305 periodContainsAllocationAssessment : Prop) : Prop :=
  a.verified ∧ (deemedRefundUnderTaxAdministration305 ∧ periodContainsAllocationAssessment)

/-- Section 21.37. Tax treatment of statutory addition to federal net tax at relevant time. -/
def federalNetTaxAddition (a : Applicability) (amountAddedToFederalNetTax meetsCoveredEvent : Prop) : Prop :=
  a.verified ∧ (amountAddedToFederalNetTax ∧ meetsCoveredEvent)

/-- Section 21.38. Tax treatment of statutory addition to QST net tax. -/
def quebecNetTaxAddition (a : Applicability) (amountAddedToQuebecNetTax meetsCoveredEvent : Prop) : Prop :=
  a.verified ∧ (amountAddedToQuebecNetTax ∧ meetsCoveredEvent)

/-- Section 21.43. Acquired after December 31, 2005 and meets statutory conditions for qualifying trust annuity. -/
def qualifyingTrustAnnuityDate (a : Applicability) (acquiredDate : Nat)  (qualifyingAnnuityConditions : Prop) : Prop :=
  a.verified ∧ (20051231 < acquiredDate ∧ qualifyingAnnuityConditions)

/-- Section 22. Individual final-day residency or corporate establishment during year triggers section 22. -/
def generalQuebecIncomeTaxConnection (a : Applicability) (individualResidentOnLastDay corporationWithQuebecEstablishmentDuringYear : Prop) : Prop :=
  a.verified ∧ (individualResidentOnLastDay ∨ corporationWithQuebecEstablishmentDuringYear)

/-- Section 23. For section 22 deem last day to be last day resident in Canada. -/
def lastDayUponCeasingResidence (a : Applicability) (lastDayResident deemedLastDay : Nat)  (ceasedCanadianResidenceDuringYear : Prop) : Prop :=
  a.verified ∧ (ceasedCanadianResidenceDuringYear ∧ deemedLastDay = lastDayResident)

/-- Section 24. Section 22 individual taxable income uses income, statutory additions and deductions. -/
def individualTaxableIncome (a : Applicability) (income additions deductions taxable : Nat)  (individualUnder22 : Prop) : Prop :=
  a.verified ∧ (individualUnder22 ∧ taxable = income + additions - deductions)

/-- Section 25. Canadian resident outside Québec with Québec business is taxable in Québec. -/
def outsideQuebecResidentBusinessTax (a : Applicability) (individual residentInCanadaOutsideQuebecOnLastDay carriedOnQuebecBusinessDuringYear : Prop) : Prop :=
  a.verified ∧ (individual ∧ residentInCanadaOutsideQuebecOnLastDay ∧ carriedOnQuebecBusinessDuringYear)

/-- Section 26. Covered Québec sources for nonresident individual, including prior-year statutory routes. -/
def nonResidentQuebecSourceConnection (a : Applicability) (notResidentInCanadaDuringYear employedInQuebec carriedOnQuebecBusiness disposedTaxableQuebecProperty : Prop) : Prop :=
  a.verified ∧ (notResidentInCanadaDuringYear ∧ (employedInQuebec ∨ carriedOnQuebecBusiness ∨ disposedTaxableQuebecProperty))

/-- Section 26.1. Section 22 corporation taxable income uses income, statutory additions and deductions. -/
def corporateTaxableIncome (a : Applicability) (income additions deductions taxable : Nat)  (corporationUnder22 : Prop) : Prop :=
  a.verified ∧ (corporationUnder22 ∧ taxable = income + additions - deductions)

/-- Section 27. Tax on taxable Québec property disposed of by nonresident corporation outside section 22. -/
def nonResidentCorporateDisposal (a : Applicability) (corporation outsideSection22 notCanadianResident disposedTaxableQuebecProperty : Prop) : Prop :=
  a.verified ∧ (corporation ∧ outsideSection22 ∧ notCanadianResident ∧ disposedTaxableQuebecProperty)

/-- Section 28. Selected arithmetic stages adding source income and net gains and subtracting allowable deductions and losses. -/
def generalIncomeAggregation (a : Applicability) (incomeAggregate netCapitalGains applicableDeductions applicableLosses positiveIncome : Nat) : Prop :=
  a.verified ∧ (positiveIncome = incomeAggregate + netCapitalGains - applicableDeductions - applicableLosses)

/-- Section 28.1. Income deemed nil if amount under section 28 is zero or negative. -/
def zeroIncomeDeeming (a : Applicability) (income : Int) : Prop :=
  a.verified ∧ (income ≤ 0)

/-- Section 29. Compute income or loss from individual sources or places using applicable allocation. -/
def sourcewiseIncomeComputation (a : Applicability) (specificSourceOrPlace allocateApplicableInclusionsAndDeductions : Prop) : Prop :=
  a.verified ∧ (specificSourceOrPlace → allocateApplicableInclusionsAndDeductions)

/-- Section 31. Qualified federal deduction recognized unless prescribed exception. -/
def importedTaxDeductionScope (a : Applicability) (deductionAllowedUnderSpecifiedFederalProvision exceptionPrescribed : Prop) : Prop :=
  a.verified ∧ (deductionAllowedUnderSpecifiedFederalProvision ∧ ¬ exceptionPrescribed)

/-- Section 31.1. Annual indexing of specified amounts for tax years after 2007. -/
def indexAnnualAmounts (a : Applicability) (taxYear : Nat)  (indexedUsingApplicableMethod : Prop) : Prop :=
  a.verified ∧ (2007 < taxYear ∧ indexedUsingApplicableMethod)

/-- Section 32. Employment income includes salary, wages, other remuneration and gratuities received. -/
def employmentIncomeInclusion (a : Applicability) (salaryWagesOtherRemunerationOrGratuity receivedDuringYear fromOfficeOrEmployment : Prop) : Prop :=
  a.verified ∧ (salaryWagesOtherRemunerationOrGratuity ∧ receivedDuringYear ∧ fromOfficeOrEmployment)

/-- Section 33. Compute employment loss through adapted income rules. -/
def employmentLossCalculation (a : Applicability) (lossFromOfficeOrEmployment appliesIncomeRulesWithNecessaryModifications : Prop) : Prop :=
  a.verified ∧ (lossFromOfficeOrEmployment ∧ appliesIncomeRulesWithNecessaryModifications)

/-- Section 34. Payments from employer during employment presumed service remuneration. -/
def employmentPaymentPresumption (a : Applicability) (receivedFromEmployer whileEmployedByPayer : Prop) : Prop :=
  a.verified ∧ (receivedFromEmployer ∧ whileEmployedByPayer)

/-- Section 35. Rebut remuneration presumption by statutory evidence independent of agreement form. -/
def rebutEmploymentPaymentPresumption (a : Applicability) (evidencePaymentNotForServices : Prop) : Prop :=
  a.verified ∧ (evidencePaymentNotForServices)

/-- Section 35.1. Employment inclusion route for qualifying year-end receivables. -/
def yearEndCoveredReceivable (a : Applicability) (coveredAmountReceivableAtYearEnd excludedSection37Amount : Prop) : Prop :=
  a.verified ∧ (coveredAmountReceivableAtYearEnd ∧ ¬ excludedSection37Amount)

/-- Section 36. Include relevant amounts received or benefited from in relation to employment. -/
def employmentBenefitsGeneralInclusion (a : Applicability) (receivesOrBenefitsDuringYear becauseOfEmployment inclusionRequired : Prop) : Prop :=
  a.verified ∧ (receivesOrBenefitsDuringYear ∧ becauseOfEmployment → inclusionRequired)

/-- Section 37. Board, lodging and other covered employment benefits included at value. -/
def benefitsInKindInclusion (a : Applicability) (boardLodgingOrOtherBenefit becauseOrInCourseOfEmployment : Prop) : Prop :=
  a.verified ∧ (boardLodgingOrOtherBenefit ∧ becauseOrInCourseOfEmployment)

/-- Section 37.0.1. Deemed employment benefit upon qualifying secured obligation. -/
def obligationSecurityDeemedBenefit (a : Applicability) (debtObligationSecured inRelationToEmployment coveredSecurityArrangement : Prop) : Prop :=
  a.verified ∧ (debtObligationSecured ∧ inRelationToEmployment ∧ coveredSecurityArrangement)

/-- Section 37.0.1.1. Value the benefit under insured or uninsured route based on verified coverage, using relevant statutory amounts. -/
def insuranceBenefitRoute (a : Applicability) (insuredPlanAmount uninsuredPlanAmount benefit : Nat)  (employmentInsuranceScope coverageThroughInsurer : Prop) : Prop :=
  a.verified ∧ (employmentInsuranceScope ∧ ((coverageThroughInsurer → benefit = insuredPlanAmount) ∧ (¬ coverageThroughInsurer → benefit = uninsuredPlanAmount)))

/-- Section 37.0.1.2. Insured component uses the specified individual and collective coverage allocation. -/
def insuredPlanBenefitCalculation (a : Applicability) (amountUnder3711A insuredCoverage applicableComponentsVerified : Prop) : Prop :=
  a.verified ∧ (amountUnder3711A ∧ insuredCoverage ∧ applicableComponentsVerified)

/-- Section 37.0.1.3. Specific component of insured plan calculation evaluated under section 37.0.1.3. -/
def coveredInsuranceComponent (a : Applicability) (amountUnder3712Bii verifiedAllocation : Prop) : Prop :=
  a.verified ∧ (amountUnder3712Bii ∧ verifiedAllocation)

/-- Section 37.0.1.4. Uninsured component established from covered plan cost and adjustments. -/
def uninsuredPlanBenefitCalculation (a : Applicability) (amountUnder3711B uninsuredCoverage applicableComponentsVerified : Prop) : Prop :=
  a.verified ∧ (amountUnder3711B ∧ uninsuredCoverage ∧ applicableComponentsVerified)

/-- Section 37.0.1.5. Define attribution of covered benefit portion to Québec health cost. -/
def quebecHealthCostComponent (a : Applicability) (benefitRelatesToProvincialHealthCost verifiedAttribution : Prop) : Prop :=
  a.verified ∧ (benefitRelatesToProvincialHealthCost ∧ verifiedAttribution)

/-- Section 37.0.1.6. Special insurance attribution rules for identical coverage within and outside Québec jurisdiction. -/
def identicalInsuranceCoverage (a : Applicability) (identicalCoverage quebecAndOtherJurisdictions : Prop) : Prop :=
  a.verified ∧ (identicalCoverage ∧ quebecAndOtherJurisdictions)

/-- Section 37.0.2. Include Chapter III deductible-expense allowance or reimbursement except where otherwise counted. -/
def expenseAllowanceInclusion (a : Applicability) (receivedAllowanceOrReimbursement wouldOtherwiseBeDeductibleUnderChapterIII alreadyIncludedOrTakenIntoAccount : Prop) : Prop :=
  a.verified ∧ (receivedAllowanceOrReimbursement ∧ wouldOtherwiseBeDeductibleUnderChapterIII ∧ ¬ alreadyIncludedOrTakenIntoAccount)

/-- Section 37.0.3. Selected inclusion for overtime meals or ordinary residence-to-work transport indemnity. -/
def overtimeMealOrTransportIndemnity (a : Applicability) (receivedInYear overtimeDuties mealOrOrdinaryResidenceTransportIndemnity : Prop) : Prop :=
  a.verified ∧ (receivedInYear ∧ overtimeDuties ∧ mealOrOrdinaryResidenceTransportIndemnity)

/-- Section 37.0.4. Include qualifying payment under public compensation plan. -/
def publicCompensationPaymentInclusion (a : Applicability) (receivedFromEmployerInYear underPublicCompensationPlan failsReplacementClassificationOnlyBecauseEmployerCannotBeReimbursed : Prop) : Prop :=
  a.verified ∧ (receivedFromEmployerInYear ∧ underPublicCompensationPlan ∧ failsReplacementClassificationOnlyBecauseEmployerCannotBeReimbursed)

/-- Section 37.1. Include amount deemed under specified non-arm’s-length employment provision. -/
def deemedEmployeeBenefitInclusion (a : Applicability) (individualUnder487_1 amountDeemedUnderApplicableProvision : Prop) : Prop :=
  a.verified ∧ (individualUnder487_1 ∧ amountDeemedUnderApplicableProvision)

/-- Section 37.1.1. Employment-related residence financing assistance is deemed benefit when conditions met. -/
def financingAssistanceEmploymentBenefit (a : Applicability) (assistanceForCoveredResidenceFinancing becauseOrInCourseOfEmployment : Prop) : Prop :=
  a.verified ∧ (assistanceForCoveredResidenceFinancing ∧ becauseOrInCourseOfEmployment)

/-- Section 37.1.2. Eligibility depends on designated residence and eligible relocation. -/
def eligibleHousingLossDefinition (a : Applicability) (housingLoss eligibleRelocation designatedResidence : Prop) : Prop :=
  a.verified ∧ (housingLoss ∧ eligibleRelocation ∧ designatedResidence)

/-- Section 37.1.3. Non-eligible housing loss compensation deemed employment benefit. -/
def nonEligibleHousingLossBenefit (a : Applicability) (paidForNonEligibleLoss coveredRecipient connectionToEmployment : Prop) : Prop :=
  a.verified ∧ (paidForNonEligibleLoss ∧ coveredRecipient ∧ connectionToEmployment)

/-- Section 37.1.4. Half of cumulative eligible loss compensation over $15,000 less prior inclusions, before rounding. -/
def eligibleHousingLossTaxablePortion (a : Applicability) (cumulativePaidCents priorIncludedCents currentBenefitCents : Nat) : Prop :=
  a.verified ∧ (2 * currentBenefitCents = cumulativePaidCents - 1500000 - 2 * priorIncludedCents)

/-- Section 37.1.5. Annual benefit on non-excluded special occasion gifts reduced by lesser of qualifying gift value and $500. -/
def specialOccasionGiftBenefit (a : Applicability) (otherwiseValue qualifyingGiftAggregate benefitCents : Nat) : Prop :=
  a.verified ∧ (benefitCents = otherwiseValue - min 50000 qualifyingGiftAggregate)

/-- Section 37.2. Special section 37 treatment for employer disability top-up. -/
def topUpDisabilityBenefitTreatment (a : Applicability) (topUpDisabilityPaymentUnder4302 employerOrFormerEmployer meetsExclusionConditions : Prop) : Prop :=
  a.verified ∧ (topUpDisabilityPaymentUnder4302 ∧ employerOrFormerEmployer ∧ meetsExclusionConditions)

/-- Section 38. Exclude benefits derived from employer contributions to specified plans, subject to exceptions. -/
def eligiblePlanContributionBenefitsExcluded (a : Applicability) (derivedFromEmployerContributions coveredPlan exceptionApplies : Prop) : Prop :=
  a.verified ∧ (derivedFromEmployerContributions ∧ coveredPlan ∧ ¬ exceptionApplies)

/-- Section 38.1. Exclude qualifying employer transit benefit. -/
def employerTransitPassBenefitExcluded (a : Applicability) (fromEmployer qualifyingTransitPass applicableReimbursementConditions : Prop) : Prop :=
  a.verified ∧ (fromEmployer ∧ qualifyingTransitPass ∧ applicableReimbursementConditions)

/-- Section 38.2. Exclude qualifying employer shared transportation used before January 1, 2028. -/
def sharedTransitBenefitExcluded (a : Applicability) (useDateKey : Nat)  (employerService employerEligibleFor15610Deduction : Prop) : Prop :=
  a.verified ∧ (useDateKey < 20280101 ∧ employerService ∧ employerEligibleFor15610Deduction)

/-- Section 38.3. Specified insurance benefits included despite general section 38(b) exclusion. -/
def specialInsuranceBenefitIncluded (a : Applicability) (wouldOtherwiseBeExcludedUnder38B specifiedInsuranceBenefit : Prop) : Prop :=
  a.verified ∧ (wouldOtherwiseBeExcludedUnder38B ∧ specifiedInsuranceBenefit)

/-- Section 39. Exclude qualifying statutory expense allowances. -/
def statutoryExpenseAllowanceExcluded (a : Applicability) (travelPersonalOrLivingAllowance expresslyEstablishedByCoveredLaw eligibleRecipient : Prop) : Prop :=
  a.verified ∧ (travelPersonalOrLivingAllowance ∧ expresslyEstablishedByCoveredLaw ∧ eligibleRecipient)

/-- Section 39.2. Legislator’s qualifying statutory expense allowance excluded to extent permitted. -/
def legislativeMemberAllowance (a : Applicability) (assemblyOrProvincialLegislatureMember qualifyingLegislativeAllowance : Prop) : Prop :=
  a.verified ∧ (assemblyOrProvincialLegislatureMember ∧ qualifyingLegislativeAllowance)

/-- Section 39.3. Qualified municipal office-holders’ expense allowances subject to exclusion. -/
def municipalOfficeExpenseAllowance (a : Applicability) (electedOrAppointedCoveredMunicipalOffice eligibleExpenseAllowance : Prop) : Prop :=
  a.verified ∧ (electedOrAppointedCoveredMunicipalOffice ∧ eligibleExpenseAllowance)

/-- Section 39.4. Qualified regional and Kativik councillors’ allowance exclusion. -/
def regionalCouncilExpenseAllowance (a : Applicability) (rcmOrKativikCouncilMember coveredTravelOrOtherAllowance : Prop) : Prop :=
  a.verified ∧ (rcmOrKativikCouncilMember ∧ coveredTravelOrOtherAllowance)

/-- Section 39.4.1. Eligible representative office expense allowance in nonprofit organization. -/
def representativeNonprofitExpenseAllowance (a : Applicability) (representativeElectedOrAppointed nonprofitBody verifiedQualifyingExpenseAllowance : Prop) : Prop :=
  a.verified ∧ (representativeElectedOrAppointed ∧ nonprofitBody ∧ verifiedQualifyingExpenseAllowance)

/-- Section 39.5. Exclude qualifying part-time employment travel allowances. -/
def partTimeEmployeeTravelAllowance (a : Applicability) (partTimeEmployment armLengthEmployer eligibleTravel : Prop) : Prop :=
  a.verified ∧ (partTimeEmployment ∧ armLengthEmployer ∧ eligibleTravel)

/-- Section 39.6. Exclude eligible allowance from specified public employer. -/
def publicEmploymentAllowance (a : Applicability) (governmentMunicipalOrPublicEmployer qualifyingEligibleAllowance : Prop) : Prop :=
  a.verified ∧ (governmentMunicipalOrPublicEmployer ∧ qualifyingEligibleAllowance)

/-- Section 40. Exclude reasonable allowance for covered work travel. -/
def reasonableWorkTravelAllowance (a : Applicability) (reasonableAllowance fromEmployer coveredEmploymentTravel : Prop) : Prop :=
  a.verified ∧ (reasonableAllowance ∧ fromEmployer ∧ coveredEmploymentTravel)

/-- Section 40.1. Selected mileage-only and separate-reimbursement conditions of allowance reasonableness. -/
def motorVehicleAllowanceReasonableness (a : Applicability) (motorVehicleAllowance basedOnlyOnEmploymentKilometres separateReimbursement notPermittedException : Prop) : Prop :=
  a.verified ∧ (motorVehicleAllowance ∧ basedOnlyOnEmploymentKilometres ∧ ¬ (separateReimbursement ∧ notPermittedException))

/-- Section 41. Standby benefit reduced by eligible reimbursements. -/
def automobileStandbyBenefit (a : Applicability) (reasonableStandbyValue eligibleReimbursement taxableAmount : Nat)  (employerOrRelatedPersonMadeAvailable : Prop) : Prop :=
  a.verified ∧ (employerOrRelatedPersonMadeAvailable ∧ taxableAmount = reasonableStandbyValue - eligibleReimbursement)

/-- Section 41.0.1. Standby charge determination uses availability and applicable formula. -/
def reasonableStandbyValueScope (a : Applicability) (automobileMadeAvailable usedVerifiedAvailableDays computedUsingApplicableFormula : Prop) : Prop :=
  a.verified ∧ (automobileMadeAvailable ∧ usedVerifiedAvailableDays ∧ computedUsingApplicableFormula)

/-- Section 41.0.2. Special standby valuation route for employees principally selling or leasing automobiles. -/
def automobileSalesEmploymentSpecialCalculation (a : Applicability) (principallySellsOrLeases employerOwnsAndMakesAvailable applicableElectionFacts : Prop) : Prop :=
  a.verified ∧ (principallySellsOrLeases ∧ employerOwnsAndMakesAvailable ∧ applicableElectionFacts)

/-- Section 41.1.1. Include amount from A minus B formula for employer-paid personal use, with independently established values. -/
def automobileOperatingBenefitFormula (a : Applicability) (basis reimbursement taxable : Nat)  (standbyValueDetermined personalOperationPaidByCoveredPayor : Prop) : Prop :=
  a.verified ∧ (standbyValueDetermined ∧ personalOperationPaidByCoveredPayor ∧ taxable = basis - reimbursement)

/-- Section 41.1.2. Employment inclusion for covered personal vehicle operating benefit. -/
def automobileOperatingBenefit (a : Applicability) (employerOrRelatedPersonPaysOperatingCost personalOperation satisfiesInclusionConditions : Prop) : Prop :=
  a.verified ∧ (employerOrRelatedPersonPaysOperatingCost ∧ personalOperation ∧ satisfiesInclusionConditions)

/-- Section 41.1.3. Qualified police or fire vehicles excluded under directive and identification or special-equipment conditions. -/
def emergencyServiceVehicleBenefitExcluded (a : Applicability) (policeOrFireMember employerProvidedVehicle writtenDirectiveLimitsPersonalUse requiresReturnOnExtendedAbsence identifiedOrSpeciallyEquipped : Prop) : Prop :=
  a.verified ∧ (policeOrFireMember ∧ employerProvidedVehicle ∧ writtenDirectiveLimitsPersonalUse ∧ requiresReturnOnExtendedAbsence ∧ identifiedOrSpeciallyEquipped)

/-- Section 41.1.4. Required automobile use information for vehicle outside police and fire exception. -/
def automobileInformationDuty (a : Applicability) (employerProvidedAutomobile policeFireException suppliesRequiredInformation : Prop) : Prop :=
  a.verified ∧ (employerProvidedAutomobile ∧ ¬ policeFireException → suppliesRequiredInformation)

/-- Section 41.1.5. Required information includes total days automobile made available. -/
def automobileAvailabilityInformation (a : Applicability) (daysMadeAvailable reportedDays : Nat) : Prop :=
  a.verified ∧ (reportedDays = daysMadeAvailable)

/-- Section 41.3. Applicable taxes included where purchase or lease cost enters valuation. -/
def includeTaxesInBenefitCost (a : Applicability) (propertyServiceOrLeaseCostUsedInBenefitValue includeApplicableTaxes : Prop) : Prop :=
  a.verified ∧ (propertyServiceOrLeaseCostUsedInBenefitValue → includeApplicableTaxes)

/-- Section 41.4. Parking value is excluded from motor vehicle benefit calculation in this division. -/
def vehicleParkingExcluded (a : Applicability) (vehicleBenefitCalculation parkingValue : Prop) : Prop :=
  a.verified ∧ (vehicleBenefitCalculation ∧ parkingValue)

/-- Section 42. Special employment benefit exclusion only if no entitlement to section 737.25 deduction. -/
def employmentBenefitExclusionWithout73725 (a : Applicability) (notEntitledTo73725 employerBenefitMeetsConditions : Prop) : Prop :=
  a.verified ∧ (notEntitledTo73725 ∧ employerBenefitMeetsConditions)

/-- Section 42.0.1. Eligible disability-related work transportation, parking or qualifying attendant assistance excluded. -/
def disabilityEmploymentBenefitExclusion (a : Applicability) (reasonableTransportAndParking blindOrQualifyingMobilityImpairment attendantAssistance satisfies752_0_14 : Prop) : Prop :=
  a.verified ∧ ((reasonableTransportAndParking ∧ blindOrQualifyingMobilityImpairment) ∨ (attendantAssistance ∧ satisfies752_0_14))

/-- Section 42.6. Regulated establishment requires qualifying Québec premises, offering and no statutory exclusion. -/
def regulatedEstablishmentDefinition (a : Applicability) (premisesInQuebec speciallyLaidOut providesCoveredLodgingOrFood excludedUnder427 : Prop) : Prop :=
  a.verified ∧ (premisesInQuebec ∧ speciallyLaidOut ∧ providesCoveredLodgingOrFood ∧ ¬ excludedUnder427)

/-- Section 42.7. Excludes Québec places with specified principal activities. -/
def excludeSpecifiedEstablishment (a : Applicability) (placeInQuebec coveredExcludedPrimaryActivity : Prop) : Prop :=
  a.verified ∧ (placeInQuebec ∧ coveredExcludedPrimaryActivity)

/-- Section 42.8. Include actual or deemed tip amounts, subject to qualifying tip-sharing exclusion. -/
def tipIncomeInclusion (a : Applicability) (tipsReceivedOrEnjoyed employerDeemedPaid remittedUnderQualifyingTipSharing : Prop) : Prop :=
  a.verified ∧ ((tipsReceivedOrEnjoyed ∨ employerDeemedPaid) ∧ ¬ remittedUnderQualifyingTipSharing)

/-- Section 42.10. Include tips attributed in tax year under section 42.11. -/
def attributedTipsInIncome (a : Applicability) (tipsAttributedUnder4211 attributedInTaxYear : Prop) : Prop :=
  a.verified ∧ (tipsAttributedUnder4211 ∧ attributedInTaxYear)

/-- Section 42.11. Ordinary attributed amount equals positive difference between 8% of attributable sales and relevant tips. -/
def ordinaryTipAttribution (a : Applicability) (tippableSales declaredTippableTips attributedCents : Nat)  (employeeCovered : Prop) : Prop :=
  a.verified ∧ (employeeCovered ∧ 100 * attributedCents = 8 * tippableSales - 100 * declaredTippableTips)

/-- Section 42.12. Section 42.11 does not apply in defined predominant sales category. -/
def tipAttributionException (a : Applicability) (coveredEmploymentDuties qualifiesForAlmostAllStatutorySalesException : Prop) : Prop :=
  a.verified ∧ (coveredEmploymentDuties ∧ qualifiesForAlmostAllStatutorySalesException)

/-- Section 42.13. General pay-period attribution for tippable sales. -/
def tippableSalePayPeriod (a : Applicability) (tippableSale occurredInPayPeriod exceptionApplies : Prop) : Prop :=
  a.verified ∧ (tippableSale ∧ occurredInPayPeriod ∧ ¬ exceptionApplies)

/-- Section 42.14. Operator filing for individuals performing covered duties as non-employees. -/
def operatorTipsReportingForNonEmployee (a : Applicability) (operatesRegulatedEstablishment performsCoveredDuties notEmployee requiredInformationDeclared : Prop) : Prop :=
  a.verified ∧ (operatesRegulatedEstablishment ∧ performsCoveredDuties ∧ notEmployee → requiredInformationDeclared)

/-- Section 42.15. Minister may determine applicable percentage below 8%. -/
def reducedTipPercentage (a : Applicability) (rateBasisPoints : Nat)  (ministerDetermined forCoveredEstablishmentOrClass : Prop) : Prop :=
  a.verified ∧ (ministerDetermined ∧ forCoveredEstablishmentOrClass ∧ rateBasisPoints < 800)

/-- Section 43. Include covered periodic income-replacement benefit. -/
def periodicIncomeLossBenefit (a : Applicability) (periodicPayments lossOfEmploymentRemuneration coveredEmployerSupportedPlan : Prop) : Prop :=
  a.verified ∧ (periodicPayments ∧ lossOfEmploymentRemuneration ∧ coveredEmployerSupportedPlan)

/-- Section 43.0.1. Special application of section 43 to qualifying disability top-up. -/
def topUpDisabilitySection43Treatment (a : Applicability) (topUpPaymentUnder4302 coveredPaymentRoute : Prop) : Prop :=
  a.verified ∧ (topUpPaymentUnder4302 ∧ coveredPaymentRoute)

/-- Section 43.0.2. Define disability policy as group policy providing periodic remuneration replacement. -/
def disabilityPolicyDefinition (a : Applicability) (groupDisabilityPolicy periodicPayments replacesEmploymentRemunerationLoss : Prop) : Prop :=
  a.verified ∧ (groupDisabilityPolicy ∧ periodicPayments ∧ replacesEmploymentRemunerationLoss)

/-- Section 43.1. Multi-employer insurance plan includes statutorily applicable coverage meeting additional conditions. -/
def multiEmployerPlanDefinition (a : Applicability) (insuranceOfPersons applicableByLawRegulationOrOrder meetsMultiEmployerConditions : Prop) : Prop :=
  a.verified ∧ (insuranceOfPersons ∧ applicableByLawRegulationOrOrder ∧ meetsMultiEmployerConditions)

/-- Section 43.2. Include reasonably attributable individual portion of multi-employer plan benefit. -/
def multiEmployerBenefitInclusion (a : Applicability) (multiEmployerPlan benefitAttributedToIndividual verifiedPortion : Prop) : Prop :=
  a.verified ∧ (multiEmployerPlan ∧ benefitAttributedToIndividual ∧ verifiedPortion)

end QuebecLaw.TaxationAct.Provisions281To380
