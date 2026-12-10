namespace QuebecLaw.PrescriptionDrugInsurance.Provisions001To065

/-- Verify the archived version and applicable transition rules before application. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

/-- A-29.01, s. 1. Identifies the plan established by the Act. -/
def planEstablished (law : Applicability)
    (schemeIsBasicPrescriptionDrugInsurancePlan : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (schemeIsBasicPrescriptionDrugInsurancePlan)

/-- A-29.01, s. 2. Models the paired statutory aims of access and minimum coverage. -/
def basicPlanPurpose (law : Applicability)
    (supportsReasonableFairAccess providesMinimumCoverage : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (supportsReasonableFairAccess ∧ providesMinimumCoverage)

/-- A-29.01, s. 3. Models alternative public and private providers of coverage. -/
def authorizedCoverageSources (law : Applicability)
    (board groupInsurer employeeBenefitAdministrator : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (board ∨ groupInsurer ∨ employeeBenefitAdministrator)

/-- A-29.01, s. 4. Models the insurer class and regulatory authorization. -/
def insurerDefinition (law : Applicability)
    (legalPerson amfAuthorizedInsuranceOfPersons : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (legalPerson ∧ amfAuthorizedInsuranceOfPersons)

/-- A-29.01, s. 5. Models ordinary eligibility and regulatory classes. -/
def basicPlanEligibility (law : Applicability)
    (quebecResident registeredUnderHealthInsuranceAct prescribedClass : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (quebecResident ∧ registeredUnderHealthInsuranceAct ∨ prescribedClass)

/-- A-29.01, s. 5.1. Models cessation from departure for settlement in another province. -/
def interprovincialDepartureEndsEligibility (law : Applicability)
    (eligible settlesInAnotherProvince hasLeftQuebec : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (eligible ∧ settlesInAnotherProvince ∧ hasLeftQuebec)

/-- A-29.01, s. 6. Models basic plan exclusion for qualifying equivalent coverage. -/
def equivalentPublicCoverageExclusion (law : Applicability)
    (prescribedClass otherwiseEntitledToEquivalentCoverage : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (prescribedClass ∧ otherwiseEntitledToEquivalentCoverage)

/-- A-29.01, s. 7. Models territorial and subject-matter scope regardless of individual risk. -/
def basicCoveredCostsScope (law : Applicability)
    (eligible providedInQuebec pharmaceuticalServiceOrMedication : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (eligible ∧ providedInQuebec ∧ pharmaceuticalServiceOrMedication)

/-- A-29.01, s. 8. Models two classes of items covered by the basic plan. -/
def basicCoverageCategories (law : Applicability)
    (regulatedPharmaceuticalService coveredListedMedication : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (regulatedPharmaceuticalService ∨ coveredListedMedication)

/-- A-29.01, s. 8.1. Models tariff gate for an owner pharmacist’s fee claim on a covered service. -/
def privateServiceFeeTariffGate (law : Applicability)
    (coveredPrivatePlanService feeClaimed tariffApplicable : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredPrivatePlanService ∧ feeClaimed → tariffApplicable)

/-- A-29.01, s. 8.1.1. Models the invoice duty subject to identified no-contribution services. -/
def itemizedInvoiceGate (law : Applicability)
    (chargesForCoveredService exemptNoContributionService itemizedInvoiceGiven : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (chargesForCoveredService ∧ ¬ exemptNoContributionService → itemizedInvoiceGiven)

/-- A-29.01, s. 8.1.2. Models equal purchase and sale price for covered medication sold to a covered person. -/
def coveredMedicationPrice (law : Applicability)
    (pharmacistPaid salePrice : Nat)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (salePrice = pharmacistPaid)

/-- A-29.01, s. 8.1.3. Models the annual reporting duty by purchased brand. -/
def genericPurchasesAnnualReport (law : Applicability)
    (ownerPharmacist purchasedListedGeneric filedAnnualReportForBrand : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (ownerPharmacist ∧ purchasedListedGeneric → filedAnnualReportForBrand)

/-- A-29.01, s. 8.2. Identifies when excess cost falls outside contribution and its maximum. -/
def excessMedicationCostOutsideContribution (law : Applicability)
    (costCents coveredMaximumCents : Nat)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredMaximumCents < costCents)

/-- A-29.01, s. 9. Models the alternative-coverage cost exclusion. -/
def otherwiseEntitledCostExclusion (law : Applicability)
    (availableUnderOtherStatutoryCoverage eligiblePersonOtherwiseEntitled : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (availableUnderOtherStatutoryCoverage ∧ eligiblePersonOtherwiseEntitled)

/-- A-29.01, s. 10. Models general payment duty and exemption gate. -/
def annualPremiumPaymentDuty (law : Applicability)
    (eligible applicablePremiumOrAssessment exemptUnderAct : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (eligible ∧ applicablePremiumOrAssessment ∧ ¬ exemptUnderAct)

/-- A-29.01, s. 11. Models maximum for required contribution per reference period. -/
def referencePeriodContributionCap (law : Applicability)
    (contributionCents maximumCents : Nat)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (contributionCents ≤ maximumCents)

/-- A-29.01, s. 12. Models the 30 percent cap for whole-number rates in the archived July 2026 edition. -/
def coinsuranceCap (law : Applicability)
    (wholePercent : Nat)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (wholePercent ≤ 30)

/-- A-29.01, s. 13. Models the July 2026 annual cap using eligible aggregate contributions. -/
def annualAdultContributionCap (law : Applicability)
    (aggregateContributionCents : Nat)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (aggregateContributionCents ≤ 126300)

/-- A-29.01, s. 13.1. Models the annually fixed date for revisions to §12 and §13 amounts. -/
def capRevisionDate (law : Applicability)
    (month day : Nat)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (month = 7 ∧ day = 1)

/-- A-29.01, s. 14. Models the time of testing contribution after status changes. -/
def contributionAfterStatusChange (law : Applicability)
    (situationChanged usesNewSituationAtServiceOrMedicationAcquisition : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (situationChanged → usesNewSituationAtServiceOrMedicationAcquisition)

/-- A-29.01, s. 15. Models the senior branch of Board coverage. -/
def seniorPublicCoverageGate (law : Applicability)
    (age : Nat)
    (privateMember privateBeneficiary : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (65 ≤ age ∧ ¬ privateMember ∧ ¬ privateBeneficiary)

/-- A-29.01, s. 15.1. Models the non-insurance formation purpose criterion. -/
def privatelyCoveredGroupFormationGate (law : Applicability)
    (formedForPurposeOtherThanContractingInsurance : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (formedForPurposeOtherThanContractingInsurance)

/-- A-29.01, s. 16. Models basic conditions requiring private plan membership. -/
def mandatoryPrivateMembershipGate (law : Applicability)
    (eligible excludedUnderSection15FirstThreeParagraphs partOfQualifyingPrivateGroup : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (eligible ∧ ¬ excludedUnderSection15FirstThreeParagraphs ∧ partOfQualifyingPrivateGroup)

/-- A-29.01, s. 17. Models the under-18 branch of the child definition. -/
def minorChildDefinition (law : Applicability)
    (age : Nat)
    (eligible parentalAuthorityExercised : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (age < 18 ∧ eligible ∧ parentalAuthorityExercised)

/-- A-29.01, s. 18. Models initial conditions on a member responsible for dependent coverage. -/
def dependentCoverageDutyGate (law : Applicability)
    (eligible section15Applies privateGroupMember : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (eligible ∧ ¬ section15Applies ∧ privateGroupMember)

/-- A-29.01, s. 18.1. Models exception shifting child coverage duty to the other parent. -/
def otherParentPrivateCoverageDuty (law : Applicability)
    (parentsDifferentDomiciles domiciledParentCoveredUnder15 otherParentMemberOrQualifies : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (parentsDifferentDomiciles ∧ domiciledParentCoveredUnder15 ∧ otherParentMemberOrQualifies)

/-- A-29.01, s. 19. Models the Board registration class under paragraph 4. -/
def boardRegistrationClass (law : Applicability)
    (coveredUnderSection15Paragraph4 : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredUnderSection15Paragraph4)

/-- A-29.01, s. 20. Models responsibility for Board registration and exception. -/
def registrationOfDependants (law : Applicability)
    (section15Paragraph1Or3Or4 coveredDependantDomiciledWithPerson anotherPersonRequiredToProvideCoverage : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (section15Paragraph1Or3Or4 ∧ coveredDependantDomiciledWithPerson ∧ ¬ anotherPersonRequiredToProvideCoverage)

/-- A-29.01, s. 21. Models reporting trigger for a change to supporting facts. -/
def registrationChangeNotification (law : Applicability)
    (registrationSupportingInformationChanged : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (registrationSupportingInformationChanged)

/-- A-29.01, s. 22. Models the regulatory class of additional pharmaceutical services paid by the Board. -/
def boardOtherPharmaceuticalServicesPayment (law : Applicability)
    (pharmaceuticalServiceDesignatedByRegulation : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (pharmaceuticalServiceDesignatedByRegulation)

/-- A-29.01, s. 23. Models July 2026 maximum annual premium for eligible Board-covered persons. -/
def boardAnnualPremiumCap (law : Applicability)
    (annualPremiumCents : Nat)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (annualPremiumCents ≤ 78900)

/-- A-29.01, s. 24. Models monthly child-premium exemption gate. -/
def monthlyChildPremiumExemption (law : Applicability)
    (qualifyingChild parentalAuthorityByCoveredSection15PersonDuringMonth : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingChild ∧ parentalAuthorityByCoveredSection15PersonDuringMonth)

/-- A-29.01, s. 24.1. Models two conditions on senior annual premium exemption. -/
def annualSeniorPremiumExemptionGate (law : Applicability)
    (age65OrOverThroughoutYear receivesGuaranteedIncomeSupplement : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (age65OrOverThroughoutYear ∧ receivesGuaranteedIncomeSupplement)

/-- A-29.01, s. 25. Models whole-calendar-year absence and retained status conditions. -/
def absencePremiumExemption (law : Applicability)
    (outsideQuebecEntireCalendarYear retainsQuebecResidentStatus : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (outsideQuebecEntireCalendarYear ∧ retainsQuebecResidentStatus)

/-- A-29.01, s. 26. Models July 2026 annual deductible and its monthly partition. -/
def boardAnnualDeductible (law : Applicability)
    (annualCents monthlyCents : Nat)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (annualCents = 25500 ∧ monthlyCents * 12 = annualCents)

/-- A-29.01, s. 27. Models July 2026 public plan coinsurance rate. -/
def boardCoinsuranceRate (law : Applicability)
    (wholePercent : Nat)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (wholePercent = 30)

/-- A-29.01, s. 28. Models the July 2026 two annual cap tiers with the exact below-94-percent comparison. -/
def boardMaximumContribution (law : Applicability)
    (age adjustedReceivedCents adjustedMaximumCents annualCapCents : Nat)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (0 < adjustedMaximumCents ∧ annualCapCents = (if 65 ≤ age ∧ 100 * adjustedReceivedCents < 94 * adjustedMaximumCents then 69700 else 126300))

/-- A-29.01, s. 28.1. Models date of annual revisions to specified Board plan amounts. -/
def boardAdjustmentDate (law : Applicability)
    (month day : Nat)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (month = 7 ∧ day = 1)

/-- A-29.01, s. 29. Models the two initial exempt categories. -/
def dependentContributionExemption (law : Applicability)
    (child personWithFunctionalImpairment : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (child ∨ personWithFunctionalImpairment)

/-- A-29.01, s. 30. Models non-exempt contribution duty for public coverage. -/
def boardContributionDuty (law : Applicability)
    (personCoveredUnder15 personExempt serviceHasNoContribution : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (personCoveredUnder15 ∧ ¬ personExempt ∧ ¬ serviceHasNoContribution)

/-- A-29.01, s. 31. Models the trigger for collecting the applicable contribution. -/
def providerMustCollect (law : Applicability)
    (providesCoveredServiceOrMedication personCoveredUnder15 : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (providesCoveredServiceOrMedication ∧ personCoveredUnder15)

/-- A-29.01, s. 32. Models remaining-month exemption upon full payment of the maximum. -/
def remainderOfMonthContributionExemption (law : Applicability)
    (monthlyMaximumFullyPaid sameMonth : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (monthlyMaximumFullyPaid ∧ sameMonth)

/-- A-29.01, s. 33. Models scope of the direct claim adjustment rule. -/
def directBoardReimbursementScope (law : Applicability)
    (personCoveredUnder15 claimsUnderHealthInsuranceAct12 coveredServiceOrMedication : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (personCoveredUnder15 ∧ claimsUnderHealthInsuranceAct12 ∧ coveredServiceOrMedication)

/-- A-29.01, s. 34. Models the three classes subject to the private plan division. -/
def privateDivisionScope (law : Applicability)
    (eligibleOutside15 groupInsurer benefitAdministrator : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (eligibleOutside15 ∨ groupInsurer ∨ benefitAdministrator)

/-- A-29.01, s. 35. Models trigger for minimum coverage despite contrary stipulations. -/
def privateBasicPlanMinimumScope (law : Applicability)
    (groupInsuranceOrBenefitPlan coversPharmaceuticalServicesAndDrugsForListedRisks : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (groupInsuranceOrBenefitPlan ∧ coversPharmaceuticalServicesAndDrugsForListedRisks)

/-- A-29.01, s. 36. Identifies coverage portion treated as divisible. -/
def basicPlanPortionDivisible (law : Applicability)
    (groupContractOrBenefitPlan incorporatesBasicCoverage : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (groupContractOrBenefitPlan ∧ incorporatesBasicCoverage)

/-- A-29.01, s. 37. Models prohibition on refusing membership due to specified health risk. -/
def healthRiskMembershipProhibition (law : Applicability)
    (basicPlanCoverage refusesBecauseOfHealthRisk : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (basicPlanCoverage ∧ refusesBecauseOfHealthRisk)

/-- A-29.01, s. 38. Models the insurer’s minimum-coverage floor. -/
def groupInsurerCoverageFloor (law : Applicability)
    (contractForSection16GroupAndSpecifiedRisks equivalentCoverageThroughout : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (contractForSection16GroupAndSpecifiedRisks → equivalentCoverageThroughout)

/-- A-29.01, s. 39. Models the employee-benefit administrator’s minimum-coverage floor. -/
def employeeBenefitCoverageFloor (law : Applicability)
    (planForSection16GroupAndSpecifiedRisks equivalentCoverageThroughout : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (planForSection16GroupAndSpecifiedRisks → equivalentCoverageThroughout)

/-- A-29.01, s. 40. Models the archived reporting rule subject to affirmative commencement verification. -/
def insurerMembershipReportingIfCommenced (law : Applicability)
    (commencementVerified regulatedMembershipInformation transmittedToBoardAsPrescribed : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (commencementVerified ∧ (regulatedMembershipInformation → transmittedToBoardAsPrescribed))

/-- A-29.01, s. 41. Models the three prohibited grounds for defining a group. -/
def privateGroupCompositionBar (law : Applicability)
    (determinedByAge determinedBySex determinedByHealth : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ (determinedByAge ∨ determinedBySex ∨ determinedByHealth))

/-- A-29.01, s. 42. Models coverage duty and senior election exception. -/
def groupMemberCoverageDuty (law : Applicability)
    (planForQualifyingPrivateGroup includesDrugCoverage seniorElectsNotToJoin : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (planForQualifyingPrivateGroup ∧ includesDrugCoverage ∧ ¬ seniorElectsNotToJoin)

/-- A-29.01, s. 42.1. Models the rule against offering or continuing specified coverage to non-members of the group. -/
def nonmemberCoverageBar (law : Applicability)
    (privateGroupPlanWithCoveredCosts personNotMember : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (privateGroupPlanWithCoveredCosts ∧ personNotMember)

/-- A-29.01, s. 42.2. Models baseline coverage floor for individual contracts operating as group coverage. -/
def individualContractCoverageFloor (law : Applicability)
    (contractCoversSpecifiedRisks groupCharacteristics offeredToSection16Group equivalentBasicCoverage : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (contractCoversSpecifiedRisks ∧ groupCharacteristics ∧ offeredToSection16Group → equivalentBasicCoverage)

/-- A-29.01, s. 42.2.1. Models prohibition on restrictions of a beneficiary’s pharmacist choice. -/
def beneficiaryPharmacistChoice (law : Applicability)
    (groupInsuranceOrEmployeePlan restrictsBeneficiaryChoice : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (groupInsuranceOrEmployeePlan → ¬ restrictsBeneficiaryChoice)

/-- A-29.01, s. 43. Models risk-pooling duty for private-plan providers. -/
def basicPlanRiskPooling (law : Applicability)
    (coveredGroupInsurerOrAdministrator poolsBasicPlanRisks : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredGroupInsurerOrAdministrator → poolsBasicPlanRisks)

/-- A-29.01, s. 44. Models private premium setting by negotiation or agreement. -/
def privatePlanPremiumNegotiation (law : Applicability)
    (basicPlanPremiumOrAssessment negotiatedOrAgreedByParties : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (basicPlanPremiumOrAssessment → negotiatedOrAgreedByParties)

/-- A-29.01, s. 44.1. Models equivalent coverage exemption from payroll deductions. -/
def payrollDeductionException (law : Applicability)
    (proofOfEquivalentCoverageUnderAnotherGroupPlan membershipConditionOfEmployment : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (proofOfEquivalentCoverageUnderAnotherGroupPlan ∧ ¬ membershipConditionOfEmployment)

/-- A-29.01, s. 45. Models annual renewal by operation of law excluding the text marked not in force. -/
def automaticGroupRenewal (law : Applicability)
    (basicPlanCoverage atAnnualExpiry contraryNoticeByInsurerOrPolicyholder : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (basicPlanCoverage ∧ atAnnualExpiry ∧ ¬ contraryNoticeByInsurerOrPolicyholder)

/-- A-29.01, s. 46. Models bar on invoking contractual or Civil Code provisions to deny or reduce basic coverage. -/
def basicPlanCoverageCannotBeDeniedByClause (law : Applicability)
    (basicCoverage invokesClauseOrCivilCodeToDenyOrReduce : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (basicCoverage → ¬ invokesClauseOrCivilCodeToDenyOrReduce)

/-- A-29.01, s. 47. Models nonpayment and notice conditions on cancellation. -/
def nonpaymentCancellationGate (law : Applicability)
    (daysSinceNotice : Nat)
    (failedToPay noticeSentToLastKnownAddress : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (failedToPay ∧ noticeSentToLastKnownAddress ∧ 30 ≤ daysSinceNotice)

/-- A-29.01, s. 48. Models plan-wide notice and waiting period before termination. -/
def benefitPlanTerminationGate (law : Applicability)
    (daysSinceNotice : Nat)
    (sentToLastKnownAddressOfEveryMember : Prop)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (sentToLastKnownAddressOfEveryMember ∧ 30 ≤ daysSinceNotice)

/-- A-29.01, s. 49. Models minimum continuity from the beginning of a covered work stoppage. -/
def workStoppageCoverageMinimum (law : Applicability)
    (coverageDays : Nat)
    : Prop :=
  law.verifiedArchivedApplicability ∧ (30 ≤ coverageDays)

end QuebecLaw.PrescriptionDrugInsurance.Provisions001To065
