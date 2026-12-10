import Std.Internal.Rat

namespace QuebecLaw.TaxationAct.Provisions6841To7040

open Std.Internal

/-- The caller verifies the edition and any governing transitional rules for the facts. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

/-- I-3, s. 1029.8.61.96.10. Recognizes the relationship gate for an eligible care receiver. -/
def carereceiverRelationshipGate (law : Applicability)
    (qualifyingRelation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingRelation)

/-- I-3, s. 1029.8.61.96.11. Requires the cited impairment assessment rule. -/
def impairmentAssessmentReference (law : Applicability)
    (assessmentUnder752017 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (assessmentUnder752017)

/-- I-3, s. 1029.8.61.96.12. Models the Québec residence and non-dependency gates for the impairment credit. -/
def caregiverPersonalGate (law : Applicability)
    (residentAtYearEnd dependentOnAnother : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (residentAtYearEnd ∧ ¬ dependentOnAnother)

/-- I-3, s. 1029.8.61.96.13. Models the personal gates for the cohabiting caregiver credit. -/
def cohabitingCaregiverPersonalGate (law : Applicability)
    (residentAtYearEnd dependentOnAnother : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (residentAtYearEnd ∧ ¬ dependentOnAnother)

/-- I-3, s. 1029.8.61.96.14. Models the deceased caregiver residence deeming trigger. -/
def deceasedCaregiverResidence (law : Applicability)
    (quebecResidentImmediatelyBeforeDeath : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (quebecResidentImmediatelyBeforeDeath)

/-- I-3, s. 1029.8.61.96.15. Models the non-spouse condition of dependency. -/
def dependencyNonSpouseGate (law : Applicability)
    (isSpouse : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ isSpouse)

/-- I-3, s. 1029.8.61.96.16. Models the age-18 adjustment for the specified eligible carereceiver amounts. -/
def newAdultCareCreditProration (law : Applicability)
    (original result : Rat)
    (monthsAfterTurning18 : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (monthsAfterTurning18 < 12 ∧ result = original * (Int.ofNat monthsAfterTurning18 : Rat) / 12)

/-- I-3, s. 1029.8.61.96.17. Subtracts the classified financial-assistance increase attributable to the adult child. -/
def caregiverAssistanceReduction (law : Applicability)
    (original attributableIncrease result : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (result = original - attributableIncrease)

/-- I-3, s. 1029.8.61.96.18. Models the remuneration bar for assistance provided to the person. -/
def caregiverRemunerationBar (law : Applicability)
    (receivedRemuneration reasonablyExpectsRemuneration : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ (receivedRemuneration ∨ reasonablyExpectsRemuneration))

/-- I-3, s. 1029.8.61.96.19. Models the minimum ordinary cohabitation per individual in the competing claimant trigger. -/
def multipleCohabitantsGate (law : Applicability)
    (firstDays secondDays : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (90 ≤ firstDays ∧ 90 ≤ secondDays)

/-- I-3, s. 1029.8.61.96.20. Models filing with the return or prior filing for an advance under §1029.8.61.96.23. -/
def impairmentCaregiverFilingGate (law : Applicability)
    (filedWithReturn alreadyFiledForAdvance : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (filedWithReturn ∨ alreadyFiledForAdvance)

/-- I-3, s. 1029.8.61.96.21. Models the filing gate for the cohabiting branch. -/
def cohabitingCaregiverFilingGate (law : Applicability)
    (requiredMaterialFiled : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (requiredMaterialFiled)

/-- I-3, s. 1029.8.61.96.22. Models the exclusion if the claimant or qualifying spouse meets the incorporated tax exemptions. -/
def caregiverTaxExemptionBar (law : Applicability)
    (claimantExempt qualifyingSpouseExempt : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ (claimantExempt ∨ qualifyingSpouseExempt))

/-- I-3, s. 1029.8.61.96.23. Models the advance application year, deadline and prescribed form. -/
def caregiverAdvanceApplication (law : Applicability)
    (year month day : Nat)
    (inPrescribedForm : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (2020 < year ∧ (month < 12 ∨ month = 12 ∧ day ≤ 1) ∧ inPrescribedForm)

/-- I-3, s. 1029.8.61.96.24. Restricts the information-demand power to the advance applicant. -/
def caregiverAdvanceEvidencePower (law : Applicability)
    (advanceApplicant : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (advanceApplicant)

/-- I-3, s. 1029.8.61.96.25. Recognizes discretion on a classified statutory non-grant ground. -/
def caregiverAdvanceNeedNotGrant (law : Applicability)
    (statutoryNonGrantGround : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (statutoryNonGrantGround)

/-- I-3, s. 1029.8.61.96.26. Models the cessation or suspension trigger on classified facts. -/
def caregiverAdvanceCessation (law : Applicability)
    (statutoryCessationGround : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (statutoryCessationGround)

/-- I-3, s. 1029.8.61.96.27. Models the new-information gate for changing advance payments. -/
def caregiverAdvanceRevision (law : Applicability)
    (newMaterialSupportsStatutoryGround : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (newMaterialSupportsStatutoryGround)

/-- I-3, s. 1029.8.61.97. Models age and Québec residence at the December 31 reference time. -/
def rehabilitationCreditAgeResidence (law : Applicability)
    (age : Nat)
    (residentInQuebec : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (70 ≤ age ∧ residentInQuebec)

/-- I-3, s. 1029.8.61.98. Computes 20 percent of the already-limited aggregate of eligible stays. -/
def rehabilitationCreditAmount (law : Applicability)
    (eligibleExpenseAggregate credit : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (credit = eligibleExpenseAggregate / 5)

/-- I-3, s. 1029.8.61.99. Excludes classified amounts from rehabilitation stay expense. -/
def rehabilitationExpenseExclusion (law : Applicability)
    (excludedAmount : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ excludedAmount)

/-- I-3, s. 1029.8.61.100. Models age and Québec residence at the December 31 reference time. -/
def independentLivingAgeResidence (law : Applicability)
    (age : Nat)
    (residentInQuebec : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (70 ≤ age ∧ residentInQuebec)

/-- I-3, s. 1029.8.61.101. Computes 20 percent of qualified expenses above the $250 threshold. -/
def independentLivingCreditAmount (law : Applicability)
    (qualifiedExpenseAggregate credit : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (credit = (if qualifiedExpenseAggregate ≤ 250 then 0 else qualifiedExpenseAggregate - 250) / 5)

/-- I-3, s. 1029.8.61.102. Excludes classified amounts from equipment expenses. -/
def independentLivingExpenseExclusion (law : Applicability)
    (excludedAmount : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ excludedAmount)

/-- I-3, s. 1029.8.61.103. Models the direct or qualifying deemed-resident spouse route for residence. -/
def seniorAssistanceResidenceGate (law : Applicability)
    (residentInQuebec spouseDeemedResidentThroughout formerlyResidentInQuebec : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (residentInQuebec ∨ spouseDeemedResidentThroughout ∧ formerlyResidentInQuebec)

/-- I-3, s. 1029.8.61.104. Restricts the senior assistance deemed payment to the eligible individual. -/
def seniorAssistanceClaimant (law : Applicability)
    (eligibleIndividual : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (eligibleIndividual)

/-- I-3, s. 1029.8.61.105. Models the two-eligible-spouse trigger for the special rule. -/
def seniorAssistanceSharedGate (law : Applicability)
    (eligibleSpouseAlsoEligible : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (eligibleSpouseAlsoEligible)

/-- I-3, s. 1029.8.61.106. Models filing material with the return for §1029.8.61.105. -/
def seniorAllocationFilingGate (law : Applicability)
    (requiredMaterialFiledWithReturn : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (requiredMaterialFiledWithReturn)

/-- I-3, s. 1029.8.61.107. Models the trigger for Minister allocation when neither eligible spouse files the prescribed form. -/
def seniorAssistanceUnfiledAllocation (law : Applicability)
    (eligibleSpouseAlsoEligible claimantFiled spouseFiled : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (eligibleSpouseAlsoEligible ∧ ¬ claimantFiled ∧ ¬ spouseFiled)

/-- I-3, s. 1029.8.62. Models the certified adoption organization definition. -/
def adoptionCertifiedOrganization (law : Applicability)
    (ministerCertified certificationInEffect : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ministerCertified ∧ certificationInEffect)

/-- I-3, s. 1029.8.63. Models the claimant’s December 31 Québec residence gate. -/
def adoptionCreditResidence (law : Applicability)
    (residentDecember31 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (residentDecember31)

/-- I-3, s. 1029.8.64. Models documentary alternatives for filing with the fiscal return. -/
def adoptionClaimFiling (law : Applicability)
    (certificateOrJudgmentFiledWithReturn qualifyingJusticeConfirmationFiledWithReturn : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (certificateOrJudgmentFiledWithReturn ∨ qualifyingJusticeConfirmationFiledWithReturn)

/-- I-3, s. 1029.8.65. Models the adoption credit bar where either spouse is exempt under an incorporated rule. -/
def adoptionClaimTaxExemptionBar (law : Applicability)
    (claimantExempt spouseExempt : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ (claimantExempt ∨ spouseExempt))

/-- I-3, s. 1029.8.66. Models the competing-claim trigger for one adoption. -/
def multipleAdoptionClaimants (law : Applicability)
    (moreThanOneOtherwiseEligibleForSameAdoption : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (moreThanOneOtherwiseEligibleForSameAdoption)

/-- I-3, s. 1029.8.66.1. Models the insurance exclusion in the treatment definition. -/
def inseminationCoverageExclusion (law : Applicability)
    (activityCostCoveredUnderHealthInsurance : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ activityCostCoveredUnderHealthInsurance)

/-- I-3, s. 1029.8.66.2. Models the Québec residency threshold for the deemed payment. -/
def fertilityCreditResidence (law : Applicability)
    (residentInQuebecAtDecember31 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (residentInQuebecAtDecember31)

/-- I-3, s. 1029.8.66.3. Requires the prescribed filing for the fertility credit. -/
def fertilityCreditFiling (law : Applicability)
    (prescribedMaterialFiled : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (prescribedMaterialFiled)

/-- I-3, s. 1029.8.66.4. Models the fertility credit bar where either spouse is exempt under an incorporated rule. -/
def fertilityCreditTaxExemptionBar (law : Applicability)
    (claimantExempt spouseExempt : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ (claimantExempt ∨ spouseExempt))

/-- I-3, s. 1029.8.66.5. Models the joint expense trigger by parental project and year. -/
def fertilityCreditAggregateGate (law : Applicability)
    (multiplePayersForProject : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (multiplePayersForProject)

/-- I-3, s. 1029.8.66.5.1. Selects the table branch for a claimant with eligible spouse. -/
def fertilitySpouseRateSchedule (law : Applicability)
    (hasEligibleSpouse : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (hasEligibleSpouse)

/-- I-3, s. 1029.8.66.5.2. Selects the table branch for a claimant without eligible spouse. -/
def fertilityIndividualRateSchedule (law : Applicability)
    (hasEligibleSpouse : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ hasEligibleSpouse)

/-- I-3, s. 1029.8.66.5.3. Models the December 1 advance application gate. -/
def fertilityAdvanceDeadline (law : Applicability)
    (month day : Nat)
    (prescribedFormAndInformation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((month < 12 ∨ month = 12 ∧ day ≤ 1) ∧ prescribedFormAndInformation)

/-- I-3, s. 1029.8.66.5.4. Selects the spouse branch for the advance calculation. -/
def fertilityAdvanceSpouseTable (law : Applicability)
    (hasSpouseAtStatutoryTime : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (hasSpouseAtStatutoryTime)

/-- I-3, s. 1029.8.66.5.5. Selects the no-spouse branch for the advance calculation. -/
def fertilityAdvanceIndividualTable (law : Applicability)
    (hasSpouseAtStatutoryTime : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ hasSpouseAtStatutoryTime)

/-- I-3, s. 1029.8.66.5.6. Limits the power to demand prescribed material to advance applicants. -/
def fertilityAdvanceDemand (law : Applicability)
    (advanceApplicant : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (advanceApplicant)

/-- I-3, s. 1029.8.66.5.7. Models discretion not to grant advance on classified grounds. -/
def fertilityAdvanceNonGrant (law : Applicability)
    (statutoryNonGrantGround : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (statutoryNonGrantGround)

/-- I-3, s. 1029.8.66.5.8. Models new evidence as a condition to adjust the advance. -/
def fertilityAdvanceReview (law : Applicability)
    (newMaterialSupportsStatutoryGround : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (newMaterialSupportsStatutoryGround)

/-- I-3, s. 1029.8.66.6. Models supervision as a condition for an artistic, cultural, recreational or developmental activity. -/
def childActivitySupervision (law : Applicability)
    (supervised : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (supervised)

/-- I-3, s. 1029.8.66.7. Excludes amounts deducted in computing income or taxable income. -/
def childActivityDeductionBar (law : Applicability)
    (deductedFromIncomeOrTaxableIncome : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ deductedFromIncomeOrTaxableIncome)

/-- I-3, s. 1029.8.66.8. Models the impairment and aggregate threshold gates for the additional expense. -/
def childImpairmentAdditionalExpense (law : Applicability)
    (eligibleChildWithImpairment statutoryExpenseThresholdMet : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (eligibleChildWithImpairment ∧ statutoryExpenseThresholdMet)

/-- I-3, s. 1029.8.66.9. Models personal residence, exclusion and filing gates. -/
def childActivityClaimant (law : Applicability)
    (residentAtDecember31 excludedIndividual filedFiscalReturn : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (residentAtDecember31 ∧ ¬ excludedIndividual ∧ filedFiscalReturn)

/-- I-3, s. 1029.8.66.10. Models the multiple-claimant trigger for the same child. -/
def childActivityConcurrentClaims (law : Applicability)
    (multipleEligibleClaimantsForSameChild : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (multipleEligibleClaimantsForSameChild)

/-- I-3, s. 1029.8.67. Models two negative definitional gates for child care expense. -/
def childCareExpenseExclusions (law : Applicability)
    (prescribed excludedUnder68 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ prescribed ∧ ¬ excludedUnder68)

/-- I-3, s. 1029.8.67.1. Applies the additional inclusion despite the general definition. -/
def childCareAdditionalInclusion (law : Applicability)
    (statutoryAdditionalExpense : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (statutoryAdditionalExpense)

/-- I-3, s. 1029.8.68. Excludes the already-classified §68 amount. -/
def childCareExpenseExcluded (law : Applicability)
    (classifiedSection68Amount : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (classifiedSection68Amount)

/-- I-3, s. 1029.8.68.1. Restricts the temporary expansion to the two specified taxation years. -/
def pandemicChildCareYears (law : Applicability)
    (taxYear : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (taxYear = 2020 ∨ taxYear = 2021)

/-- I-3, s. 1029.8.69. Recognizes optional inclusion of designated amounts in the aggregate. -/
def childCareAggregateInclusion (law : Applicability)
    (satisfiesStatutoryInclusion : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (satisfiesStatutoryInclusion)

/-- I-3, s. 1029.8.73. Models the split Canadian residence trigger. -/
def childCarePartYearCanada (law : Applicability)
    (residentSomePart nonresidentSomePart : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (residentSomePart ∧ nonresidentSomePart)

/-- I-3, s. 1029.8.74. Models the Québec residence despite absence from Canada trigger. -/
def childCareAbsenceFromCanada (law : Applicability)
    (absentFromCanada residentInQuebecForSomeOrAllYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (absentFromCanada ∧ residentInQuebecForSomeOrAllYear)

/-- I-3, s. 1029.8.75. Models the location and time gates for the cross-border exception. -/
def childCareBorderGate (law : Applicability)
    (residentInCanadaNearUSBoundary expensesIncurredWhileSoResident : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (residentInCanadaNearUSBoundary ∧ expensesIncurredWhileSoResident)

/-- I-3, s. 1029.8.76. Models the eligible-child requirement for the specified cross-references. -/
def childCareEligiblePersonGate (law : Applicability)
    (eligibleChildForTaxYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (eligibleChildForTaxYear)

/-- I-3, s. 1029.8.77.1. Selects the modified income rule for a person not resident in Canada throughout the year. -/
def childCareFamilyIncomeNonresident (law : Applicability)
    (canadaResidentThroughoutYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ canadaResidentThroughoutYear)

/-- I-3, s. 1029.8.79. Models the Québec residence or qualifying Canadian resident business route at year end. -/
def childCareCreditResidenceGate (law : Applicability)
    (residentInQuebec residentElsewhereInCanada carriedOnBusinessInQuebec : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (residentInQuebec ∨ residentElsewhereInCanada ∧ carriedOnBusinessInQuebec)

/-- I-3, s. 1029.8.80. Identifies threshold branch for the 78 percent rate. -/
def childCareLowestIncomeRate (law : Applicability)
    (income ceiling : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (income ≤ ceiling)

/-- I-3, s. 1029.8.80.0.1. Models the jointly eligible couple trigger. -/
def childCareCreditEligibleCouple (law : Applicability)
    (eligibleSpouse alsoQualifiesUnder79 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (eligibleSpouse ∧ alsoQualifiesUnder79)

/-- I-3, s. 1029.8.80.1. Requires the prescribed spousal certificate with the fiscal return. -/
def childCareSpouseFilingGate (law : Applicability)
    (certificateFromSpouseInPrescribedFormFiledWithReturn : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (certificateFromSpouseInPrescribedFormFiledWithReturn)

/-- I-3, s. 1029.8.80.2. Models the October 15 advance application condition. -/
def childCareAdvanceDeadline (law : Applicability)
    (month day : Nat)
    (prescribedFormAndInformation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((month < 10 ∨ month = 10 ∧ day ≤ 15) ∧ prescribedFormAndInformation)

/-- I-3, s. 1029.8.80.4. Limits the associated information demand to an advance applicant. -/
def childCareAdvanceDemand (law : Applicability)
    (advanceApplicant : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (advanceApplicant)

/-- I-3, s. 1029.8.80.5. Models discretion not to grant the advance on classified facts. -/
def childCareAdvanceNonGrant (law : Applicability)
    (statutoryNonGrantGround : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (statutoryNonGrantGround)

/-- I-3, s. 1029.8.80.6. Models the classified basis for ceasing or suspending payment. -/
def childCareAdvanceCessation (law : Applicability)
    (statutoryCessationGround : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (statutoryCessationGround)

/-- I-3, s. 1029.8.80.7. Models the new-information gate for adjusting advance payments. -/
def childCareAdvanceModification (law : Applicability)
    (newMaterialSupportsStatutoryGround : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (newMaterialSupportsStatutoryGround)

/-- I-3, s. 1029.8.81. Limits the aggregate adjustment to computing the annual credit. -/
def childCareAggregateAdjustmentScope (law : Applicability)
    (computingQualifiedChildCareExpenseFor79 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (computingQualifiedChildCareExpenseFor79)

/-- I-3, s. 1029.8.116.1. Models which ministers can designate an educational institution for the statutory program. -/
def workPremiumDesignatedInstitution (law : Applicability)
    (designatedByEducationMinister designatedByHigherEducationMinister : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (designatedByEducationMinister ∨ designatedByHigherEducationMinister)

/-- I-3, s. 1029.8.116.2. Models the four qualifying status alternatives. -/
def workPremiumStatusGate (law : Applicability)
    (citizen registeredUnderIndianAct permanentResident grantedAsylum : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (citizen ∨ registeredUnderIndianAct ∨ permanentResident ∨ grantedAsylum)

/-- I-3, s. 1029.8.116.2.0.1. Models the disability-related full-time studies deeming trigger. -/
def partTimeDeemedFullTime (law : Applicability)
    (majorFunctionalDeficiency studiesPartTimeForThatReason : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (majorFunctionalDeficiency ∧ studiesPartTimeForThatReason)

/-- I-3, s. 1029.8.116.2.1. Models the trigger to deem former employment income zero. -/
def formerEmploymentIncomeZero (law : Applicability)
    (allAmountsAreFormerEmploymentBenefitValues : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (allAmountsAreFormerEmploymentBenefitValues)

/-- I-3, s. 1029.8.116.2.2. Selects the family-member branch of the Minister’s transition-to-work determination. -/
def transitionToWorkFamilyBranch (law : Applicability)
    (individualIsFamilyMember : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individualIsFamilyMember)

/-- I-3, s. 1029.8.116.4. Triggers the hypothetical whole-year Québec and Canadian residence computation. -/
def workPremiumPartYearIncome (law : Applicability)
    (residentInCanadaThroughout : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ residentInCanadaThroughout)

/-- I-3, s. 1029.8.116.5. Models eligibility, residence and required-return gates for the general premium. -/
def workPremiumResidenceAndFiling (law : Applicability)
    (eligibleIndividual quebecResidentAtYearEnd requiredReturnsFiled : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (eligibleIndividual ∧ quebecResidentAtYearEnd ∧ requiredReturnsFiled)

/-- I-3, s. 1029.8.116.5.0.1. Models threshold gates for the adapted work premium. -/
def adaptedWorkPremiumGate (law : Applicability)
    (eligibleUnderSecondParagraph quebecResidentAtYearEnd requiredReturnsFiled : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (eligibleUnderSecondParagraph ∧ quebecResidentAtYearEnd ∧ requiredReturnsFiled)

/-- I-3, s. 1029.8.116.5.0.2. Models threshold gates for the transition supplement. -/
def transitionSupplementGate (law : Applicability)
    (eligibleIndividual quebecResidentAtYearEnd requiredReturnsFiled : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (eligibleIndividual ∧ quebecResidentAtYearEnd ∧ requiredReturnsFiled)

/-- I-3, s. 1029.8.116.5.0.3. Models the deemed December 31 residence in the year of death. -/
def workPremiumDeathResidence (law : Applicability)
    (quebecResidentImmediatelyBeforeDeath : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (quebecResidentImmediatelyBeforeDeath)

/-- I-3, s. 1029.8.116.5.1. Models publication actor and annual Gazette notice. -/
def workPremiumAnnualPublication (law : Applicability)
    (financeMinister annualGazetteNotice : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (financeMinister ∧ annualGazetteNotice)

/-- I-3, s. 1029.8.116.5.2. Models the year-end or immediately pre-death confinement bar with the over-183-day threshold. -/
def workPremiumConfinementBar (law : Applicability)
    (confinedAtReferenceTime : Prop)
    (totalDays : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (confinedAtReferenceTime ∧ 183 < totalDays)

/-- I-3, s. 1029.8.116.8. Models the child relationship alternatives. -/
def workPremiumDependantRelationship (law : Applicability)
    (childOfIndividual childOfEligibleSpouse : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (childOfIndividual ∨ childOfEligibleSpouse)

/-- I-3, s. 1029.8.116.8.1. Models the reference time and over-183-day dependant confinement bar. -/
def workPremiumDependantBar (law : Applicability)
    (confinedAtReferenceTime : Prop)
    (totalDays : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (confinedAtReferenceTime ∧ 183 < totalDays)

/-- I-3, s. 1029.8.116.8.2. Deems a day of allowed temporary absence to be a confinement day. -/
def workPremiumTemporaryAbsence (law : Applicability)
    (allowedTemporaryAbsenceFromConfinement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (allowedTemporaryAbsenceFromConfinement)

/-- I-3, s. 1029.8.116.9. Models the October 15 advance application deadline and prescribed form. -/
def workPremiumAdvanceDeadline (law : Applicability)
    (month day : Nat)
    (prescribedFormAndInformation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((month < 10 ∨ month = 10 ∧ day ≤ 15) ∧ prescribedFormAndInformation)

/-- I-3, s. 1029.8.116.9.0.1. Models timing and covered financial assistance gate for the increased advance. -/
def increasedWorkAdvanceGate (law : Applicability)
    (month day : Nat)
    (qualifyingAssistance : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((month < 10 ∨ month = 10 ∧ day ≤ 15) ∧ qualifyingAssistance)

/-- I-3, s. 1029.8.116.9.0.2. Models the prompt notice duty for an event affecting an ordinary or increased advance. -/
def workAdvanceNoticeDuty (law : Applicability)
    (eventMayAffectAdvance : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (eventMayAffectAdvance)

/-- I-3, s. 1029.8.116.9.0.3. Models cessation beginning with the first month of actual or otherwise qualifying increased advance. -/
def ordinaryAdvanceCessation (law : Applicability)
    (firstIncreasedAdvanceMonth : Nat)
    (month : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (firstIncreasedAdvanceMonth ≤ month)

/-- I-3, s. 1029.8.116.9.0.4. Models the application or notice routes to the switching rule. -/
def workAdvanceSwitchGate (law : Applicability)
    (priorIncreasedAdvanceApplication ordinaryApplicationOrResumeNotice : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (priorIncreasedAdvanceApplication ∧ ordinaryApplicationOrResumeNotice)

/-- I-3, s. 1029.8.116.9.1. Models recipient and condition review for transition-supplement advance applications. -/
def workSupplementAdvanceApplication (law : Applicability)
    (prescribedApplicationToEmploymentMinister statutoryTransitionConditionsFound : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (prescribedApplicationToEmploymentMinister ∧ statutoryTransitionConditionsFound)

/-- I-3, s. 1029.8.116.9.1.1. Models the application scope and Minister's necessity assessment. -/
def workAdvanceEvidenceDemand (law : Applicability)
    (includedAdvanceApplicant ministerConsidersEvidenceNecessary : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (includedAdvanceApplicant ∧ ministerConsidersEvidenceNecessary)

/-- I-3, s. 1029.8.116.9.1.2. Models a classified prior-advance ground for discretion not to grant. -/
def workAdvanceNonGrant (law : Applicability)
    (classifiedPriorAdvanceGround : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (classifiedPriorAdvanceGround)

/-- I-3, s. 1029.8.116.9.1.3. Models the ground gate for cessation or suspension on classified facts. -/
def workAdvanceSuspension (law : Applicability)
    (classifiedStatutoryGround : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (classifiedStatutoryGround)

/-- I-3, s. 1029.8.116.9.1.4. Models the basis in new material for revision of an advance. -/
def workAdvanceRevision (law : Applicability)
    (newMaterialWarrantsRevision : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (newMaterialWarrantsRevision)

/-- I-3, s. 1029.8.116.9.2. Models exclusion of general premium if either spouse has the adapted deemed payment. -/
def generalPremiumAdaptedBar (law : Applicability)
    (claimantAdaptedPayment spouseAdaptedPayment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ (claimantAdaptedPayment ∨ spouseAdaptedPayment))

/-- I-3, s. 1029.8.116.10. Models the non-exemption gate for claimant and spouse. -/
def workPremiumTaxExemptionBar (law : Applicability)
    (claimantExemptUnderReferencedRules spouseExemptUnderReferencedRules : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ (claimantExemptUnderReferencedRules ∨ spouseExemptUnderReferencedRules))

/-- I-3, s. 1029.8.116.11. Caps spouses’ combined general or adapted premium at the qualifying single amount. -/
def coupleWorkPremiumCap (law : Applicability)
    (first second singleEligibleAmount : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (first + second ≤ singleEligibleAmount)

/-- I-3, s. 1029.8.116.12. Models the base year as the calendar year immediately preceding the calendar year of period start. -/
def solidarityBaseYear (law : Applicability)
    (baseYear beginningCalendarYear : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (baseYear + 1 = beginningCalendarYear)

/-- I-3, s. 1029.8.116.13. Models the breakdown-based minimum 90-day period including the time tested. -/
def solidaritySeparationGate (law : Applicability)
    (separateBecauseMarriageBreakdown periodIncludesReferenceTime : Prop)
    (days : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (separateBecauseMarriageBreakdown ∧ periodIncludesReferenceTime ∧ 90 ≤ days)

/-- I-3, s. 1029.8.116.14. Deems a day of allowed temporary absence as a whole day of confinement. -/
def solidarityTemporaryAbsence (law : Applicability)
    (allowedTemporaryAbsenceFromConfinement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (allowedTemporaryAbsenceFromConfinement)

/-- I-3, s. 1029.8.116.15. Selects the hypothetical full-year residence income branch. -/
def solidarityPartYearIncome (law : Applicability)
    (residentInCanadaThroughoutBaseYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ residentInCanadaThroughoutBaseYear)

/-- I-3, s. 1029.8.116.16. Models the baseline eligibility, application and filing gates of the overpayment rule. -/
def solidarityApplicationGate (law : Applicability)
    (eligibleIndividual validApplication requiredFiling : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (eligibleIndividual ∧ validApplication ∧ requiredFiling)

/-- I-3, s. 1029.8.116.17. Models applicability of the monthly substitution of 1/6 for 1/12. -/
def solidarityLegacyMonthlyFactor (law : Applicability)
    (taxationYear : Nat)
    (pre2012TextApplies : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (taxationYear = 2011 ∧ pre2012TextApplies)

/-- I-3, s. 1029.8.116.17.1. Models the minimum determined by zeroing B and C in the formula. -/
def solidarityMinimum (law : Applicability)
    (assessed computedWithZeroBC : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (computedWithZeroBC ≤ assessed)

/-- I-3, s. 1029.8.116.18. Models the December 31 deadline in the fourth year following the base year. -/
def solidarityApplicationDeadlineYear (law : Applicability)
    (baseYear filingYear : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (filingYear ≤ baseYear + 4)

/-- I-3, s. 1029.8.116.18.1. Models the last-month benefit gate for an application deemed filed. -/
def solidarityDeemedApplicationAssistance (law : Applicability)
    (receivedQualifyingAssistanceInLastBaseYearMonth : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (receivedQualifyingAssistanceInLastBaseYearMonth)

/-- I-3, s. 1029.8.116.18.2. Models the trigger for disregarding the return-filing words of §1029.8.116.16. -/
def solidarityDeemedApplicationFilingRelief (law : Applicability)
    (applicationDeemedValidUnder181 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (applicationDeemedValidUnder181)

/-- I-3, s. 1029.8.116.19. Selects the §1000 fiscal return branch for a Québec resident. -/
def solidarityQuebecResidentFiling (law : Applicability)
    (quebecResidentOnDecember31OfBaseYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (quebecResidentOnDecember31OfBaseYear)

/-- I-3, s. 1029.8.116.19.1. Selects the roll or tax-account identification route for an owner. -/
def solidarityOwnershipIdentifierBranch (law : Applicability)
    (eligibleIndividualOrSpouseOwnedDwellingAtBaseYearEnd : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (eligibleIndividualOrSpouseOwnedDwellingAtBaseYearEnd)

/-- I-3, s. 1029.8.116.20. Models the claimant’s lack of title and the qualifying third-party gate. -/
def solidarityHousingSpecialOccupant (law : Applicability)
    (ownsLeasesOrSubleases qualifyingThirdParty : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ ownsLeasesOrSubleases ∧ qualifyingThirdParty)

/-- I-3, s. 1029.8.116.21. Models the housing branch for eligible claimant without title and child owner giving right to covered benefit. -/
def solidarityChildOwnerBranch (law : Applicability)
    (ownsLeasesOrSubleases childOwnerAndEligibleBenefit : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (¬ ownsLeasesOrSubleases ∧ childOwnerAndEligibleBenefit)

end QuebecLaw.TaxationAct.Provisions6841To7040
