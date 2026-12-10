import Std.Internal.Rat

namespace QuebecLaw.TaxationAct.Provisions3211To3410

open Std.Internal (Rat)

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 737.19.4. Captures ministerial relief for impossibility distinct from absence. -/
def researchImpossibleDuringEmployment (c : Context) (eligibleEmployment researchImpossibleForReasonOtherThanAbsence otherwiseForeignResearcher ministerialCondition : Prop) : Prop :=
  c.sectionApplies "737.19.4" ∧
    (eligibleEmployment ∧ researchImpossibleForReasonOtherThanAbsence ∧ otherwiseForeignResearcher ∧ ministerialCondition)

/-- Section 737.20. Captures residence test context under researcher definition. -/
def researcherPriorResidenceScope (c : Context) (testingForeignResearcherStatus residentUnderVerifiedRule : Prop) : Prop :=
  c.sectionApplies "737.20" ∧
    (testingForeignResearcherStatus ∧ residentUnderVerifiedRule)

/-- Section 737.20.1. Captures transitional cohort for deemed employment start. -/
def researcherDeemedEmploymentStart (c : Context) (fourthParagraphApplies verifiedDeemedStart : Prop) : Prop :=
  c.sectionApplies "737.20.1" ∧
    (fourthParagraphApplies ∧ verifiedDeemedStart)

/-- Section 737.20.2. Captures ordinary cessation deeming under first paragraph. -/
def researcherContractEnd (c : Context) (eligibleOriginalOrDeemedContract : Prop) (ceasesForeignResearcherAt deemedContractEnd : Nat) : Prop :=
  c.sectionApplies "737.20.2" ∧
    (eligibleOriginalOrDeemedContract ∧ deemedContractEnd = ceasesForeignResearcherAt)

/-- Section 737.20.3. Captures qualifying renewal and exception for deemed end. -/
def researcherRenewalNotSeparate (c : Context) (coveredEmploymentContract previouslyDeemedEnded : Prop) (renewalDate : Nat) : Prop :=
  c.sectionApplies "737.20.3" ∧
    (coveredEmploymentContract ∧ ¬ previouslyDeemedEnded ∧ 20030612 < renewalDate)

/-- Section 737.21. Captures deduction scope. -/
def foreignResearcherEmploymentDeductionGate (c : Context) (foreignResearcher employedByEligibleEmployer : Prop) : Prop :=
  c.sectionApplies "737.21" ∧
    (foreignResearcher ∧ employedByEligibleEmployer)

/-- Section 737.22. Captures employment-related security benefit route. -/
def researcherTaxableIncomeSpecialBenefitScope (c : Context) (researcherWithin73721 verifiedSecurityBenefitIncluded : Prop) : Prop :=
  c.sectionApplies "737.22" ∧
    (researcherWithin73721 ∧ verifiedSecurityBenefitIncluded)

/-- Section 737.22.0.0.1. Captures one eligible employer category. -/
def postdoctoralPublicCentreEligibleEmployer (c : Context) (eligiblePublicResearchCentreUnder1029821161 : Prop) : Prop :=
  c.sectionApplies "737.22.0.0.1" ∧
    (eligiblePublicResearchCentreUnder1029821161)

/-- Section 737.22.0.0.1.1. Captures qualifying preceding period dependency. -/
def postdoctoralPriorActivityPeriodGate (c : Context) (precedingPeriodUnderEnumeratedRules relatedToPriorEmploymentDeduction : Prop) : Prop :=
  c.sectionApplies "737.22.0.0.1.1" ∧
    (precedingPeriodUnderEnumeratedRules ∧ relatedToPriorEmploymentDeduction)

/-- Section 737.22.0.0.1.2. Captures discretionary eligible remuneration treatment for qualifying absence. -/
def postdoctoralAbsenceDiscretion (c : Context) (temporaryEligibleEmploymentAbsence otherwiseForeignPostdoctoralResearcher certifiedRemuneration ministerialCondition : Prop) : Prop :=
  c.sectionApplies "737.22.0.0.1.2" ∧
    (temporaryEligibleEmploymentAbsence ∧ otherwiseForeignPostdoctoralResearcher ∧ certifiedRemuneration ∧ ministerialCondition)

/-- Section 737.22.0.0.1.3. Captures discretionary exceptional nonresearch period. -/
def postdoctoralResearchImpossibilityDiscretion (c : Context) (eligibleEmployment impossibleResearchDueToOtherThanAbsence otherwiseForeignPostdoctoralResearcher ministerialCondition : Prop) : Prop :=
  c.sectionApplies "737.22.0.0.1.3" ∧
    (eligibleEmployment ∧ impossibleResearchDueToOtherThanAbsence ∧ otherwiseForeignPostdoctoralResearcher ∧ ministerialCondition)

/-- Section 737.22.0.0.2. Captures residence qualification context. -/
def postdoctoralResidenceScope (c : Context) (testingPostdoctoralForeignResearcherStatus verifiedResidenceRule : Prop) : Prop :=
  c.sectionApplies "737.22.0.0.2" ∧
    (testingPostdoctoralForeignResearcherStatus ∧ verifiedResidenceRule)

/-- Section 737.22.0.0.2.1. Captures deemed employment start for designated cohort. -/
def postdoctoralDeemedEmploymentStart (c : Context) (fourthParagraphApplies verifiedDeemedStart : Prop) : Prop :=
  c.sectionApplies "737.22.0.0.2.1" ∧
    (fourthParagraphApplies ∧ verifiedDeemedStart)

/-- Section 737.22.0.0.2.2. Captures ordinary deemed contract end trigger. -/
def postdoctoralContractEndScope (c : Context) (originalOrDeemedEligibleContract ceasedForeignPostdoctoralStatus : Prop) : Prop :=
  c.sectionApplies "737.22.0.0.2.2" ∧
    (originalOrDeemedEligibleContract ∧ ceasedForeignPostdoctoralStatus)

/-- Section 737.22.0.0.2.3. Captures post-cutoff renewal continuity branch. -/
def postdoctoralRenewalNotSeparate (c : Context) (coveredEmploymentContract previouslyDeemedEnded : Prop) (renewalDate : Nat) : Prop :=
  c.sectionApplies "737.22.0.0.2.3" ∧
    (coveredEmploymentContract ∧ ¬ previouslyDeemedEnded ∧ 20030612 < renewalDate)

/-- Section 737.22.0.0.3. Captures postdoctoral employment deduction class. -/
def postdoctoralEmploymentDeductionGate (c : Context) (foreignPostdoctoralResearcher employedByEligibleEmployer : Prop) : Prop :=
  c.sectionApplies "737.22.0.0.3" ∧
    (foreignPostdoctoralResearcher ∧ employedByEligibleEmployer)

/-- Section 737.22.0.0.4. Captures security benefit computation context. -/
def postdoctoralSecurityBenefitScope (c : Context) (within73722003 verifiedSecurityBenefitIncluded : Prop) : Prop :=
  c.sectionApplies "737.22.0.0.4" ∧
    (within73722003 ∧ verifiedSecurityBenefitIncluded)

/-- Section 737.22.0.0.5. Captures classification and eligible period dependency. -/
def foreignExpertEligiblePeriodScope (c : Context) (foreignExpertForAllOrPartOfYear verifiedEmploymentPeriod : Prop) : Prop :=
  c.sectionApplies "737.22.0.0.5" ∧
    (foreignExpertForAllOrPartOfYear ∧ verifiedEmploymentPeriod)

/-- Section 737.22.0.0.5.1. Captures preceding period linkage. -/
def expertPrecedingPeriodScope (c : Context) (priorPeriodUnderEnumeratedRules relatedToPriorEmploymentDeduction : Prop) : Prop :=
  c.sectionApplies "737.22.0.0.5.1" ∧
    (priorPeriodUnderEnumeratedRules ∧ relatedToPriorEmploymentDeduction)

/-- Section 737.22.0.0.5.2. Captures absence relief and certification gate. -/
def expertAbsenceDiscretion (c : Context) (eligibleEmploymentAbsence otherwiseForeignExpert certifiedRemuneration ministerialCondition : Prop) : Prop :=
  c.sectionApplies "737.22.0.0.5.2" ∧
    (eligibleEmploymentAbsence ∧ otherwiseForeignExpert ∧ certifiedRemuneration ∧ ministerialCondition)

/-- Section 737.22.0.0.5.3. Captures special treatment for inability to perform qualifying duties. -/
def expertDutiesImpossibilityGate (c : Context) (otherwiseForeignExpert qualifyingDutiesImpossible ministerialCondition : Prop) : Prop :=
  c.sectionApplies "737.22.0.0.5.3" ∧
    (otherwiseForeignExpert ∧ qualifyingDutiesImpossible ∧ ministerialCondition)

/-- Section 737.22.0.0.6. Captures residence qualification context. -/
def foreignExpertResidenceContext (c : Context) (testingForeignExpertStatus verifiedResidenceRule : Prop) : Prop :=
  c.sectionApplies "737.22.0.0.6" ∧
    (testingForeignExpertStatus ∧ verifiedResidenceRule)

/-- Section 737.22.0.0.6.1. Captures transitional employment commencement gate. -/
def expertDeemedEmploymentStart (c : Context) (fourthParagraphApplies verifiedDeemedStart : Prop) : Prop :=
  c.sectionApplies "737.22.0.0.6.1" ∧
    (fourthParagraphApplies ∧ verifiedDeemedStart)

/-- Section 737.22.0.0.6.2. Captures ordinary deemed contract end trigger. -/
def expertContractEndScope (c : Context) (originalOrDeemedEligibleContract ceasedForeignExpertStatus : Prop) : Prop :=
  c.sectionApplies "737.22.0.0.6.2" ∧
    (originalOrDeemedEligibleContract ∧ ceasedForeignExpertStatus)

/-- Section 737.22.0.0.6.3. Captures post-cutoff renewal and deemed-end exception. -/
def expertRenewalNotSeparate (c : Context) (coveredEmploymentContract previouslyDeemedEnded : Prop) (renewalDate : Nat) : Prop :=
  c.sectionApplies "737.22.0.0.6.3" ∧
    (coveredEmploymentContract ∧ ¬ previouslyDeemedEnded ∧ 20030612 < renewalDate)

/-- Section 737.22.0.0.7. Captures eligible foreign expert employment class. -/
def expertEmploymentDeductionGate (c : Context) (foreignExpert employedByEligibleEmployer : Prop) : Prop :=
  c.sectionApplies "737.22.0.0.7" ∧
    (foreignExpert ∧ employedByEligibleEmployer)

/-- Section 737.22.0.0.8. Captures relevant security benefit context. -/
def expertSecurityBenefitScope (c : Context) (within73722007 verifiedSecurityBenefitIncluded : Prop) : Prop :=
  c.sectionApplies "737.22.0.0.8" ∧
    (within73722007 ∧ verifiedSecurityBenefitIncluded)

/-- Section 737.22.0.1. Captures incorporation of biotechnology centre definition. -/
def biotechnologyCentreCrossReference (c : Context) (qualifiesAsDevelopmentCentreUnder7711 : Prop) : Prop :=
  c.sectionApplies "737.22.0.1" ∧
    (qualifiesAsDevelopmentCentreUnder7711)

/-- Section 737.22.0.1.1. Captures preceding activity period linkage. -/
def specialistPrecedingActivityPeriod (c : Context) (priorPeriodUnderEnumeratedRules relatedToPriorEmploymentDeduction : Prop) : Prop :=
  c.sectionApplies "737.22.0.1.1" ∧
    (priorPeriodUnderEnumeratedRules ∧ relatedToPriorEmploymentDeduction)

/-- Section 737.22.0.1.2. Captures temporary absence remuneration context. -/
def specialistAbsenceDiscretion (c : Context) (eligibleEmploymentAbsence otherwiseForeignSpecialist certifiedRemuneration ministerialCondition : Prop) : Prop :=
  c.sectionApplies "737.22.0.1.2" ∧
    (eligibleEmploymentAbsence ∧ otherwiseForeignSpecialist ∧ certifiedRemuneration ∧ ministerialCondition)

/-- Section 737.22.0.1.3. Captures prerequisite to certificate deeming. -/
def employerCertificateRevocationRuleGate (c : Context) (wouldLoseEligibleEmployerStatusBecauseCertificateRevoked : Prop) : Prop :=
  c.sectionApplies "737.22.0.1.3" ∧
    (wouldLoseEligibleEmployerStatusBecauseCertificateRevoked)

/-- Section 737.22.0.2. Captures residency deeming scope. -/
def foreignSpecialistResidenceDeeming (c : Context) (testingForeignSpecialistStatus qualifyingResidenceDeeming : Prop) : Prop :=
  c.sectionApplies "737.22.0.2" ∧
    (testingForeignSpecialistStatus ∧ qualifyingResidenceDeeming)

/-- Section 737.22.0.2.1. Captures specified transitional cohort. -/
def specialistDeemedEmploymentStart (c : Context) (fourthParagraphApplies verifiedDeemedStart : Prop) : Prop :=
  c.sectionApplies "737.22.0.2.1" ∧
    (fourthParagraphApplies ∧ verifiedDeemedStart)

/-- Section 737.22.0.2.2. Captures ordinary deemed end trigger. -/
def specialistContractEndScope (c : Context) (originalOrDeemedEligibleContract ceasedForeignSpecialistStatus : Prop) : Prop :=
  c.sectionApplies "737.22.0.2.2" ∧
    (originalOrDeemedEligibleContract ∧ ceasedForeignSpecialistStatus)

/-- Section 737.22.0.2.3. Captures qualifying renewal after June 12, 2003. -/
def specialistRenewalNotSeparate (c : Context) (coveredEmploymentContract previouslyDeemedEnded : Prop) (renewalDate : Nat) : Prop :=
  c.sectionApplies "737.22.0.2.3" ∧
    (coveredEmploymentContract ∧ ¬ previouslyDeemedEnded ∧ 20030612 < renewalDate)

/-- Section 737.22.0.2.4. Captures eligible employer transition scope. -/
def eligibleCorporationTransitionGate (c : Context) (corporationWouldOtherwiseBeEligibleUnderNamedDefinition : Prop) : Prop :=
  c.sectionApplies "737.22.0.2.4" ∧
    (corporationWouldOtherwiseBeEligibleUnderNamedDefinition)

/-- Section 737.22.0.3. Captures statutory deduction claimant class. -/
def specialistEmploymentDeductionGate (c : Context) (foreignSpecialist employedByEligibleEmployer : Prop) : Prop :=
  c.sectionApplies "737.22.0.3" ∧
    (foreignSpecialist ∧ employedByEligibleEmployer)

/-- Section 737.22.0.4. Captures securities adjustment context. -/
def specialistSecurityBenefitScope (c : Context) (within7372203 verifiedSecurityBenefitIncluded : Prop) : Prop :=
  c.sectionApplies "737.22.0.4" ∧
    (within7372203 ∧ verifiedSecurityBenefitIncluded)

/-- Section 737.22.0.4.1. Captures annual qualified corporation dependence. -/
def qualifiedCorporateEmployerGate (c : Context) (qualifiedCorporationForYearUnderNamedProvision : Prop) : Prop :=
  c.sectionApplies "737.22.0.4.1" ∧
    (qualifiedCorporationForYearUnderNamedProvision)

/-- Section 737.22.0.4.2. Captures relief for qualified temporary absence. -/
def alternativeSpecialistAbsenceDiscretion (c : Context) (eligibleEmploymentAbsence otherwiseForeignSpecialist certifiedRemuneration ministerialCondition : Prop) : Prop :=
  c.sectionApplies "737.22.0.4.2" ∧
    (eligibleEmploymentAbsence ∧ otherwiseForeignSpecialist ∧ certifiedRemuneration ∧ ministerialCondition)

/-- Section 737.22.0.4.3. Captures deemed qualification certificate validity before revocation. -/
def qualificationCertificateValidUntilRevoked (c : Context) (employerWouldLoseEligibility qualificationCertificate : Prop) (eventTime revocationTime : Nat) : Prop :=
  c.sectionApplies "737.22.0.4.3" ∧
    (employerWouldLoseEligibility ∧ qualificationCertificate ∧ eventTime < revocationTime)

/-- Section 737.22.0.4.4. Captures specialized residence context. -/
def qualifiedSpecialistResidenceScope (c : Context) (testingForeignSpecialistUnder73722041 qualifyingResidenceDeeming : Prop) : Prop :=
  c.sectionApplies "737.22.0.4.4" ∧
    (testingForeignSpecialistUnder73722041 ∧ qualifyingResidenceDeeming)

/-- Section 737.22.0.4.5. Captures ordinary contract end context. -/
def qualifiedSpecialistContractEnd (c : Context) (originalOrDeemedEligibleContract ceasedForeignSpecialistStatus : Prop) : Prop :=
  c.sectionApplies "737.22.0.4.5" ∧
    (originalOrDeemedEligibleContract ∧ ceasedForeignSpecialistStatus)

/-- Section 737.22.0.4.6. Captures renewal date dependency. -/
def alternativeSpecialistRenewalScope (c : Context) (coveredRenewedContract afterSpecifiedDate : Prop) : Prop :=
  c.sectionApplies "737.22.0.4.6" ∧
    (coveredRenewedContract ∧ afterSpecifiedDate)

/-- Section 737.22.0.4.7. Captures statutory deduction class. -/
def alternativeSpecialistDeductionGate (c : Context) (foreignSpecialist employedByAlternativeEligibleEmployer : Prop) : Prop :=
  c.sectionApplies "737.22.0.4.7" ∧
    (foreignSpecialist ∧ employedByAlternativeEligibleEmployer)

/-- Section 737.22.0.4.8. Captures employment securities context. -/
def alternativeSpecialistSecurityBenefitScope (c : Context) (within73722047 verifiedSecurityBenefitIncluded : Prop) : Prop :=
  c.sectionApplies "737.22.0.4.8" ∧
    (within73722047 ∧ verifiedSecurityBenefitIncluded)

/-- Section 737.22.0.5. Captures activity period dependence. -/
def professorEligiblePeriodScope (c : Context) (foreignProfessorForAllOrPartOfYear verifiedEmploymentPeriod : Prop) : Prop :=
  c.sectionApplies "737.22.0.5" ∧
    (foreignProfessorForAllOrPartOfYear ∧ verifiedEmploymentPeriod)

/-- Section 737.22.0.5.1. Captures linkage to earlier activity. -/
def professorPrecedingActivityPeriod (c : Context) (priorPeriodUnderEnumeratedRules relatedToPriorEmploymentDeduction : Prop) : Prop :=
  c.sectionApplies "737.22.0.5.1" ∧
    (priorPeriodUnderEnumeratedRules ∧ relatedToPriorEmploymentDeduction)

/-- Section 737.22.0.5.2. Captures discretionary temporary absence treatment. -/
def professorAbsenceRelief (c : Context) (eligibleEmploymentAbsence otherwiseForeignProfessor certifiedRemuneration ministerialCondition : Prop) : Prop :=
  c.sectionApplies "737.22.0.5.2" ∧
    (eligibleEmploymentAbsence ∧ otherwiseForeignProfessor ∧ certifiedRemuneration ∧ ministerialCondition)

/-- Section 737.22.0.6. Captures contextual residence deeming. -/
def professorResidenceScope (c : Context) (testingForeignProfessorStatus qualifyingResidenceDeeming : Prop) : Prop :=
  c.sectionApplies "737.22.0.6" ∧
    (testingForeignProfessorStatus ∧ qualifyingResidenceDeeming)

/-- Section 737.22.0.6.1. Captures designated cohort’s commencement treatment. -/
def professorDeemedEmploymentStart (c : Context) (fourthParagraphApplies verifiedDeemedStart : Prop) : Prop :=
  c.sectionApplies "737.22.0.6.1" ∧
    (fourthParagraphApplies ∧ verifiedDeemedStart)

/-- Section 737.22.0.6.2. Captures cessation trigger for contract end. -/
def professorContractEndScope (c : Context) (originalOrDeemedEligibleContract ceasedForeignProfessorStatus : Prop) : Prop :=
  c.sectionApplies "737.22.0.6.2" ∧
    (originalOrDeemedEligibleContract ∧ ceasedForeignProfessorStatus)

/-- Section 737.22.0.6.3. Captures renewal date and qualifying conditions. -/
def professorRenewalNotSeparate (c : Context) (coveredEmploymentContract previouslyDeemedEnded : Prop) (renewalDate : Nat) : Prop :=
  c.sectionApplies "737.22.0.6.3" ∧
    (coveredEmploymentContract ∧ ¬ previouslyDeemedEnded ∧ 20030612 < renewalDate)

/-- Section 737.22.0.7. Captures A×(B−C) on a verified single specified period. -/
def professorSinglePeriodDeductionCap (c : Context) (foreignProfessor employedByEligibleEmployer : Prop) (verifiedRate eligibleIncome attributableDeductions claim : Rat) : Prop :=
  c.sectionApplies "737.22.0.7" ∧
    (foreignProfessor ∧ employedByEligibleEmployer ∧ claim ≤ verifiedRate * (eligibleIncome - attributableDeductions))

/-- Section 737.22.0.8. Captures scope of employment securities taxable adjustment. -/
def professorSecurityBenefitScope (c : Context) (within7372207 verifiedSecurityBenefitIncluded : Prop) : Prop :=
  c.sectionApplies "737.22.0.8" ∧
    (within7372207 ∧ verifiedSecurityBenefitIncluded)

/-- Section 737.22.0.9. Captures prior nonresidency gate for eligible individual. -/
def eligibleIndividualPriorResidence (c : Context) (residentAtAnyTimeInRelevantPriorYear verifiedFurtherConditions : Prop) : Prop :=
  c.sectionApplies "737.22.0.9" ∧
    (¬ residentAtAnyTimeInRelevantPriorYear ∧ verifiedFurtherConditions)

/-- Section 737.22.0.10. Captures filing accompaniment prerequisite. -/
def eligibleIndividualEnclosure (c : Context) (eligibleIndividual enclosedRequiredDocumentWithFiscalReturn : Prop) : Prop :=
  c.sectionApplies "737.22.0.10" ∧
    (eligibleIndividual ∧ enclosedRequiredDocumentWithFiscalReturn)

/-- Section 737.22.0.11. Captures taxable income rule context. -/
def eligibleIndividualAdjustmentScope (c : Context) (within73722010 verifiedTaxableIncomeAdjustmentCondition : Prop) : Prop :=
  c.sectionApplies "737.22.0.11" ∧
    (within73722010 ∧ verifiedTaxableIncomeAdjustmentCondition)

/-- Section 737.22.0.12. Captures prior nonresidency and farm employment dependency. -/
def foreignFarmWorkerPriorResidenceGate (c : Context) (residentAtAnyTimeInRelevantPriorYear verifiedFarmEmploymentConditions : Prop) : Prop :=
  c.sectionApplies "737.22.0.12" ∧
    (¬ residentAtAnyTimeInRelevantPriorYear ∧ verifiedFarmEmploymentConditions)

/-- Section 737.22.0.13. Captures 50% cap on employment income net of attributable deductions. -/
def foreignFarmWorkerDeductionCap (c : Context) (foreignFarmWorker : Prop) (workIncome attributableDeductions claim : Rat) : Prop :=
  c.sectionApplies "737.22.0.13" ∧
    (foreignFarmWorker ∧ claim * 2 ≤ workIncome - attributableDeductions)

/-- Section 737.22.0.14. Captures context for special taxable income computation. -/
def foreignFarmWorkerIncomeAdjustmentGate (c : Context) (within73722013 verifiedCorrectionCondition : Prop) : Prop :=
  c.sectionApplies "737.22.0.14" ∧
    (within73722013 ∧ verifiedCorrectionCondition)

/-- Section 737.24. Captures out-of-Canada allowance basis. -/
def overseasBasicAllowanceDefinitionScope (c : Context) (livingAllowanceForEmploymentOutsideCanada verifiedBasicPortion : Prop) : Prop :=
  c.sectionApplies "737.24" ∧
    (livingAllowanceForEmploymentOutsideCanada ∧ verifiedBasicPortion)

/-- Section 737.25. Captures Québec residence and minimum 30-day period. -/
def overseasEmploymentDayThreshold (c : Context) (quebecResident qualifyingOverseasEmployment : Prop) (consecutiveDays : Nat) : Prop :=
  c.sectionApplies "737.25" ∧
    (quebecResident ∧ qualifyingOverseasEmployment ∧ 30 ≤ consecutiveDays)

/-- Section 737.26. Captures deduction computation context. -/
def overseasDeductionComputationScope (c : Context) (qualifying73725Period : Prop) : Prop :=
  c.sectionApplies "737.26" ∧
    (qualifying73725Period)

/-- Section 737.26.1. Captures ordinary phase-down schedule and zero following 2015. -/
def ordinaryOverseasRateSchedule (c : Context) (specialPreExistingContractOverride : Prop) (year ratePercent : Nat) : Prop :=
  c.sectionApplies "737.26.1" ∧
    (¬ specialPreExistingContractOverride ∧ 2013 ≤ year ∧ ratePercent = (if year = 2013 then 75 else if year = 2014 then 50 else if year = 2015 then 25 else 0))

/-- Section 737.27. Captures eligible shipowner relation. -/
def seamanEmployerRequirement (c : Context) (employeeOfEligibleShipowner additionalQualifications : Prop) : Prop :=
  c.sectionApplies "737.27" ∧
    (employeeOfEligibleShipowner ∧ additionalQualifications)

/-- Section 737.27.1. Captures existing certificate trigger. -/
def eligibleSeamanCertificateScope (c : Context) (ministerOfTransportIssuedEligibleSeamanCertificate : Prop) : Prop :=
  c.sectionApplies "737.27.1" ∧
    (ministerOfTransportIssuedEligibleSeamanCertificate)

/-- Section 737.28. Captures Québec residence and filing prerequisite. -/
def seamanDeductionFilingGate (c : Context) (quebecResident enclosesRequiredCertificateWithFiscalReturn : Prop) : Prop :=
  c.sectionApplies "737.28" ∧
    (quebecResident ∧ enclosesRequiredCertificateWithFiscalReturn)

/-- Section 737.28.1. Captures computation context for seaman taxable income. -/
def seamanIncomeAdjustmentScope (c : Context) (within73728 verifiedTaxableIncomeAdjustmentCondition : Prop) : Prop :=
  c.sectionApplies "737.28.1" ∧
    (within73728 ∧ verifiedTaxableIncomeAdjustmentCondition)

/-- Section 737.29. Captures claimant class for taxable income deduction. -/
def specifiedIndividualDeductionGate (c : Context) (specifiedIndividualForYear : Prop) : Prop :=
  c.sectionApplies "737.29" ∧
    (specifiedIndividualForYear)

/-- Section 738. Captures ordinary taxable Canadian corporation dividend deduction. -/
def taxableCanadianCorporationDividendDeduction (c : Context) (corporateRecipient receivedTaxableDividendInYearFromTaxableCanadianCorporation : Prop) (dividendAmount deduction : Rat) : Prop :=
  c.sectionApplies "738" ∧
    (corporateRecipient ∧ receivedTaxableDividendInYearFromTaxableCanadianCorporation ∧ deduction = dividendAmount)

/-- Section 739. Captures exclusion from dividend class. -/
def capitalGainDividendExcluded (c : Context) (capitalGainDividendUnderNamedDefinition : Prop) : Prop :=
  c.sectionApplies "739" ∧
    (capitalGainDividendUnderNamedDefinition)

/-- Section 740. Captures receipt of taxable dividend from nonaffiliate nonresident. -/
def nonaffiliateNonresidentDividendGate (c : Context) (corporationReceivedTaxableDividend foreignPayorNonresident foreignAffiliate : Prop) : Prop :=
  c.sectionApplies "740" ∧
    (corporationReceivedTaxableDividend ∧ foreignPayorNonresident ∧ ¬ foreignAffiliate)

/-- Section 740.0.1. Captures covered deduction bar and priority exception. -/
def dividendDeductionBarScope (c : Context) (claimUnder738_740Or845 verifiedBarConditions section74003Exception : Prop) : Prop :=
  c.sectionApplies "740.0.1" ∧
    (claimUnder738_740Or845 ∧ verifiedBarConditions ∧ ¬ section74003Exception)

/-- Section 740.0.2. Captures share characterization scope. -/
def dividendShareCharacterizationScope (c : Context) (applying74001b verifiedShareClass : Prop) : Prop :=
  c.sectionApplies "740.0.2" ∧
    (applying74001b ∧ verifiedShareClass)

/-- Section 740.0.3. Captures insurance corporation exception to section 740.0.1. -/
def insurerDividendExceptionGate (c : Context) (dividendReceivedByInsuranceCorporation qualifyingExceptionConditions : Prop) : Prop :=
  c.sectionApplies "740.0.3" ∧
    (dividendReceivedByInsuranceCorporation ∧ qualifyingExceptionConditions)

/-- Section 740.1. Captures specified financial institution context. -/
def financialInstitutionOrdinaryShareAcquisitionBar (c : Context) (specifiedFinancialInstitution acquiredShareInOrdinaryCourse verifiedDividendConditions : Prop) : Prop :=
  c.sectionApplies "740.1" ∧
    (specifiedFinancialInstitution ∧ acquiredShareInOrdinaryCourse ∧ verifiedDividendConditions)

/-- Section 740.2. Captures undertaking-related deduction bar scope. -/
def undertakingShareDividendBarGate (c : Context) (qualifyingShareUndertaking dividendReceivedByCorporation section7403Exception : Prop) : Prop :=
  c.sectionApplies "740.2" ∧
    (qualifyingShareUndertaking ∧ dividendReceivedByCorporation ∧ ¬ section7403Exception)

/-- Section 740.3. Captures qualification for section 740.2 exception. -/
def undertakingBarExceptionGate (c : Context) (corporationReceivedDividend verifiedExcludedShareOrTransaction : Prop) : Prop :=
  c.sectionApplies "740.3" ∧
    (corporationReceivedDividend ∧ verifiedExcludedShareOrTransaction)

/-- Section 740.3.1. Captures undertaking time in special rule. -/
def undertakingTimingScope (c : Context) (applying7402 shareUndertakingGivenAtVerifiedTime : Prop) : Prop :=
  c.sectionApplies "740.3.1" ∧
    (applying7402 ∧ shareUndertakingGivenAtVerifiedTime)

/-- Section 740.4.1. Captures prohibition scope. -/
def corporateDividendRentalBarGate (c : Context) (corporateDeductionClaimUnder738_740Or845 verifiedDividendRentalCondition : Prop) : Prop :=
  c.sectionApplies "740.4.1" ∧
    (corporateDeductionClaimUnder738_740Or845 ∧ verifiedDividendRentalCondition)

/-- Section 740.4.2. Captures exception context for dividend rental arrangement. -/
def dividendRentalExceptionGate (c : Context) (dividendOnShareWithRentalArrangement satisfiesOtherExceptionConditions : Prop) : Prop :=
  c.sectionApplies "740.4.2" ∧
    (dividendOnShareWithRentalArrangement ∧ satisfiesOtherExceptionConditions)

/-- Section 740.4.3. Captures evidentiary qualification for an exception. -/
def counterpartyRiskExceptionGate (c : Context) (applying74042b qualifyingCounterpartyEvidence : Prop) : Prop :=
  c.sectionApplies "740.4.3" ∧
    (applying74042b ∧ qualifyingCounterpartyEvidence)

/-- Section 740.4.4. Captures covered period and counterparty event. -/
def counterpartyStatusAtParticularPeriod (c : Context) (duringParticularPeriod verifiedChangeInCounterpartyStatus : Prop) : Prop :=
  c.sectionApplies "740.4.4" ∧
    (duringParticularPeriod ∧ verifiedChangeInCounterpartyStatus)

/-- Section 740.4.5. Captures necessary share risk or gain exposure for named counterparties. -/
def counterpartyRiskOrOpportunity (c : Context) (obtainsAnyRiskOfLoss obtainsAnyOpportunityForGainOrProfit : Prop) : Prop :=
  c.sectionApplies "740.4.5" ∧
    (obtainsAnyRiskOfLoss ∨ obtainsAnyOpportunityForGainOrProfit)

/-- Section 740.5. Captures deduction bar’s qualifying context. -/
def specialDividendDeductionBarGate (c : Context) (requestedDeductionUnderNamedSections coveredShareDividend verifiedFurtherCriteria : Prop) : Prop :=
  c.sectionApplies "740.5" ∧
    (requestedDeductionUnderNamedSections ∧ coveredShareDividend ∧ verifiedFurtherCriteria)

/-- Section 740.6. Captures reasonable conclusion element limiting section 740.5. -/
def reasonableConclusionGateFor7405 (c : Context) (dividendOnShare reasonableToConcludeSpecifiedCircumstances : Prop) : Prop :=
  c.sectionApplies "740.6" ∧
    (dividendOnShare ∧ reasonableToConcludeSpecifiedCircumstances)

/-- Section 740.7. Captures one exempt-share category. -/
def prescribedExemptShareBranch (c : Context) (prescribedShare : Prop) : Prop :=
  c.sectionApplies "740.7" ∧
    (prescribedShare)

/-- Section 740.8. Captures scope of historically dated rule. -/
def exemptShareHistoricalTimingGate (c : Context) (testing7407ExemptShareDefinition afterSpecifiedTimestamp : Prop) : Prop :=
  c.sectionApplies "740.8" ∧
    (testing7407ExemptShareDefinition ∧ afterSpecifiedTimestamp)

/-- Section 740.9. Captures loss source for section 740.5. -/
def investorLossDeemingScope (c : Context) (investorLossFromOwnershipHoldingOrDisposition : Prop) : Prop :=
  c.sectionApplies "740.9" ∧
    (investorLossFromOwnershipHoldingOrDisposition)

/-- Section 740.10. Captures incorporated purposive inquiry context. -/
def reasonablePurposeDeterminationGate (c : Context) (applying7405bI reasonableConclusionOnVerifiedFacts : Prop) : Prop :=
  c.sectionApplies "740.10" ∧
    (applying7405bI ∧ reasonableConclusionOnVerifiedFacts)

/-- Section 741. Captures nontrust share loss reduction gate. -/
def nontrustShareLossReductionScope (c : Context) (taxpayerIsTrust verifiedShareLoss statutoryOverride : Prop) : Prop :=
  c.sectionApplies "741" ∧
    (¬ taxpayerIsTrust ∧ verifiedShareLoss ∧ ¬ statutoryOverride)

/-- Section 741.1. Captures qualified dividend exclusion on 5% ownership and 365-day continuous holding tests. -/
def qualifiedDividendOrdinaryException (c : Context) (qualifiedDividend receivedAtNoMoreThan5PercentGroupOwnership : Prop) (daysHeldBeforeDisposition : Nat) : Prop :=
  c.sectionApplies "741.1" ∧
    (qualifiedDividend ∧ receivedAtNoMoreThan5PercentGroupOwnership ∧ 365 ≤ daysHeldBeforeDisposition)

/-- Section 741.2. Captures taxpayer class and priority exclusions. -/
def partnershipMemberShareLossScope (c : Context) (partnershipMember taxpayerIsPartnershipOrMutualFundTrust statutoryOverride : Prop) : Prop :=
  c.sectionApplies "741.2" ∧
    (partnershipMember ∧ ¬ taxpayerIsPartnershipOrMutualFundTrust ∧ ¬ statutoryOverride)

/-- Section 741.3. Captures exception to specified section 741.2 aggregate. -/
def partnershipShareQualifiedDividendException (c : Context) (qualifiedDividend verifiedHoldingAndOwnershipConditions : Prop) : Prop :=
  c.sectionApplies "741.3" ∧
    (qualifiedDividend ∧ verifiedHoldingAndOwnershipConditions)

/-- Section 741.4. Captures designated dividend and partnership beneficiary. -/
def designatedTrustDividendPartnershipRecipient (c : Context) (taxableShareDividend designatedUnder666 beneficiaryIsPartnership : Prop) : Prop :=
  c.sectionApplies "741.4" ∧
    (taxableShareDividend ∧ designatedUnder666 ∧ beneficiaryIsPartnership)

/-- Section 742. Captures trust classification and exceptions for loss reduction. -/
def nonMutualFundTrustShareLossScope (c : Context) (trust mutualFundTrust statutoryOverride : Prop) : Prop :=
  c.sectionApplies "742" ∧
    (trust ∧ ¬ mutualFundTrust ∧ ¬ statutoryOverride)

/-- Section 742.1. Captures overridden loss rule trigger. -/
def trustAcquiredShareSpecialRuleGate (c : Context) (trustAcquiredShareUnderNamedProvision : Prop) : Prop :=
  c.sectionApplies "742.1" ∧
    (trustAcquiredShareUnderNamedProvision)

/-- Section 742.2. Captures excluded qualified dividend context. -/
def trustQualifiedDividendExceptionGate (c : Context) (trustReceivedQualifiedDividend verifiedRemainingEligibility : Prop) : Prop :=
  c.sectionApplies "742.2" ∧
    (trustReceivedQualifiedDividend ∧ verifiedRemainingEligibility)

/-- Section 742.3. Captures designated dividend under trust loss exception mechanism. -/
def designatedTrustQualifiedDividendTreatment (c : Context) (taxableQualifiedShareDividend designatedUnder666 forQualifyingBeneficiary : Prop) : Prop :=
  c.sectionApplies "742.3" ∧
    (taxableQualifiedShareDividend ∧ designatedUnder666 ∧ forQualifyingBeneficiary)

/-- Section 743. Captures basic nontrust loss adjustment gate. -/
def nontrustShareLossAdjustmentScope (c : Context) (taxpayerIsTrust coveredLoss statutoryOverride : Prop) : Prop :=
  c.sectionApplies "743" ∧
    (¬ taxpayerIsTrust ∧ coveredLoss ∧ ¬ statutoryOverride)

/-- Section 743.1. Captures exclusion from designated loss-reduction aggregate. -/
def qualifiedDividendSection743Exclusion (c : Context) (qualifiedDividend verifiedTaxpayerConditions : Prop) : Prop :=
  c.sectionApplies "743.1" ∧
    (qualifiedDividend ∧ verifiedTaxpayerConditions)

/-- Section 744. Captures inventory valuation context. -/
def inventoryShareholderAdjustmentScope (c : Context) (shareholderHoldsCorporateShare applyingSections83Through856 : Prop) : Prop :=
  c.sectionApplies "744" ∧
    (shareholderHoldsCorporateShare ∧ applyingSections83Through856)

/-- Section 744.0.1. Captures dividend exclusion when shareholder conditions met. -/
def inventoryQualifiedDividendExclusion (c : Context) (qualifiedDividend verifiedShareholderConditions : Prop) : Prop :=
  c.sectionApplies "744.0.1" ∧
    (qualifiedDividend ∧ verifiedShareholderConditions)

/-- Section 744.2. Captures trust disposition loss adjustment context. -/
def trustShareDispositionLossScope (c : Context) (trust coveredDispositionLoss statutoryOverride : Prop) : Prop :=
  c.sectionApplies "744.2" ∧
    (trust ∧ coveredDispositionLoss ∧ ¬ statutoryOverride)

/-- Section 744.2.1. Captures statutory paragraph a exclusion. -/
def trustParagraphAQualifiedDividendExclusion (c : Context) (qualifiedDividend verifiedTrustConditions : Prop) : Prop :=
  c.sectionApplies "744.2.1" ∧
    (qualifiedDividend ∧ verifiedTrustConditions)

/-- Section 744.2.2. Captures statutory paragraph b exclusion. -/
def trustParagraphBQualifiedDividendExclusion (c : Context) (qualifiedDividend verifiedOtherTrustConditions : Prop) : Prop :=
  c.sectionApplies "744.2.2" ∧
    (qualifiedDividend ∧ verifiedOtherTrustConditions)

/-- Section 744.4. Captures exclusion from specified loss reduction rules. -/
def shareDispositionGeneralExceptionGate (c : Context) (disposedShareInYear qualifying7444Exception : Prop) : Prop :=
  c.sectionApplies "744.4" ∧
    (disposedShareInYear ∧ qualifying7444Exception)

/-- Section 744.5. Captures sections 741–743 and 744.2 priority context. -/
def lossReductionInteractionScope (c : Context) (testingLossReductionUnderNamedProvisions verifiedPriorityCriterion : Prop) : Prop :=
  c.sectionApplies "744.5" ∧
    (testingLossReductionUnderNamedProvisions ∧ verifiedPriorityCriterion)

/-- Section 744.6. Captures first branch of deemed proceeds subject to dividend test. -/
def financialInstitutionMarkToMarketDeemedProceeds (c : Context) (financialInstitutionForYear markToMarketShare qualifyingDividend : Prop) (deemedProceeds verifiedSecondParagraphAmount : Rat) : Prop :=
  c.sectionApplies "744.6" ∧
    (financialInstitutionForYear ∧ markToMarketShare ∧ qualifyingDividend ∧ deemedProceeds = verifiedSecondParagraphAmount)

/-- Section 744.6.1. Captures special dividend exclusion context. -/
def deemedProceedsDividendExclusionScope (c : Context) (claimedDividendExclusion verificationUnder74461 : Prop) : Prop :=
  c.sectionApplies "744.6.1" ∧
    (claimedDividendExclusion ∧ verificationUnder74461)

/-- Section 744.7. Captures deemed reacquisition cost context. -/
def deemedReacquisitionCostScope (c : Context) (deemedReacquisitionAfterDeemedDisposition : Prop) : Prop :=
  c.sectionApplies "744.7" ∧
    (deemedReacquisitionAfterDeemedDisposition)

/-- Section 744.8. Captures applicability determination context. -/
def shareDispositionQualifiedUseScope (c : Context) (disposedShareAtParticularTime determiningApplicabilityOf7446 : Prop) : Prop :=
  c.sectionApplies "744.8" ∧
    (disposedShareAtParticularTime ∧ determiningApplicabilityOf7446)

/-- Section 745. Captures share exchange and exception gates. -/
def newShareExchangeScope (c : Context) (newShareAcquiredInExchange exceptionsUnderSecondOrThirdParagraph : Prop) : Prop :=
  c.sectionApplies "745" ∧
    (newShareAcquiredInExchange ∧ ¬ exceptionsUnderSecondOrThirdParagraph)

/-- Section 745.1. Captures scope of holding period adjustment. -/
def syntheticDispositionHoldingScope (c : Context) (syntheticDispositionPeriod applyingNamedHoldingPeriodTests : Prop) : Prop :=
  c.sectionApplies "745.1" ∧
    (syntheticDispositionPeriod ∧ applyingNamedHoldingPeriodTests)

/-- Section 745.2. Captures 365-day exclusion from section 745.1. -/
def syntheticDisposition365DayException (c : Context) (syntheticDispositionArrangement ownedContinuouslyImmediatelyBeforePeriod : Prop) (daysOwned : Nat) : Prop :=
  c.sectionApplies "745.2" ∧
    (syntheticDispositionArrangement ∧ ownedContinuouslyImmediatelyBeforePeriod ∧ 365 ≤ daysOwned)

/-- Section 745.2.1. Captures dividend-specific holding exception context. -/
def syntheticDispositionParticularDividendException (c : Context) (applying74461b particularDividend qualifyingException : Prop) : Prop :=
  c.sectionApplies "745.2.1" ∧
    (applying74461b ∧ particularDividend ∧ qualifyingException)

/-- Section 745.3. Captures covered share count for listed provisions. -/
def syntheticEquityShareCountScope (c : Context) (syntheticEquityArrangementApplies verifiedAffectedShareCount : Prop) : Prop :=
  c.sectionApplies "745.3" ∧
    (syntheticEquityArrangementApplies ∧ verifiedAffectedShareCount)

/-- Section 745.4. Captures definitions affected by statutory interpretation. -/
def syntheticEquityAndDividendRentalInterpretation (c : Context) (applyingSyntheticEquityOrNamedDividendRentalClauses : Prop) : Prop :=
  c.sectionApplies "745.4" ∧
    (applyingSyntheticEquityOrNamedDividendRentalClauses)

/-- Section 745.5. Captures noncapital property condition for basis calculation. -/
def noncapitalPartnershipInterestCostScope (c : Context) (partnershipInterest capitalProperty : Prop) : Prop :=
  c.sectionApplies "745.5" ∧
    (partnershipInterest ∧ ¬ capitalProperty)

/-- Section 745.6. Captures event triggering special allocation. -/
def disposedPartnershipInterestAllocationScope (c : Context) (disposingPartnershipInterest applying7455 : Prop) : Prop :=
  c.sectionApplies "745.6" ∧
    (disposingPartnershipInterest ∧ applying7455)

/-- Section 745.7. Captures acquired partnership interest context. -/
def acquirerPartnershipInterestCostScope (c : Context) (acquiringPartnershipInterest applying7455 : Prop) : Prop :=
  c.sectionApplies "745.7" ∧
    (acquiringPartnershipInterest ∧ applying7455)

/-- Section 746. Captures recipient, ownership and dividend gates. -/
def foreignAffiliateDividendDeductionGate (c : Context) (corporationResidentInCanada ownsShareOfForeignAffiliate receivedDividendInYear : Prop) : Prop :=
  c.sectionApplies "746" ∧
    (corporationResidentInCanada ∧ ownsShareOfForeignAffiliate ∧ receivedDividendInYear)

/-- Section 746.1. Captures special treatment gate for otherwise dividend amounts. -/
def otherwiseDividendSpecialTreatment (c : Context) (canadianResidentCorporation ownsForeignAffiliateShare amountOtherwiseDividend : Prop) : Prop :=
  c.sectionApplies "746.1" ∧
    (canadianResidentCorporation ∧ ownsForeignAffiliateShare ∧ amountOtherwiseDividend)

/-- Section 746.2. Captures Québec return enclosure duty for copies of every relevant federal document. -/
def copiesFederalDividendDocuments (c : Context) (corporationFilesSection1000Return sentFederal1137DocumentsOnForeignAffiliateDividend enclosesCopiesOfEach : Prop) : Prop :=
  c.sectionApplies "746.2" ∧
    (corporationFilesSection1000Return ∧ sentFederal1137DocumentsOnForeignAffiliateDividend ∧ enclosesCopiesOfEach)

/-- Section 747. Captures incorporation of foreign affiliate surplus definitions. -/
def surplusDefinitionsDependency (c : Context) (applying746 verifiedIncorporatedSurplusDefinitions : Prop) : Prop :=
  c.sectionApplies "747" ∧
    (applying746 ∧ verifiedIncorporatedSurplusDefinitions)

/-- Section 748. Captures historical affiliate year gate. -/
def historicForeignAffiliateDividendScope (c : Context) (section746Case qualifyingDividendIn1971Through1976AffiliateYears : Prop) : Prop :=
  c.sectionApplies "748" ∧
    (section746Case ∧ qualifyingDividendIn1971Through1976AffiliateYears)

/-- Section 749. Captures historical timing context. -/
def foreignAffiliateDividendTimingScope (c : Context) (section746Case dividendReceivedWithinVerifiedTransitionYear : Prop) : Prop :=
  c.sectionApplies "749" ∧
    (section746Case ∧ dividendReceivedWithinVerifiedTransitionYear)

/-- Section 749.1. Captures general tax definition scope and listed exceptions. -/
def taxDefinitionScope (c : Context) (withinBook excludingSections7722Through772133 : Prop) : Prop :=
  c.sectionApplies "749.1" ∧
    (withinBook ∧ excludingSections7722Through772133)

/-- Section 750. Captures rates and unindexed bracket amounts printed in section 750. -/
def unindexedIndividualTaxBrackets (c : Context) (taxableIncome tax : Rat) : Prop :=
  c.sectionApplies "750" ∧
    (0 ≤ taxableIncome ∧ tax = (if taxableIncome ≤ 49275 then taxableIncome * 14 / 100 else if taxableIncome ≤ 98540 then 49275 * 14 / 100 + (taxableIncome - 49275) * 19 / 100 else if taxableIncome ≤ 119910 then 49275 * 14 / 100 + (98540 - 49275) * 19 / 100 + (taxableIncome - 98540) * 24 / 100 else 49275 * 14 / 100 + (98540 - 49275) * 19 / 100 + (119910 - 98540) * 24 / 100 + (taxableIncome - 119910) * 2575 / 10000))

/-- Section 750.1. Captures designated tax credit rate dependency. -/
def creditStatutoryRateScope (c : Context) (applyingListedCreditSections verifiedApplicableRate : Prop) : Prop :=
  c.sectionApplies "750.1" ∧
    (applyingListedCreditSections ∧ verifiedApplicableRate)

/-- Section 750.1.1. Captures first 24% branch for tax years ending after March 19, 2012 and before January 1, 2013. -/
def historicRate24Percent (c : Context) (applying768Or770 : Prop) (taxYearEnd ratePercent : Nat) : Prop :=
  c.sectionApplies "750.1.1" ∧
    (applying768Or770 ∧ 20120319 < taxYearEnd ∧ taxYearEnd < 20130101 ∧ ratePercent = 24)

/-- Section 750.2. Captures annual CPI adjustment formula before rounding. -/
def annualIndexationFormula (c : Context) (year : Nat) (priorAmount currentCpi previousCpi adjusted : Rat) : Prop :=
  c.sectionApplies "750.2" ∧
    (2017 < year ∧ 0 < previousCpi ∧ adjusted = priorAmount + priorAmount * (currentCpi / previousCpi - 1))

/-- Section 750.3. Captures nearest $5 rounding with midpoint rounded upwards for nonnegative multiples. -/
def fiveDollarNearestRounding (c : Context) (adjusted rounded : Rat) (multiple : Nat) : Prop :=
  c.sectionApplies "750.3" ∧
    (rounded = Std.Internal.mkRat (multiple * 5) 1 ∧ rounded - 5 / 2 ≤ adjusted ∧ adjusted < rounded + 5 / 2)

/-- Section 752.0.0.1. Captures ordinary credit context subject to section 752.0.0.3. -/
def basicIndividualCreditGate (c : Context) (individualCredit subjectToCoveredBenefitReduction : Prop) : Prop :=
  c.sectionApplies "752.0.0.1" ∧
    (individualCredit ∧ ¬ subjectToCoveredBenefitReduction)

/-- Section 752.0.0.3. Captures reduction of basic credit base by verified statutory amounts. -/
def coveredBenefitBasicCreditReduction (c : Context) (residentInQuebecOnLastDay coveredBenefitAttributableToYear : Prop) (ordinaryAmount aggregateReductions adjustedAmount : Rat) : Prop :=
  c.sectionApplies "752.0.0.3" ∧
    (residentInQuebecOnLastDay ∧ coveredBenefitAttributableToYear ∧ adjustedAmount = ordinaryAmount - aggregateReductions)

/-- Section 752.0.0.4. Captures covered payment source branch. -/
def cnEsstOrJusticeCoveredBenefitBranch (c : Context) (section752003Applies qualifyingBenefitFromCnesstJusticeOrAuthorizedBody : Prop) : Prop :=
  c.sectionApplies "752.0.0.4" ∧
    (section752003Applies ∧ qualifyingBenefitFromCnesstJusticeOrAuthorizedBody)

/-- Section 752.0.0.5. Captures SAAQ benefit source branch. -/
def saaqCoveredBenefitBranch (c : Context) (section752003Applies benefitDeterminedBySaaq : Prop) : Prop :=
  c.sectionApplies "752.0.0.5" ∧
    (section752003Applies ∧ benefitDeterminedBySaaq)

/-- Section 752.0.0.6. Captures other-entity payment source branch. -/
def otherEntityCoveredBenefitBranch (c : Context) (section752003Applies benefitDeterminedByCnesstOrSaaq : Prop) : Prop :=
  c.sectionApplies "752.0.0.6" ∧
    (section752003Applies ∧ ¬ benefitDeterminedByCnesstOrSaaq)

/-- Section 752.0.1. Captures claim scope for qualifying dependant credit. -/
def dependantCreditGate (c : Context) (individual claimingQualifyingDependantAmount : Prop) : Prop :=
  c.sectionApplies "752.0.1" ∧
    (individual ∧ claimingQualifyingDependantAmount)

/-- Section 752.0.1.1. Captures year-of-age-18 proration event. -/
def age18DependantYearProrationGate (c : Context) (includesAmountUnderParagraphF dependantTurns18InYear : Prop) : Prop :=
  c.sectionApplies "752.0.1.1" ∧
    (includesAmountUnderParagraphF ∧ dependantTurns18InYear)

/-- Section 752.0.2. Captures applicable dependent amount reduction. -/
def dependentCreditReductionScope (c : Context) (amountUnder75201ForOnePerson verifiedReductionAmount : Prop) : Prop :=
  c.sectionApplies "752.0.2" ∧
    (amountUnder75201ForOnePerson ∧ verifiedReductionAmount)

/-- Section 752.0.2.1. Captures qualifying educational program dependency. -/
def eligibleEducationalProgramScope (c : Context) (programSatisfiesListedConditions : Prop) : Prop :=
  c.sectionApplies "752.0.2.1" ∧
    (programSatisfiesListedConditions)

/-- Section 752.0.2.2. Captures full-time deeming for eligible part-time study. -/
def functionalDeficiencyPartTimeDeemedFullTime (c : Context) (qualifyingMajorFunctionalDeficiency partTimeStudiesForThatReason : Prop) : Prop :=
  c.sectionApplies "752.0.2.2" ∧
    (qualifyingMajorFunctionalDeficiency ∧ partTimeStudiesForThatReason)

/-- Section 752.0.3. Captures enrolment prerequisite. -/
def educationalEnrolmentEvidenceGate (c : Context) (claimUnder75201d qualifyingEnrolmentVerified : Prop) : Prop :=
  c.sectionApplies "752.0.3" ∧
    (claimUnder75201d ∧ qualifyingEnrolmentVerified)

/-- Section 752.0.7. Captures shared dependent deduction allocation trigger. -/
def sharedDependantCreditGate (c : Context) (multipleClaimants samePerson sameTaxYear : Prop) : Prop :=
  c.sectionApplies "752.0.7" ∧
    (multipleClaimants ∧ samePerson ∧ sameTaxYear)

/-- Section 752.0.7.1. Captures incorporation of eligible spouse status. -/
def eligibleSpouseDefinitionContext (c : Context) (spouseMeetsReferencedYearDefinition : Prop) : Prop :=
  c.sectionApplies "752.0.7.1" ∧
    (spouseMeetsReferencedYearDefinition)

/-- Section 752.0.7.3. Captures nonresident period trigger for special family income. -/
def partYearResidencyFamilyIncomeRule (c : Context) (nonresidentAtSomeTimeInTaxationYear : Prop) : Prop :=
  c.sectionApplies "752.0.7.3" ∧
    (nonresidentAtSomeTimeInTaxationYear)

/-- Section 752.0.7.4. Captures tax otherwise payable deduction scope. -/
def qualifyingIndividualCreditScope (c : Context) (verifiedEligibleIndividualCredit : Prop) : Prop :=
  c.sectionApplies "752.0.7.4" ∧
    (verifiedEligibleIndividualCredit)

/-- Section 752.0.7.4.1. Captures monthly entitlement adjustment trigger. -/
def monthlyEntitlementAdjustmentScope (c : Context) (includedNamedAgeOrLivingAmount qualifyingMonthlyBenefitEntitlement : Prop) : Prop :=
  c.sectionApplies "752.0.7.4.1" ∧
    (includedNamedAgeOrLivingAmount ∧ qualifyingMonthlyBenefitEntitlement)

/-- Section 752.0.7.5. Captures spouse-based allocation context. -/
def eligibleSpouseSpecialAllocationGate (c : Context) (coveredIndividual eligibleSpouseMeetsStatutoryCondition : Prop) : Prop :=
  c.sectionApplies "752.0.7.5" ∧
    (coveredIndividual ∧ eligibleSpouseMeetsStatutoryCondition)

/-- Section 752.0.7.6. Captures spouse-specific credit condition. -/
def spouseCreditConditionScope (c : Context) (eligibleSpouse additionalCreditConditions : Prop) : Prop :=
  c.sectionApplies "752.0.7.6" ∧
    (eligibleSpouse ∧ additionalCreditConditions)

/-- Section 752.0.7.7. Captures necessary precondition for statutory coordination. -/
def specialAdjustmentCoordinationGate (c : Context) (section752074SecondParagraphConditionsMet : Prop) : Prop :=
  c.sectionApplies "752.0.7.7" ∧
    (section752074SecondParagraphConditionsMet)

/-- Section 752.0.8. Captures retirement income payment context. -/
def eligibleRetirementAmountScope (c : Context) (applying752074ThirdParagraphA verifiesIncludedRetirementPayment : Prop) : Prop :=
  c.sectionApplies "752.0.8" ∧
    (applying752074ThirdParagraphA ∧ verifiesIncludedRetirementPayment)

/-- Section 752.0.10. Captures one group of amounts excluded from section 752.0.8. -/
def retirementIncomeExclusionGate (c : Context) (amountIsListedPensionSupplementOrAllowance : Prop) : Prop :=
  c.sectionApplies "752.0.10" ∧
    (amountIsListedPensionSupplementOrAllowance)

/-- Section 752.0.10.0.1. Captures deemed payment context for life annuity. -/
def annuityDeemedPaymentScope (c : Context) (applying75208 verifiedPensionPlanPayment : Prop) : Prop :=
  c.sectionApplies "752.0.10.0.1" ∧
    (applying75208 ∧ verifiedPensionPlanPayment)

/-- Section 752.0.10.0.2. Captures covered income components after exclusion. -/
def eligibleWorkIncomeComponents (c : Context) (qualifyingWorkIncomeComponent excludedAmount : Prop) : Prop :=
  c.sectionApplies "752.0.10.0.2" ∧
    (qualifyingWorkIncomeComponent ∧ ¬ excludedAmount)

/-- Section 752.0.10.0.3. Captures reference day context for eligibility. -/
def workCreditReferenceDay (c : Context) (lastDayOrDeathDayCondition otherWorkCreditConditions : Prop) : Prop :=
  c.sectionApplies "752.0.10.0.3" ∧
    (lastDayOrDeathDayCondition ∧ otherWorkCreditConditions)

/-- Section 752.0.10.0.4. Captures volunteer firefighting definition gate. -/
def eligibleVolunteerFirefightingServices (c : Context) (qualifyingVolunteerServiceForFireSafetyService excludedService : Prop) : Prop :=
  c.sectionApplies "752.0.10.0.4" ∧
    (qualifyingVolunteerServiceForFireSafetyService ∧ ¬ excludedService)

/-- Section 752.0.10.0.5. Captures 200-hour inclusive threshold and $5,000 rate product. -/
def firefightingVolunteerCreditHoursAndRate (c : Context) (providedEligibleVolunteerFirefighting otherClaimConditions : Prop) (verifiedCombinedHours : Nat) (section750aRate credit : Rat) : Prop :=
  c.sectionApplies "752.0.10.0.5" ∧
    (providedEligibleVolunteerFirefighting ∧ otherClaimConditions ∧ 200 ≤ verifiedCombinedHours ∧ credit = 5000 * section750aRate)

/-- Section 752.0.10.0.6. Captures recognized organization dependency for volunteer service. -/
def searchRescueEligibleOrganizationGate (c : Context) (searchAndRescueOrganization verifiedRecognizedMembershipOrOtherQualification : Prop) : Prop :=
  c.sectionApplies "752.0.10.0.6" ∧
    (searchAndRescueOrganization ∧ verifiedRecognizedMembershipOrOtherQualification)

/-- Section 752.0.10.0.7. Captures 200-hour inclusive threshold and $5,000 rate product. -/
def searchRescueVolunteerCreditHoursAndRate (c : Context) (providedEligibleVolunteerSearchAndRescue otherClaimConditions : Prop) (verifiedCombinedHours : Nat) (section750aRate credit : Rat) : Prop :=
  c.sectionApplies "752.0.10.0.7" ∧
    (providedEligibleVolunteerSearchAndRescue ∧ otherClaimConditions ∧ 200 ≤ verifiedCombinedHours ∧ credit = 5000 * section750aRate)

/-- Section 752.0.10.0.8. Captures one dwelling category. -/
def dwellingDefinitionHousingUnitBranch (c : Context) (housingUnit : Prop) : Prop :=
  c.sectionApplies "752.0.10.0.8" ∧
    (housingUnit)

/-- Section 752.0.10.0.9. Captures $10,000 base at prescribed rate for eligible Québec dwelling. -/
def dwellingAcquisitionCredit (c : Context) (individualIsTrust residentOfQuebecAtYearEnd eligibleDwellingAcquiredInYear : Prop) (section750aRate credit : Rat) : Prop :=
  c.sectionApplies "752.0.10.0.9" ∧
    (¬ individualIsTrust ∧ residentOfQuebecAtYearEnd ∧ eligibleDwellingAcquiredInYear ∧ credit = 10000 * section750aRate)

/-- Section 752.0.10.0.10. Captures shared-credit coordination gate. -/
def dwellingCreditSharingScope (c : Context) (multipleEligibleClaimantsForSameAcquisition : Prop) : Prop :=
  c.sectionApplies "752.0.10.0.10" ∧
    (multipleEligibleClaimantsForSameAcquisition)

/-- Section 752.0.10.0.11. Captures clergy and related claimant categories. -/
def clergyCreditClaimantScope (c : Context) (clergyMember religiousOrderMember regularMinisterOfReligiousDenomination : Prop) : Prop :=
  c.sectionApplies "752.0.10.0.11" ∧
    (clergyMember ∨ religiousOrderMember ∨ regularMinisterOfReligiousDenomination)

/-- Section 752.0.10.1. Captures eligible agricultural product basis for gift definitions. -/
def eligibleFarmProductDefinitionScope (c : Context) (fromRecognizedFarm inListedProductCategory : Prop) : Prop :=
  c.sectionApplies "752.0.10.1" ∧
    (fromRecognizedFarm ∧ inListedProductCategory)

/-- Section 752.0.10.1.1. Captures scope of special gift definition rule. -/
def giftDefinitionValuationScope (c : Context) (testingPatronageOrMajorCulturalGift verifiedSpecialCondition : Prop) : Prop :=
  c.sectionApplies "752.0.10.1.1" ∧
    (testingPatronageOrMajorCulturalGift ∧ verifiedSpecialCondition)

/-- Section 752.0.10.2. Captures statutory condition dependency for listed categories. -/
def giftCategoryConditionsScope (c : Context) (computingOneOfListedGiftTotals verifiedGiftConditions : Prop) : Prop :=
  c.sectionApplies "752.0.10.2" ∧
    (computingOneOfListedGiftTotals ∧ verifiedGiftConditions)

/-- Section 752.0.10.2.1. Captures major cultural gift eligibility context. -/
def majorCulturalGiftConditionsScope (c : Context) (majorCulturalGiftClaim verifiedGiftConditions : Prop) : Prop :=
  c.sectionApplies "752.0.10.2.1" ∧
    (majorCulturalGiftClaim ∧ verifiedGiftConditions)

/-- Section 752.0.10.2.2. Captures patronage gift eligibility context. -/
def patronageGiftConditionsScope (c : Context) (patronageGiftClaim verifiedGiftConditions : Prop) : Prop :=
  c.sectionApplies "752.0.10.2.2" ∧
    (patronageGiftClaim ∧ verifiedGiftConditions)

/-- Section 752.0.10.3. Captures receipt branch for eligibility of claimed gift. -/
def giftReceiptEvidenceBranch (c : Context) (qualifyingGift provedByPrescribedReceiptFiledWithMinister : Prop) : Prop :=
  c.sectionApplies "752.0.10.3" ∧
    (qualifyingGift ∧ provedByPrescribedReceiptFiledWithMinister)

/-- Section 752.0.10.3.1. Captures compliance duty for spoiled receipt form. -/
def spoiledReceiptCompliance (c : Context) (organizationOrDonee appliesPrescribedSpoiledReceiptRequirements : Prop) : Prop :=
  c.sectionApplies "752.0.10.3.1" ∧
    (organizationOrDonee ∧ appliesPrescribedSpoiledReceiptRequirements)

/-- Section 752.0.10.3.2. Captures special fair market value and proceeds context. -/
def qualifiedGiftFairValueScope (c : Context) (individualGiftOfQualifiedProperty applyingNamedProvisions : Prop) : Prop :=
  c.sectionApplies "752.0.10.3.2" ∧
    (individualGiftOfQualifiedProperty ∧ applyingNamedProvisions)

/-- Section 752.0.10.4. Captures cultural gift fair value dependency. -/
def culturalGiftFairValueContext (c : Context) (computingTotalCulturalGifts verifiedValuation : Prop) : Prop :=
  c.sectionApplies "752.0.10.4" ∧
    (computingTotalCulturalGifts ∧ verifiedValuation)

/-- Section 752.0.10.4.0.1. Captures federal cultural valuation context. -/
def culturalPropertyValuationRuleScope (c : Context) (applyingNamedGiftRules qualifyingFederalValuationCondition : Prop) : Prop :=
  c.sectionApplies "752.0.10.4.0.1" ∧
    (applyingNamedGiftRules ∧ qualifyingFederalValuationCondition)

/-- Section 752.0.10.4.0.1.1. Captures special override to previous valuation provision. -/
def specialCulturalGiftValuationOverride (c : Context) (appliesNamedGiftProvisions verifiedOverrideConditions : Prop) : Prop :=
  c.sectionApplies "752.0.10.4.0.1.1" ∧
    (appliesNamedGiftProvisions ∧ verifiedOverrideConditions)

/-- Section 752.0.10.4.0.2. Captures written request right for potentially qualifying ecological property. -/
def environmentMinisterWrittenValueRequest (c : Context) (writtenRequestToEnvironmentMinister disposedOrProposedDispositionOfPotentiallyQualifiedProperty : Prop) : Prop :=
  c.sectionApplies "752.0.10.4.0.2" ∧
    (writtenRequestToEnvironmentMinister ∧ disposedOrProposedDispositionOfPotentiallyQualifiedProperty)

/-- Section 752.0.10.4.0.3. Captures determination duty triggered by received request. -/
def environmentMinisterDeterminationDuty (c : Context) (qualifyingWrittenRequestReceived determinationMadeWithDispatch : Prop) : Prop :=
  c.sectionApplies "752.0.10.4.0.3" ∧
    (qualifyingWrittenRequestReceived ∧ determinationMadeWithDispatch)

/-- Section 752.0.10.4.0.4. Captures 90-day taxpayer redetermination request window. -/
def environmentValuationReviewDeadline (c : Context) (notifiedOfValue writtenRequestForReview : Prop) (notificationDay requestDay : Nat) : Prop :=
  c.sectionApplies "752.0.10.4.0.4" ∧
    (notifiedOfValue ∧ writtenRequestForReview ∧ notificationDay ≤ requestDay ∧ requestDay ≤ notificationDay + 90)

/-- Section 752.0.10.4.0.5. Captures certificate duty for disposition to qualified donee. -/
def environmentValueCertificateDuty (c : Context) (valueDeterminedOrRedetermined disposedToQualifiedDonee certificateIssuedToDisposer : Prop) : Prop :=
  c.sectionApplies "752.0.10.4.0.5" ∧
    (valueDeterminedOrRedetermined ∧ disposedToQualifiedDonee ∧ certificateIssuedToDisposer)

/-- Section 752.0.10.4.0.6. Captures written request and excluded cultural property scope. -/
def cultureMinisterWrittenValueRequest (c : Context) (writtenRequestToCultureMinister disposedOrProposedQualifiedProperty excludedCulturalPropertyUnder232ThirdParagraph : Prop) : Prop :=
  c.sectionApplies "752.0.10.4.0.6" ∧
    (writtenRequestToCultureMinister ∧ disposedOrProposedQualifiedProperty ∧ ¬ excludedCulturalPropertyUnder232ThirdParagraph)

end QuebecLaw.TaxationAct.Provisions3211To3410
