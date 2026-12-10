namespace QuebecLaw.TaxationAct.Provisions5581To5790

/-- Verify the controlling legal edition, dates and historical or transitional applicability. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 1029.8.21.16.25. Models first-paragraph exception to the contribution bar for verified expenditures made to carry out the work. -/
def thirdPartyContributionExpenseException (c : Context)
    (coveredConsideration otherwiseEligible qualifyingWorkPaidByEveryContributor : Prop)
    : Prop :=
  c.sectionApplies "1029.8.21.16.25" ∧
    (coveredConsideration ∧ otherwiseEligible ∧ qualifyingWorkPaidByEveryContributor)

/-- Section 1029.8.21.16.26. Models the denial for project contributions affecting listed wages or consideration. -/
def projectContributionBarsDeemedPayment (c : Context)
    (listedProjectWagesOrConsideration contributionFromCoveredSource obtainedOrEntitledOrExpectedOrDeemed : Prop)
    : Prop :=
  c.sectionApplies "1029.8.21.16.26" ∧
    (listedProjectWagesOrConsideration ∧ contributionFromCoveredSource ∧ obtainedOrEntitledOrExpectedOrDeemed)

/-- Section 1029.8.21.16.27. Models the business-presence anti-avoidance deeming and partnership exception. -/
def artificialBusinessPresenceDenied (c : Context)
    (quebecBusinessFromArrangement reasonableCreditPurpose nonspecifiedPartnerByArrangement : Prop)
    : Prop :=
  c.sectionApplies "1029.8.21.16.27" ∧
    (quebecBusinessFromArrangement ∧ reasonableCreditPurpose ∧ ¬ nonspecifiedPartnerByArrangement)

/-- Section 1029.8.21.16.28. Models the business nexus deeming for activity connected with an active related corporation. -/
def affiliatedBusinessActivitiesAttributed (c : Context)
    (relatedOtherwiseThanSection20bRight activelyEngagedAtPayment activitiesRelatedToOtherBusiness : Prop)
    : Prop :=
  c.sectionApplies "1029.8.21.16.28" ∧
    (relatedOtherwiseThanSection20bRight ∧ activelyEngagedAtPayment ∧ activitiesRelatedToOtherBusiness)

/-- Section 1029.8.21.16.29. Models reading taxpayer in section 222(3) as partnership for the classification purpose. -/
def partnershipResearchReferenceSubstitution (c : Context)
    (workByOrForPartnership divisionClassificationPurpose : Prop)
    : Prop :=
  c.sectionApplies "1029.8.21.16.29" ∧
    (workByOrForPartnership ∧ divisionClassificationPurpose)

/-- Section 1029.8.21.16.30. Models displacement of both deemed payment routes for the specified excluded expenditure. -/
def excludedResearchOutlayCreditBar (c : Context)
    (outlayDeemedExcludedBy2300005 : Prop)
    : Prop :=
  c.sectionApplies "1029.8.21.16.30" ∧
    (outlayDeemedExcludedBy2300005)

/-- Section 1029.8.21.16.31. Models the two legal exclusions and the platform-specific exceptions. -/
def restrictedContentOutlayCreditBar (c : Context)
    (coveredTitle coveredPlatform substantiallyAllOtherContent reasonableMeasuresEstablished : Prop)
    : Prop :=
  c.sectionApplies "1029.8.21.16.31" ∧
    (coveredTitle ∨ (coveredPlatform ∧ ¬ substantiallyAllOtherContent ∧ ¬ reasonableMeasuresEstablished))

/-- Section 1029.8.21.17. Models college technology centre eligibility. -/
def authorizedCollegeTechnologyCentreDefinition (c : Context)
    (collegeTechnologyCentre authorizedUnderC29 : Prop)
    : Prop :=
  c.sectionApplies "1029.8.21.17" ∧
    (collegeTechnologyCentre ∧ authorizedUnderC29)

/-- Section 1029.8.21.22. Models direct balance-due-day credit before the cutoff, using YYYYMMDD and exact monetary units. -/
def directTechnologyTransferFortyPercentCredit (c : Context)
    (qualifiedCorporation qualifiedExpenditure documentsEnclosed : Prop)
    (yearBegins credit expenditure : Nat)
    : Prop :=
  c.sectionApplies "1029.8.21.22" ∧
    (qualifiedCorporation ∧ qualifiedExpenditure ∧ documentsEnclosed ∧ yearBegins < 20250326 ∧ 100 * credit = 40 * expenditure)

/-- Section 1029.8.21.23. Models the balance-due-day partnership route with verified qualified expenditure share, using YYYYMMDD. -/
def partnershipTechnologyTransferFortyPercentCredit (c : Context)
    (qualifiedCorporation qualifiedPartnership memberAtPeriodEnd documentsEnclosed : Prop)
    (periodBegins credit share : Nat)
    : Prop :=
  c.sectionApplies "1029.8.21.23" ∧
    (qualifiedCorporation ∧ qualifiedPartnership ∧ memberAtPeriodEnd ∧ documentsEnclosed ∧ periodBegins < 20250326 ∧ 100 * credit = 40 * share)

/-- Section 1029.8.21.24. Models agreed proportion exactly for representable amounts. -/
def technologyExpenditureAgreedShare (c : Context)
    (qualifiedPartner : Prop)
    (share expenditure numerator denominator : Nat)
    : Prop :=
  c.sectionApplies "1029.8.21.24" ∧
    (qualifiedPartner ∧ 0 < denominator ∧ share * denominator = expenditure * numerator)

/-- Section 1029.8.21.25. Models deemed receipt by the partnership during the fiscal period. -/
def partnerTechnologyAssistanceAdjustment (c : Context)
    (corpUnder2123 assistanceWithinSixMonths relatesToIncludedExpenditure : Prop)
    : Prop :=
  c.sectionApplies "1029.8.21.25" ∧
    (corpUnder2123 ∧ assistanceWithinSixMonths ∧ relatesToIncludedExpenditure)

/-- Section 1029.8.21.26. Models a resulting deemed-payment trigger for corporate repayment. -/
def corporateTechnologyAssistanceRepaid (c : Context)
    (legallyRepays assistanceReducedOriginalCredit prescribedFormEnclosed : Prop)
    : Prop :=
  c.sectionApplies "1029.8.21.26" ∧
    (legallyRepays ∧ assistanceReducedOriginalCredit ∧ prescribedFormEnclosed)

/-- Section 1029.8.21.27. Models the continuing member route for partnership repayment. -/
def technologyPartnershipAssistanceRepaid (c : Context)
    (partnershipLegallyRepays relevantOriginalCredit memberAtRepaymentPeriodEnd prescribedFormEnclosed : Prop)
    : Prop :=
  c.sectionApplies "1029.8.21.27" ∧
    (partnershipLegallyRepays ∧ relevantOriginalCredit ∧ memberAtRepaymentPeriodEnd ∧ prescribedFormEnclosed)

/-- Section 1029.8.21.28. Models the continuing member route for its own repayment. -/
def technologyPartnerAssistanceRepaid (c : Context)
    (memberCorporationLegallyRepays reducedCreditUnder2125 memberAtRepaymentPeriodEnd prescribedFormEnclosed : Prop)
    : Prop :=
  c.sectionApplies "1029.8.21.28" ∧
    (memberCorporationLegallyRepays ∧ reducedCreditUnder2125 ∧ memberAtRepaymentPeriodEnd ∧ prescribedFormEnclosed)

/-- Section 1029.8.21.29. Models deemed legal repayment of unreceived assistance that ceases to be expected. -/
def technologyAssistanceNoLongerExpected (c : Context)
    (previouslyReducedCredit received stillReasonablyExpected : Prop)
    : Prop :=
  c.sectionApplies "1029.8.21.29" ∧
    (previouslyReducedCredit ∧ ¬ received ∧ ¬ stillReasonablyExpected)

/-- Section 1029.8.21.30. Models the assistance increase for a direct corporate claim. -/
def technologyAdvantageAddsToDirectAssistance (c : Context)
    (benefitRelatesToQualifiedOutlay obtainedEntitledOrExpectedByFilingDeadline : Prop)
    : Prop :=
  c.sectionApplies "1029.8.21.30" ∧
    (benefitRelatesToQualifiedOutlay ∧ obtainedEntitledOrExpectedByFilingDeadline)

/-- Section 1029.8.33.2. Models the cross-referenced disability classification. -/
def disabledTraineeDefinitionRoute (c : Context)
    (duringQualifiedTraining satisfies752DisabilityCrossReference : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.2" ∧
    (duringQualifiedTraining ∧ satisfies752DisabilityCrossReference)

/-- Section 1029.8.33.2.1. Models one repayment route. -/
def trainingAssistanceEligibleTaxpayerOrPartnershipRepays (c : Context)
    (eligibleTaxpayerOrPartnership legalRepayment priorAssistance : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.2.1" ∧
    (eligibleTaxpayerOrPartnership ∧ legalRepayment ∧ priorAssistance)

/-- Section 1029.8.33.2.2. Models the member repayment trigger. -/
def trainingAssistanceEligiblePartnerRepays (c : Context)
    (eligiblePartner legalRepayment priorAssistance : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.2.2" ∧
    (eligiblePartner ∧ legalRepayment ∧ priorAssistance)

/-- Section 1029.8.33.2.3. Models deemed repayment of unreceived assistance no longer reasonably expected. -/
def trainingAssistanceDeemedRepaid (c : Context)
    (previouslyReducedQualifiedExpenditure received stillReasonablyExpected : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.2.3" ∧
    (previouslyReducedQualifiedExpenditure ∧ ¬ received ∧ ¬ stillReasonablyExpected)

/-- Section 1029.8.33.3. Models the trainee scope of the defined expenditure component. -/
def eligibleTraineeExpenditureAmountScope (c : Context)
    (eligibleTrainee purposeQualifiedExpenditureDefinition : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.3" ∧
    (eligibleTrainee ∧ purposeQualifiedExpenditureDefinition)

/-- Section 1029.8.33.4. Models the noninstitutional weekly minimum for exact representable hours. -/
def noninstitutionalWeeklySupervisionHours (c : Context)
    (institutionalTraining : Prop)
    (qualifyingHours supervisorHours allSupervisorHours tenHourShare : Nat)
    : Prop :=
  c.sectionApplies "1029.8.33.4" ∧
    (¬ institutionalTraining ∧ 0 < allSupervisorHours ∧ tenHourShare * allSupervisorHours = 10 * supervisorHours ∧ qualifyingHours = min supervisorHours tenHourShare)

/-- Section 1029.8.33.4.1. Models the definition-dependent route. -/
def specialTraineeExpenseTreatmentScope (c : Context)
    (traineeInDefinitionParagraphC section333Calculation : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.4.1" ∧
    (traineeInDefinitionParagraphC ∧ section333Calculation)

/-- Section 1029.8.33.4.2. Models geographic gate for modified computation. -/
def eligibleRegionTrainingTreatmentScope (c : Context)
    (eligibleTrainee qualifiedTrainingInEligibleRegion section333Calculation : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.4.2" ∧
    (eligibleTrainee ∧ qualifiedTrainingInEligibleRegion ∧ section333Calculation)

/-- Section 1029.8.33.4.3. Models accessibility-related modified calculation scope. -/
def disabledTraineeExpenseTreatmentScope (c : Context)
    (eligibleTrainee disabledPerson section333Calculation : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.4.3" ∧
    (eligibleTrainee ∧ disabledPerson ∧ section333Calculation)

/-- Section 1029.8.33.6. Models direct training claim filing gate. -/
def directTrainingExpenditureClaimGate (c : Context)
    (eligibleTaxpayer incurredQualifiedExpenditure requiredFormEnclosed : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.6" ∧
    (eligibleTaxpayer ∧ incurredQualifiedExpenditure ∧ requiredFormEnclosed)

/-- Section 1029.8.33.7. Models member continuity gate. -/
def trainingPartnershipMemberClaimGate (c : Context)
    (qualifiedPartnership incurredQualifiedExpenditure eligibleTaxpayerMemberThroughoutRequiredPeriod : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.7" ∧
    (qualifiedPartnership ∧ incurredQualifiedExpenditure ∧ eligibleTaxpayerMemberThroughoutRequiredPeriod)

/-- Section 1029.8.33.7.1. Models applicability of partner assistance adjustment. -/
def trainingPartnerAssistanceAdjustmentScope (c : Context)
    (eligibleClaimantUnder337 assistanceObtainedEntitledOrExpectedByDeadline relatedExpenditure : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.7.1" ∧
    (eligibleClaimantUnder337 ∧ assistanceObtainedEntitledOrExpectedByDeadline ∧ relatedExpenditure)

/-- Section 1029.8.33.7.2. Models routing to class-based rates. -/
def trainingRateRuleScope (c : Context)
    (under336Or337 applicableClaimantClass : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.7.2" ∧
    (under336Or337 ∧ applicableClaimantClass)

/-- Section 1029.8.33.7.3. Models routing to the special rate overriding section 33.7.2. -/
def trainingSpecialRateOverrideScope (c : Context)
    (under336Or337 coveredTraineeExpenditure statutoryConditions : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.7.3" ∧
    (under336Or337 ∧ coveredTraineeExpenditure ∧ statutoryConditions)

/-- Section 1029.8.33.8. Models trigger for benefit or advantage adjustment. -/
def trainingExpenditureAdvantageScope (c : Context)
    (advantageRelatesToQualifiedTrainingOutlay relevantTaxpayerOrPartnershipPeriod : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.8" ∧
    (advantageRelatesToQualifiedTrainingOutlay ∧ relevantTaxpayerOrPartnershipPeriod)

/-- Section 1029.8.33.10. Models the evidence issuance deadline and ministerial extension. -/
def qualifiedTrainingCertificationDeadline (c : Context)
    (claimUnder336Or337 prescribedEvidenceIssued withinSixMonths ministerLongerPeriodSatisfied : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.10" ∧
    (claimUnder336Or337 ∧ prescribedEvidenceIssued ∧ (withinSixMonths ∨ ministerLongerPeriodSatisfied))

/-- Section 1029.8.33.11.1. Models the accredited instructor definition. -/
def olderAccreditedInstructorGate (c : Context)
    (instructorOrTrainingBody accreditedByMinisterUnderSkillsAct : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.11.1" ∧
    (instructorOrTrainingBody ∧ accreditedByMinisterUnderSkillsAct)

/-- Section 1029.8.33.11.2. Models the special expense route for participation-required employers. -/
def olderRequiredTrainingExpenditureGate (c : Context)
    (eligibleEmployer requiredToParticipateInSkillsDevelopment coveredExpense : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.11.2" ∧
    (eligibleEmployer ∧ requiredToParticipateInSkillsDevelopment ∧ coveredExpense)

/-- Section 1029.8.33.11.3. Models the corporate filing and expense gate. -/
def olderDirectTrainingClaimGate (c : Context)
    (qualifiedCorporation incurredEligibleTrainingCost prescribedFormEnclosed : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.11.3" ∧
    (qualifiedCorporation ∧ incurredEligibleTrainingCost ∧ prescribedFormEnclosed)

/-- Section 1029.8.33.11.4. Models the nonexcluded corporate partner route. -/
def olderPartnerTrainingClaimGate (c : Context)
    (qualifiedPartnership incurredEligibleTrainingCost claimantIsMember nonexcludedCorporation : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.11.4" ∧
    (qualifiedPartnership ∧ incurredEligibleTrainingCost ∧ claimantIsMember ∧ nonexcludedCorporation)

/-- Section 1029.8.33.11.5. Models the assistance adjustment gate. -/
def olderTrainingAssistanceAdjustmentScope (c : Context)
    (coveredCredit relevantAssistance : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.11.5" ∧
    (coveredCredit ∧ relevantAssistance)

/-- Section 1029.8.33.11.6. Models the benefit or advantage trigger. -/
def olderTrainingAdvantageAdjustmentScope (c : Context)
    (coveredTrainingCost qualifyingBenefitOrAdvantage : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.11.6" ∧
    (coveredTrainingCost ∧ qualifyingBenefitOrAdvantage)

/-- Section 1029.8.33.11.7. Models the corporation repayment route before January 1, 2018. -/
def olderCorporateTrainingRepaymentGate (c : Context)
    (corporationRepays legalObligation relevantPriorAssistance prescribedFormEnclosed : Prop)
    (repaymentEventDate : Nat)
    : Prop :=
  c.sectionApplies "1029.8.33.11.7" ∧
    (corporationRepays ∧ legalObligation ∧ relevantPriorAssistance ∧ prescribedFormEnclosed ∧ repaymentEventDate < 20180101)

/-- Section 1029.8.33.11.8. Models the partnership repayment route before January 1, 2018. -/
def olderPartnershipTrainingRepaymentGate (c : Context)
    (partnershipRepays legalObligation relevantPriorAssistance prescribedFormEnclosed memberAtRepaymentPeriodEnd : Prop)
    (repaymentEventDate : Nat)
    : Prop :=
  c.sectionApplies "1029.8.33.11.8" ∧
    (partnershipRepays ∧ legalObligation ∧ relevantPriorAssistance ∧ prescribedFormEnclosed ∧ memberAtRepaymentPeriodEnd ∧ repaymentEventDate < 20180101)

/-- Section 1029.8.33.11.9. Models the corporatePartner repayment route before January 1, 2018. -/
def olderPartnerTrainingRepaymentGate (c : Context)
    (corporatePartnerRepays legalObligation relevantPriorAssistance prescribedFormEnclosed memberAtRepaymentPeriodEnd : Prop)
    (repaymentEventDate : Nat)
    : Prop :=
  c.sectionApplies "1029.8.33.11.9" ∧
    (corporatePartnerRepays ∧ legalObligation ∧ relevantPriorAssistance ∧ prescribedFormEnclosed ∧ memberAtRepaymentPeriodEnd ∧ repaymentEventDate < 20180101)

/-- Section 1029.8.33.11.10. Models deemed legal repayment upon cessation of expectation for qualifying unreceived assistance. -/
def olderTrainingAssistanceDeemedRepaid (c : Context)
    (previouslyReducedCreditBase received stillReasonablyExpected : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.11.10" ∧
    (previouslyReducedCreditBase ∧ ¬ received ∧ ¬ stillReasonablyExpected)

/-- Section 1029.8.33.11.11. Models the accredited instructor definition. -/
def earlierAccreditedInstructorGate (c : Context)
    (instructorOrTrainingBody accreditedByMinisterUnderSkillsAct : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.11.11" ∧
    (instructorOrTrainingBody ∧ accreditedByMinisterUnderSkillsAct)

/-- Section 1029.8.33.11.12. Models the special expense route for participation-required employers. -/
def earlierRequiredTrainingExpenditureGate (c : Context)
    (eligibleEmployer requiredToParticipateInSkillsDevelopment coveredExpense : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.11.12" ∧
    (eligibleEmployer ∧ requiredToParticipateInSkillsDevelopment ∧ coveredExpense)

/-- Section 1029.8.33.11.13. Models the corporate filing and expense gate. -/
def earlierDirectTrainingClaimGate (c : Context)
    (qualifiedCorporation incurredEligibleTrainingCost prescribedFormEnclosed : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.11.13" ∧
    (qualifiedCorporation ∧ incurredEligibleTrainingCost ∧ prescribedFormEnclosed)

/-- Section 1029.8.33.11.14. Models the nonexcluded corporate partner route. -/
def earlierPartnerTrainingClaimGate (c : Context)
    (qualifiedPartnership incurredEligibleTrainingCost claimantIsMember nonexcludedCorporation : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.11.14" ∧
    (qualifiedPartnership ∧ incurredEligibleTrainingCost ∧ claimantIsMember ∧ nonexcludedCorporation)

/-- Section 1029.8.33.11.15. Models the assistance adjustment gate. -/
def earlierTrainingAssistanceAdjustmentScope (c : Context)
    (coveredCredit relevantAssistance : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.11.15" ∧
    (coveredCredit ∧ relevantAssistance)

/-- Section 1029.8.33.11.16. Models the benefit or advantage trigger. -/
def earlierTrainingAdvantageAdjustmentScope (c : Context)
    (coveredTrainingCost qualifyingBenefitOrAdvantage : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.11.16" ∧
    (coveredTrainingCost ∧ qualifyingBenefitOrAdvantage)

/-- Section 1029.8.33.11.17. Models the corporation repayment route before January 1, 2014. -/
def earlierCorporateTrainingRepaymentGate (c : Context)
    (corporationRepays legalObligation relevantPriorAssistance prescribedFormEnclosed : Prop)
    (repaymentEventDate : Nat)
    : Prop :=
  c.sectionApplies "1029.8.33.11.17" ∧
    (corporationRepays ∧ legalObligation ∧ relevantPriorAssistance ∧ prescribedFormEnclosed ∧ repaymentEventDate < 20140101)

/-- Section 1029.8.33.11.18. Models the partnership repayment route before January 1, 2014. -/
def earlierPartnershipTrainingRepaymentGate (c : Context)
    (partnershipRepays legalObligation relevantPriorAssistance prescribedFormEnclosed memberAtRepaymentPeriodEnd : Prop)
    (repaymentEventDate : Nat)
    : Prop :=
  c.sectionApplies "1029.8.33.11.18" ∧
    (partnershipRepays ∧ legalObligation ∧ relevantPriorAssistance ∧ prescribedFormEnclosed ∧ memberAtRepaymentPeriodEnd ∧ repaymentEventDate < 20140101)

/-- Section 1029.8.33.11.19. Models the corporatePartner repayment route before January 1, 2014. -/
def earlierPartnerTrainingRepaymentGate (c : Context)
    (corporatePartnerRepays legalObligation relevantPriorAssistance prescribedFormEnclosed memberAtRepaymentPeriodEnd : Prop)
    (repaymentEventDate : Nat)
    : Prop :=
  c.sectionApplies "1029.8.33.11.19" ∧
    (corporatePartnerRepays ∧ legalObligation ∧ relevantPriorAssistance ∧ prescribedFormEnclosed ∧ memberAtRepaymentPeriodEnd ∧ repaymentEventDate < 20140101)

/-- Section 1029.8.33.11.20. Models deemed legal repayment upon cessation of expectation for qualifying unreceived assistance. -/
def earlierTrainingAssistanceDeemedRepaid (c : Context)
    (previouslyReducedCreditBase received stillReasonablyExpected : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.11.20" ∧
    (previouslyReducedCreditBase ∧ ¬ received ∧ ¬ stillReasonablyExpected)

/-- Section 1029.8.33.11.21. Models the establishment nexus for eligible employees. -/
def laterEligibleEmployeeGate (c : Context)
    (employeeOfEmployerEstablishment satisfiesEmployeeCriteria : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.11.21" ∧
    (employeeOfEmployerEstablishment ∧ satisfiesEmployeeCriteria)

/-- Section 1029.8.33.11.22. Models the corporate filing and expense gate. -/
def laterDirectTrainingClaimGate (c : Context)
    (qualifiedCorporation incurredEligibleTrainingCost prescribedFormEnclosed : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.11.22" ∧
    (qualifiedCorporation ∧ incurredEligibleTrainingCost ∧ prescribedFormEnclosed)

/-- Section 1029.8.33.11.23. Models the nonexcluded corporate partner route. -/
def laterPartnerTrainingClaimGate (c : Context)
    (qualifiedPartnership incurredEligibleTrainingCost claimantIsMember nonexcludedCorporation : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.11.23" ∧
    (qualifiedPartnership ∧ incurredEligibleTrainingCost ∧ claimantIsMember ∧ nonexcludedCorporation)

/-- Section 1029.8.33.11.24. Models the assistance adjustment gate. -/
def laterTrainingAssistanceAdjustmentScope (c : Context)
    (coveredCredit relevantAssistance : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.11.24" ∧
    (coveredCredit ∧ relevantAssistance)

/-- Section 1029.8.33.11.25. Models the benefit or advantage trigger. -/
def laterTrainingAdvantageAdjustmentScope (c : Context)
    (coveredTrainingCost qualifyingBenefitOrAdvantage : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.11.25" ∧
    (coveredTrainingCost ∧ qualifyingBenefitOrAdvantage)

/-- Section 1029.8.33.11.26. Models the corporation repayment route before January 1, 2025. -/
def laterCorporateTrainingRepaymentGate (c : Context)
    (corporationRepays legalObligation relevantPriorAssistance prescribedFormEnclosed : Prop)
    (repaymentEventDate : Nat)
    : Prop :=
  c.sectionApplies "1029.8.33.11.26" ∧
    (corporationRepays ∧ legalObligation ∧ relevantPriorAssistance ∧ prescribedFormEnclosed ∧ repaymentEventDate < 20250101)

/-- Section 1029.8.33.11.27. Models the partnership repayment route before January 1, 2025. -/
def laterPartnershipTrainingRepaymentGate (c : Context)
    (partnershipRepays legalObligation relevantPriorAssistance prescribedFormEnclosed memberAtRepaymentPeriodEnd : Prop)
    (repaymentEventDate : Nat)
    : Prop :=
  c.sectionApplies "1029.8.33.11.27" ∧
    (partnershipRepays ∧ legalObligation ∧ relevantPriorAssistance ∧ prescribedFormEnclosed ∧ memberAtRepaymentPeriodEnd ∧ repaymentEventDate < 20250101)

/-- Section 1029.8.33.11.28. Models the corporatePartner repayment route before January 1, 2025. -/
def laterPartnerTrainingRepaymentGate (c : Context)
    (corporatePartnerRepays legalObligation relevantPriorAssistance prescribedFormEnclosed memberAtRepaymentPeriodEnd : Prop)
    (repaymentEventDate : Nat)
    : Prop :=
  c.sectionApplies "1029.8.33.11.28" ∧
    (corporatePartnerRepays ∧ legalObligation ∧ relevantPriorAssistance ∧ prescribedFormEnclosed ∧ memberAtRepaymentPeriodEnd ∧ repaymentEventDate < 20250101)

/-- Section 1029.8.33.11.29. Models deemed legal repayment upon cessation of expectation for qualifying unreceived assistance. -/
def laterTrainingAssistanceDeemedRepaid (c : Context)
    (previouslyReducedCreditBase received stillReasonablyExpected : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.11.29" ∧
    (previouslyReducedCreditBase ∧ ¬ received ∧ ¬ stillReasonablyExpected)

/-- Section 1029.8.33.12. Models eligible employee’s withholding cross-reference. -/
def employeeCrossReferencedWithholdingGate (c : Context)
    (forEligibleTaxpayerOrPartnership section10194Applies additionalCriteria : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.12" ∧
    (forEligibleTaxpayerOrPartnership ∧ section10194Applies ∧ additionalCriteria)

/-- Section 1029.8.33.13. Models filing gate for the direct claim. -/
def requiredExpenditureDirectCreditFiling (c : Context)
    (eligibleTaxpayer requiredToPayQualifiedExpenditure prescribedFormEnclosed : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.13" ∧
    (eligibleTaxpayer ∧ requiredToPayQualifiedExpenditure ∧ prescribedFormEnclosed)

/-- Section 1029.8.33.14. Models partnership member claim scope. -/
def requiredExpenditurePartnerCreditFiling (c : Context)
    (qualifiedPartnership requiredQualifiedOutlays taxpayerMemberAtSpecifiedTime : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.14" ∧
    (qualifiedPartnership ∧ requiredQualifiedOutlays ∧ taxpayerMemberAtSpecifiedTime)

/-- Section 1029.8.33.16. Models assistance adjustment scope. -/
def trainingAssistanceCalculationScope (c : Context)
    (claimUnder3313Or3314 specifiedAssistance : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.16" ∧
    (claimUnder3313Or3314 ∧ specifiedAssistance)

/-- Section 1029.8.33.17. Models direct or partnership repayment gate. -/
def requiredExpenditureAssistanceRepaid (c : Context)
    (eligibleTaxpayerOrQualifiedPartnership legalRepayment previouslyCountedAssistance : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.17" ∧
    (eligibleTaxpayerOrQualifiedPartnership ∧ legalRepayment ∧ previouslyCountedAssistance)

/-- Section 1029.8.33.18. Models partner’s statutory repayment route. -/
def requiredExpenditurePartnerAssistanceRepaid (c : Context)
    (taxpayerPartner legalRepayment previouslyCountedAssistance : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.18" ∧
    (taxpayerPartner ∧ legalRepayment ∧ previouslyCountedAssistance)

/-- Section 1029.8.33.19. Models deemed repayment of unreceived assistance no longer reasonably expected. -/
def requiredExpenditureDeemedAssistanceRepaid (c : Context)
    (previouslyCounted received stillReasonablyExpected : Prop)
    : Prop :=
  c.sectionApplies "1029.8.33.19" ∧
    (previouslyCounted ∧ ¬ received ∧ ¬ stillReasonablyExpected)

/-- Section 1029.8.34. Models the cost category and Québec film nexus. -/
def filmEffectsExpenditureDefinitionScope (c : Context)
    (quebecFilmProduction qualifyingEffectsOrAnimationCost : Prop)
    : Prop :=
  c.sectionApplies "1029.8.34" ∧
    (quebecFilmProduction ∧ qualifyingEffectsOrAnimationCost)

/-- Section 1029.8.34.1. Models first-paragraph rights disregard for tested relationships and YYYYMMDD windows. -/
def filmCreditSpecifiedEntityRightsDisregarded (c : Context)
    (specifiedEntityControlsCorporations relatedButForRule excludedCorporation : Prop)
    (yearBegins yearEnds : Nat)
    : Prop :=
  c.sectionApplies "1029.8.34.1" ∧
    (specifiedEntityControlsCorporations ∧ relatedButForRule ∧ excludedCorporation ∧ (yearEnds < 20140301 ∨ 20150326 < yearBegins))

/-- Section 1029.8.34.2. Models first-paragraph share and rights disregard in group control. -/
def filmCreditSpecifiedGroupHoldingsDisregarded (c : Context)
    (commonGroupWithSpecifiedEntity relatedButForRule excludedCorporation : Prop)
    (yearBegins yearEnds : Nat)
    : Prop :=
  c.sectionApplies "1029.8.34.2" ∧
    (commonGroupWithSpecifiedEntity ∧ relatedButForRule ∧ excludedCorporation ∧ (yearEnds < 20140301 ∨ 20150326 < yearBegins))

/-- Section 1029.8.34.3. Models one named specified entity. -/
def filmCreditCaisseSpecifiedEntity (c : Context)
    (isCaisseDeDepotEtPlacementDuQuebec : Prop)
    : Prop :=
  c.sectionApplies "1029.8.34.3" ∧
    (isCaisseDeDepotEtPlacementDuQuebec)

/-- Section 1029.8.35. Models the filing gate for the film production credit. -/
def filmProductionClaimFormGate (c : Context)
    (corporation filesSection1000Return prescribedInformationEnclosed : Prop)
    : Prop :=
  c.sectionApplies "1029.8.35" ∧
    (corporation ∧ filesSection1000Return ∧ prescribedInformationEnclosed)

/-- Section 1029.8.35.1. Models scope of the adjustment. -/
def filmProductionAmountAdjustmentScope (c : Context)
    (deemedPaymentUnder35 qualifyingPropertyAndPeriod : Prop)
    : Prop :=
  c.sectionApplies "1029.8.35.1" ∧
    (deemedPaymentUnder35 ∧ qualifyingPropertyAndPeriod)

/-- Section 1029.8.35.1.1. Models the 102/100 multiplier in the specific filing interval, with YYYYMMDD and exact currency amounts. -/
def historicalFilmQualifiedLabourMultiplier (c : Context)
    (section35FirstParagraphAPurpose qualifyingApplication : Prop)
    (filedDate deemed otherwiseAmount : Nat)
    : Prop :=
  c.sectionApplies "1029.8.35.1.1" ∧
    (section35FirstParagraphAPurpose ∧ qualifyingApplication ∧ 20141202 < filedDate ∧ filedDate < 20170101 ∧ 100 * deemed = 102 * otherwiseAmount)

/-- Section 1029.8.35.3. Models scope of the further amount limitation. -/
def filmProductionFurtherAmountLimitationScope (c : Context)
    (deemedPaymentUnder35 meetsStatutoryAmountConditions : Prop)
    : Prop :=
  c.sectionApplies "1029.8.35.3" ∧
    (deemedPaymentUnder35 ∧ meetsStatutoryAmountConditions)

/-- Section 1029.8.36. Models routing to treatment for deemed film credit payments. -/
def filmProductionDeemedPaymentTreatmentScope (c : Context)
    (deemedPaymentUnder35 inRespectOfCoveredProperty : Prop)
    : Prop :=
  c.sectionApplies "1029.8.36" ∧
    (deemedPaymentUnder35 ∧ inRespectOfCoveredProperty)

/-- Section 1029.8.36.0.0.1. Models the eligible service’s production nexus. -/
def dubbingServiceDefinitionScope (c : Context)
    (qualifiedProduction dubbingMeetsApplicableProductionCategory : Prop)
    : Prop :=
  c.sectionApplies "1029.8.36.0.0.1" ∧
    (qualifiedProduction ∧ dubbingMeetsApplicableProductionCategory)

/-- Section 1029.8.36.0.0.2. Models the certificate filing condition. -/
def dubbingCertificateFilingGate (c : Context)
    (corporation validCertificateCopyEnclosedWithSection1000Return : Prop)
    : Prop :=
  c.sectionApplies "1029.8.36.0.0.2" ∧
    (corporation ∧ validCertificateCopyEnclosedWithSection1000Return)

/-- Section 1029.8.36.0.0.4. Models the qualified production nexus of the expenditure definition. -/
def productionServicesEffectsCostScope (c : Context)
    (qualifiedProduction eligibleEffectsOrAnimationExpenditure : Prop)
    : Prop :=
  c.sectionApplies "1029.8.36.0.0.4" ∧
    (qualifiedProduction ∧ eligibleEffectsOrAnimationExpenditure)

/-- Section 1029.8.36.0.0.4.1. Models first-paragraph rights disregard for the broadcaster relationship within specified windows. -/
def productionServicesSpecifiedEntityRightsDisregarded (c : Context)
    (specifiedEntityControlsCorporations relatedButForRule licensedBroadcaster : Prop)
    (yearBegins yearEnds : Nat)
    : Prop :=
  c.sectionApplies "1029.8.36.0.0.4.1" ∧
    (specifiedEntityControlsCorporations ∧ relatedButForRule ∧ licensedBroadcaster ∧ (yearEnds < 20140301 ∨ 20150326 < yearBegins))

/-- Section 1029.8.36.0.0.4.2. Models first-paragraph share and rights disregard under group control. -/
def productionServicesSpecifiedGroupHoldingsDisregarded (c : Context)
    (commonGroupWithSpecifiedEntity relatedButForRule licensedBroadcaster : Prop)
    (yearBegins yearEnds : Nat)
    : Prop :=
  c.sectionApplies "1029.8.36.0.0.4.2" ∧
    (commonGroupWithSpecifiedEntity ∧ relatedButForRule ∧ licensedBroadcaster ∧ (yearEnds < 20140301 ∨ 20150326 < yearBegins))

/-- Section 1029.8.36.0.0.4.3. Models one named entity for the broadcaster rules. -/
def productionServicesCaisseSpecifiedEntity (c : Context)
    (isCaisseDeDepotEtPlacementDuQuebec : Prop)
    : Prop :=
  c.sectionApplies "1029.8.36.0.0.4.3" ∧
    (isCaisseDeDepotEtPlacementDuQuebec)

/-- Section 1029.8.36.0.0.5. Models corporate filing gate. -/
def productionServicesClaimFormGate (c : Context)
    (corporation prescribedFormEnclosedWithSection1000Return : Prop)
    : Prop :=
  c.sectionApplies "1029.8.36.0.0.5" ∧
    (corporation ∧ prescribedFormEnclosedWithSection1000Return)

/-- Section 1029.8.36.0.0.5.1. Models relationship at contracting time. -/
def nonArmsLengthProductionServicesContractScope (c : Context)
    (corporation contractsAtTime notDealingAtArmsLengthAtTime : Prop)
    : Prop :=
  c.sectionApplies "1029.8.36.0.0.5.1" ∧
    (corporation ∧ contractsAtTime ∧ notDealingAtArmsLengthAtTime)

/-- Section 1029.8.36.0.0.7. Models the property nexus of employee eligibility. -/
def qualifiedPropertyEmployeeDefinitionScope (c : Context)
    (employeeForCoveredEmployer workRelatesToQualifiedProperty otherRequirements : Prop)
    : Prop :=
  c.sectionApplies "1029.8.36.0.0.7" ∧
    (employeeForCoveredEmployer ∧ workRelatesToQualifiedProperty ∧ otherRequirements)

/-- Section 1029.8.36.0.0.8. Models the advance ruling filing route. -/
def qualifiedPropertyRulingFilingGate (c : Context)
    (corporation validFavourableAdvanceRulingEnclosedWithReturn : Prop)
    : Prop :=
  c.sectionApplies "1029.8.36.0.0.8" ∧
    (corporation ∧ validFavourableAdvanceRulingEnclosedWithReturn)

/-- Section 1029.8.36.0.0.10. Models the performance nexus of employee eligibility. -/
def qualifiedPerformanceEmployeeDefinitionScope (c : Context)
    (employeeForCoveredEmployer eligibleWorkForQualifiedPerformance otherRequirements : Prop)
    : Prop :=
  c.sectionApplies "1029.8.36.0.0.10" ∧
    (employeeForCoveredEmployer ∧ eligibleWorkForQualifiedPerformance ∧ otherRequirements)

/-- Section 1029.8.36.0.0.11. Models filing gate for a qualifying performance claim. -/
def performanceProductionClaimFormGate (c : Context)
    (corporation prescribedFormEnclosedWithSection1000Return : Prop)
    : Prop :=
  c.sectionApplies "1029.8.36.0.0.11" ∧
    (corporation ∧ prescribedFormEnclosedWithSection1000Return)

/-- Section 1029.8.36.0.0.12.1. Models the calendar-year residence gate for eligible employees and individuals. -/
def qualifiedProductionServicesResidentEmployee (c : Context)
    (individualRendersServicesForQualifiedProduction residentQuebecAnyTimeInServiceCalendarYear : Prop)
    : Prop :=
  c.sectionApplies "1029.8.36.0.0.12.1" ∧
    (individualRendersServicesForQualifiedProduction ∧ residentQuebecAnyTimeInServiceCalendarYear)

/-- Section 1029.8.36.0.0.12.2. Models corporate claim filing gate. -/
def qualifiedProductionCorporateFilingGate (c : Context)
    (corporation prescribedFormEnclosedWithSection1000Return : Prop)
    : Prop :=
  c.sectionApplies "1029.8.36.0.0.12.2" ∧
    (corporation ∧ prescribedFormEnclosedWithSection1000Return)

/-- Section 1029.8.36.0.0.13. Models the agency designation for an eligible digital version. -/
def eligibleDigitalPublicationSpecifiedByAgency (c : Context)
    (eligibleWorkOrGroup digitallyPublished favourableRulingOrCertificateSpecifiesVersion : Prop)
    : Prop :=
  c.sectionApplies "1029.8.36.0.0.13" ∧
    (eligibleWorkOrGroup ∧ digitallyPublished ∧ favourableRulingOrCertificateSpecifiesVersion)

/-- Section 1029.8.36.0.0.14. Models filing gate for the publication credit. -/
def publicationCreditFilingGate (c : Context)
    (corporation prescribedFormEnclosedWithSection1000Return : Prop)
    : Prop :=
  c.sectionApplies "1029.8.36.0.0.14" ∧
    (corporation ∧ prescribedFormEnclosedWithSection1000Return)

/-- Section 1029.8.36.0.3.8. Models eligible employee scope for a multimedia title. -/
def multimediaEmployeeDefinitionScope (c : Context)
    (individual satisfiesRequiredEmploymentAndWorkCriteria : Prop)
    : Prop :=
  c.sectionApplies "1029.8.36.0.3.8" ∧
    (individual ∧ satisfiesRequiredEmploymentAndWorkCriteria)

/-- Section 1029.8.36.0.3.9. Models the corporation and documents gate. -/
def multimediaTitleCorporateCreditFilingGate (c : Context)
    (qualifiedCorporation requiredFormsEnclosedWithSection1000Return : Prop)
    : Prop :=
  c.sectionApplies "1029.8.36.0.3.9" ∧
    (qualifiedCorporation ∧ requiredFormsEnclosedWithSection1000Return)

/-- Section 1029.8.36.0.3.10.1. Models scope of the assistance adjustment. -/
def multimediaTitleAssistanceAdjustmentScope (c : Context)
    (claimUnderMultimediaTitleCredit statutoryAssistance : Prop)
    : Prop :=
  c.sectionApplies "1029.8.36.0.3.10.1" ∧
    (claimUnderMultimediaTitleCredit ∧ statutoryAssistance)

/-- Section 1029.8.36.0.3.11. Models repayment trigger. -/
def multimediaTitleAssistanceRepaymentScope (c : Context)
    (personOrPartnershipRepays legalObligation qualifyingPriorAssistance : Prop)
    : Prop :=
  c.sectionApplies "1029.8.36.0.3.11" ∧
    (personOrPartnershipRepays ∧ legalObligation ∧ qualifyingPriorAssistance)

/-- Section 1029.8.36.0.3.12. Models deemed repayment for previously counted but unreceived assistance that ceases to be expected. -/
def multimediaTitleAssistanceDeemedRepaymentScope (c : Context)
    (priorCoveredAssistance neverReceived noLongerReasonablyExpected : Prop)
    : Prop :=
  c.sectionApplies "1029.8.36.0.3.12" ∧
    (priorCoveredAssistance ∧ neverReceived ∧ noLongerReasonablyExpected)

/-- Section 1029.8.36.0.3.13. Models applicability of the advantage adjustment. -/
def multimediaTitleAdvantageAdjustmentScope (c : Context)
    (benefitPossessedEntitledOrExpected eligibleMultimediaTitleWork : Prop)
    : Prop :=
  c.sectionApplies "1029.8.36.0.3.13" ∧
    (benefitPossessedEntitledOrExpected ∧ eligibleMultimediaTitleWork)

/-- Section 1029.8.36.0.3.14. Models the archived texts separately. -/
def mixedMultimediaTitleConsiderationLanguageVariants (c : Context)
    (frenchText contractForEligibleProductionWork mixedConsideration portionReasonablyCurrency : Prop)
    : Prop :=
  c.sectionApplies "1029.8.36.0.3.14" ∧
    (contractForEligibleProductionWork ∧ mixedConsideration ∧ ((frenchText ∧ ¬ portionReasonablyCurrency) ∨ (¬ frenchText ∧ portionReasonablyCurrency)))

/-- Section 1029.8.36.0.3.15. Models deduction of verified consideration not covered by the output, service or consumed-property exceptions. -/
def multimediaTitleLabourExpenditureNetConsideration (c : Context)
    (eligibleContract coveredConsideration nonexcludedPortionVerified : Prop)
    (net gross reduction : Nat)
    : Prop :=
  c.sectionApplies "1029.8.36.0.3.15" ∧
    (eligibleContract ∧ coveredConsideration ∧ nonexcludedPortionVerified ∧ net = gross - reduction)

/-- Section 1029.8.36.0.3.17. Models the ordinary start-date rule and alternate election route using YYYYMMDD. -/
def multimediaTitleProductionStartGate (c : Context)
    (qualifiedCorporation multimediaTitle timelyPrescribedElection : Prop)
    (mainWorkStart : Nat)
    : Prop :=
  c.sectionApplies "1029.8.36.0.3.17" ∧
    (qualifiedCorporation ∧ multimediaTitle ∧ (19980331 < mainWorkStart ∨ (19960509 < mainWorkStart ∧ mainWorkStart < 19980401 ∧ timelyPrescribedElection)))

/-- Section 1029.8.36.0.3.18. Models eligible employee scope for the eligible multimedia titles regime. -/
def eligibleTitlesEmployeeDefinitionScope (c : Context)
    (individual satisfiesRequiredEmploymentAndWorkCriteria : Prop)
    : Prop :=
  c.sectionApplies "1029.8.36.0.3.18" ∧
    (individual ∧ satisfiesRequiredEmploymentAndWorkCriteria)

/-- Section 1029.8.36.0.3.19. Models the corporation and documents gate for eligible titles. -/
def eligibleTitlesCorporateCreditFilingGate (c : Context)
    (qualifiedCorporation prescribedDocumentsEnclosedWithSection1000Return : Prop)
    : Prop :=
  c.sectionApplies "1029.8.36.0.3.19" ∧
    (qualifiedCorporation ∧ prescribedDocumentsEnclosedWithSection1000Return)

/-- Section 1029.8.36.0.3.21. Models scope of the assistance adjustment. -/
def eligibleTitlesAssistanceAdjustmentScope (c : Context)
    (claimUnderEligibleTitlesCredit statutoryAssistance : Prop)
    : Prop :=
  c.sectionApplies "1029.8.36.0.3.21" ∧
    (claimUnderEligibleTitlesCredit ∧ statutoryAssistance)

/-- Section 1029.8.36.0.3.22. Models the repayment trigger. -/
def eligibleTitlesAssistanceRepaymentScope (c : Context)
    (personOrPartnershipRepays legalObligation qualifyingPriorAssistance : Prop)
    : Prop :=
  c.sectionApplies "1029.8.36.0.3.22" ∧
    (personOrPartnershipRepays ∧ legalObligation ∧ qualifyingPriorAssistance)

/-- Section 1029.8.36.0.3.23. Models deemed repayment for previously counted unreceived assistance no longer expected. -/
def eligibleTitlesAssistanceDeemedRepaymentScope (c : Context)
    (priorCoveredAssistance neverReceived noLongerReasonablyExpected : Prop)
    : Prop :=
  c.sectionApplies "1029.8.36.0.3.23" ∧
    (priorCoveredAssistance ∧ neverReceived ∧ noLongerReasonablyExpected)

/-- Section 1029.8.36.0.3.24. Models applicability of the advantage adjustment. -/
def eligibleTitlesAdvantageAdjustmentScope (c : Context)
    (benefitPossessedEntitledOrExpected eligibleTitlesProductionWork : Prop)
    : Prop :=
  c.sectionApplies "1029.8.36.0.3.24" ∧
    (benefitPossessedEntitledOrExpected ∧ eligibleTitlesProductionWork)

/-- Section 1029.8.36.0.3.25. Models denial for the noncurrency portion in the eligible titles rule. -/
def eligibleTitlesNoncurrencyPortionCreditDenied (c : Context)
    (qualifiedCorporation contractForEligibleProductionWork mixedConsideration portionReasonablyCurrency : Prop)
    : Prop :=
  c.sectionApplies "1029.8.36.0.3.25" ∧
    (qualifiedCorporation ∧ contractForEligibleProductionWork ∧ mixedConsideration ∧ ¬ portionReasonablyCurrency)

/-- Section 1029.8.36.0.3.26. Models deduction of verified consideration outside the statutory exceptions. -/
def eligibleTitlesLabourExpenditureNetConsideration (c : Context)
    (eligibleContract coveredConsideration nonexcludedPortionVerified : Prop)
    (net gross reduction : Nat)
    : Prop :=
  c.sectionApplies "1029.8.36.0.3.26" ∧
    (eligibleContract ∧ coveredConsideration ∧ nonexcludedPortionVerified ∧ net = gross - reduction)

end QuebecLaw.TaxationAct.Provisions5581To5790
