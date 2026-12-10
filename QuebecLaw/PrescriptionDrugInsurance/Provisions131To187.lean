namespace QuebecLaw.PrescriptionDrugInsurance.Provisions131To187

/-- Evidence of enactment, controlling version, and temporal applicability in a concrete case. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 82. Models a participation route to the offence. -/
def assistanceInSection81Offence (c : Context)
    (assistedOrInducedCommission section81Offence : Prop)
    : Prop :=
  c.sectionApplies "82" ∧
    (assistedOrInducedCommission ∧ section81Offence)

/-- Section 82.1. Models the protected conduct branches and retaliation. -/
def retaliationAgainstProtectedPersonOffence (c : Context)
    (threatIntimidationOrReprisal becauseOfCompliance becauseOfStatutoryRight becauseOfReport : Prop)
    : Prop :=
  c.sectionApplies "82.1" ∧
    (threatIntimidationOrReprisal ∧ (becauseOfCompliance ∨ becauseOfStatutoryRight ∨ becauseOfReport))

/-- Section 83. Models the ordinary fine range for contravention of sections 37–42. -/
def sections37To42ContraventionFine (c : Context)
    (violatesSections37To42 : Prop)
    (fine : Nat)
    : Prop :=
  c.sectionApplies "83" ∧
    (violatesSections37To42 ∧ 500 ≤ fine ∧ fine ≤ 5000)

/-- Section 84. Models the ordinary fine range for failure to pool insured-member risks in contravention of section 43. -/
def riskPoolingFailureFine (c : Context)
    (coveredInsurerOrPlanAdministrator failsRiskPoolingRequiredBy43 : Prop)
    (fine : Nat)
    : Prop :=
  c.sectionApplies "84" ∧
    (coveredInsurerOrPlanAdministrator ∧ failsRiskPoolingRequiredBy43 ∧ 2500 ≤ fine ∧ fine ≤ 250000)

/-- Section 84.1. Models the ordinary fine range for extending covered benefits under the private group plan to a nonmember. -/
def privateGroupCoverageToNonmemberFine (c : Context)
    (coveredPrivateGroupPlan offersOrMaintainsCoveredBenefitsForNonmember : Prop)
    (fine : Nat)
    : Prop :=
  c.sectionApplies "84.1" ∧
    (coveredPrivateGroupPlan ∧ offersOrMaintainsCoveredBenefitsForNonmember ∧ 2500 ≤ fine ∧ fine ≤ 250000)

/-- Section 84.2. Models the ordinary fine range for the prohibited non-equivalent individual contract route. -/
def nonEquivalentIndividualContractFine (c : Context)
    (section16GroupMember offeredOrMaintainedNonEquivalentIndividualCoverageInBreachOf422 : Prop)
    (fine : Nat)
    : Prop :=
  c.sectionApplies "84.2" ∧
    (section16GroupMember ∧ offeredOrMaintainedNonEquivalentIndividualCoverageInBreachOf422 ∧ 2500 ≤ fine ∧ fine ≤ 250000)

/-- Section 84.2.1. Models the ordinary fine range for the group insurer or plan administrator’s prohibited restriction on pharmacist choice. -/
def pharmacistChoiceRestrictionFine (c : Context)
    (groupInsurerOrPlanAdministrator restrictedBeneficiaryChoiceInBreachOf4221 : Prop)
    (fine : Nat)
    : Prop :=
  c.sectionApplies "84.2.1" ∧
    (groupInsurerOrPlanAdministrator ∧ restrictedBeneficiaryChoiceInBreachOf4221 ∧ 10000 ≤ fine ∧ fine ≤ 1000000)

/-- Section 84.2.2. Models the ordinary fine range for the section 60.0.5 second-paragraph branch. -/
def manufacturerWholesalerIntermediaryContraventionFine (c : Context)
    (coveredActor violates6005Paragraph2 : Prop)
    (fine : Nat)
    : Prop :=
  c.sectionApplies "84.2.2" ∧
    (coveredActor ∧ violates6005Paragraph2 ∧ 2500 ≤ fine ∧ fine ≤ 250000)

/-- Section 84.3. Models the ordinary fine range for the listed failures of regulated insurance actors. -/
def requiredDocumentsOrNoticeFailureFine (c : Context)
    (coveredInsuranceActor missingRequiredDocumentsOrBoardNotification : Prop)
    (fine : Nat)
    : Prop :=
  c.sectionApplies "84.3" ∧
    (coveredInsuranceActor ∧ missingRequiredDocumentsOrBoardNotification ∧ 1000 ≤ fine ∧ fine ≤ 100000)

/-- Section 84.3.0.1. Models the ordinary fine range for a covered regulation violation by an owner pharmacist. -/
def ownerPharmacistRegulationContraventionFine (c : Context)
    (ownerPharmacist violatesSection80Paragraph41Regulation : Prop)
    (fine : Nat)
    : Prop :=
  c.sectionApplies "84.3.0.1" ∧
    (ownerPharmacist ∧ violatesSection80Paragraph41Regulation ∧ 10000 ≤ fine ∧ fine ≤ 100000)

/-- Section 84.3.1. Models the manufacturer offence and fine range on the section 80.1 branch. -/
def manufacturerSection801ContraventionFine (c : Context)
    (accreditedManufacturer violatesSection801 : Prop)
    (fine : Nat)
    : Prop :=
  c.sectionApplies "84.3.1" ∧
    (accreditedManufacturer ∧ violatesSection801 ∧ 10000 ≤ fine ∧ fine ≤ 1000000)

/-- Section 84.3.2. Models the operator or prescriber fine. -/
def seniorsResidenceOperatorOrPrescriberFine (c : Context)
    (operatorOfPrivateSeniorsResidenceOrPrescriber violatesSection803SecondParagraph : Prop)
    (fine : Nat)
    : Prop :=
  c.sectionApplies "84.3.2" ∧
    (operatorOfPrivateSeniorsResidenceOrPrescriber ∧ violatesSection803SecondParagraph ∧ 5000 ≤ fine ∧ fine ≤ 50000)

/-- Section 84.4. Models the ordinary fine range for the covered employer’s failure to deduct or remit. -/
def employerDeductionOrRemittanceFailureFine (c : Context)
    (employerOfSection16EmploymentGroup requiredDeductionOrRemittanceFailed : Prop)
    (fine : Nat)
    : Prop :=
  c.sectionApplies "84.4" ∧
    (employerOfSection16EmploymentGroup ∧ requiredDeductionOrRemittanceFailed ∧ 2500 ≤ fine ∧ fine ≤ 25000)

/-- Section 84.5. Models equal statutory penalty for covered participation. -/
def aiderOrInducerSamePenalty (c : Context)
    (aidedOrInduced actOffence : Prop)
    (penalty prescribedUnderlyingPenalty : Nat)
    : Prop :=
  c.sectionApplies "84.5" ∧
    (aidedOrInduced ∧ actOffence ∧ penalty = prescribedUnderlyingPenalty)

/-- Section 84.6. Models the ordinary fine range for a pharmacist’s receipt of an unauthorized benefit connected to a claim or payment. -/
def pharmacistUnauthorizedBenefitFine (c : Context)
    (pharmacist receivedBenefitConnectedToClaimedOrPaidService benefitNotAuthorizedByRegulation : Prop)
    (fine : Nat)
    : Prop :=
  c.sectionApplies "84.6" ∧
    (pharmacist ∧ receivedBenefitConnectedToClaimedOrPaidService ∧ benefitNotAuthorizedByRegulation ∧ 10000 ≤ fine ∧ fine ≤ 100000)

/-- Section 84.7. Models the ordinary fine range for an accredited supplier’s breach of a prescribed condition or commitment. -/
def accreditedSupplierRegulatoryConditionFine (c : Context)
    (accreditedManufacturerOrWholesaler violatedPrescribedConditionOrCommitment : Prop)
    (fine : Nat)
    : Prop :=
  c.sectionApplies "84.7" ∧
    (accreditedManufacturerOrWholesaler ∧ violatedPrescribedConditionOrCommitment ∧ 2500 ≤ fine ∧ fine ≤ 250000)

/-- Section 85. Models the ordinary fine range for a prescribed regulatory offence outside the two special fine routes. -/
def defaultRegulationContraventionFine (c : Context)
    (contraventionOfPrescribedRegulatoryOffence specialFineExceptionCleared : Prop)
    (fine : Nat)
    : Prop :=
  c.sectionApplies "85" ∧
    (contraventionOfPrescribedRegulatoryOffence ∧ specialFineExceptionCleared ∧ 100 ≤ fine ∧ fine ≤ 1000)

/-- Section 85.0.1. Models both limitation boundaries. -/
def penalProceedingsDoubleTimeLimit (c : Context)
    (coveredPenalProceeding : Prop)
    (offenceDate knownDate filedDate oneYearFromKnowledge fiveYearsFromOffence : Nat)
    : Prop :=
  c.sectionApplies "85.0.1" ∧
    (coveredPenalProceeding ∧ offenceDate ≤ knownDate ∧ knownDate ≤ filedDate ∧ filedDate ≤ oneYearFromKnowledge ∧ filedDate ≤ fiveYearsFromOffence)

/-- Section 85.0.2. Models doubling both statutory endpoints for a subsequent offence. -/
def subsequentOffenceFineRangeDoubled (c : Context)
    (subsequentOffence : Prop)
    (ordinaryMinimum ordinaryMaximum doubledMinimum doubledMaximum : Nat)
    : Prop :=
  c.sectionApplies "85.0.2" ∧
    (subsequentOffence ∧ doubledMinimum = 2 * ordinaryMinimum ∧ doubledMaximum = 2 * ordinaryMaximum)

/-- Section 85.2. Models representative recovery authority. -/
def boardMayRecoverOnBehalfOfInsurerOrAdministrator (c : Context)
    (boardInstitutesActionForUnlawfulCollection qualifyingGroupInsurerOrPlanAdministrator advanceNoticeGiven reasonableTimeToBringOwnAction : Prop)
    : Prop :=
  c.sectionApplies "85.2" ∧
    (boardInstitutesActionForUnlawfulCollection ∧ qualifyingGroupInsurerOrPlanAdministrator ∧ advanceNoticeGiven ∧ reasonableTimeToBringOwnAction)

/-- Section 85.3. Models the bar on notifying a monetary administrative penalty for the same failure. -/
def sameFactsOffenceServiceBarsPenaltyNotification (c : Context)
    (statementOfOffenceAlreadyServed sameProvision sameDay sameFacts : Prop)
    : Prop :=
  c.sectionApplies "85.3" ∧
    (statementOfOffenceAlreadyServed ∧ sameProvision ∧ sameDay ∧ sameFacts)

/-- Section 86. Models the original report deadline (YYYYMMDD). -/
def initialActReportDeadline (c : Context)
    (reportToGovernmentOnApplicationAndAdvisability : Prop)
    (presented : Nat)
    : Prop :=
  c.sectionApplies "86" ∧
    (reportToGovernmentOnApplicationAndAdvisability ∧ presented ≤ 20000101)

/-- Section 86.1. Models the historic report deadline (YYYYMMDD). -/
def transitionalSections131And281ReportDeadline (c : Context)
    (reportUnder861 beforeSpecifiedModification : Prop)
    (presented : Nat)
    : Prop :=
  c.sectionApplies "86.1" ∧
    (reportUnder861 ∧ beforeSpecifiedModification ∧ presented ≤ 20050101)

/-- Section 87. Models statutory responsibility in the English edition. -/
def ministerResponsibleForAct (c : Context)
    (actor : String)
    : Prop :=
  c.sectionApplies "87" ∧
    (actor = "Minister of Health and Social Services")

/-- Section 112. Models the deadline for the special rule permitting adoption absent the usual draft publication. -/
def earlyRegulationDraftPublicationException (c : Context)
    (governmentRegulation under78Or113 : Prop)
    (madeDate : Nat)
    : Prop :=
  c.sectionApplies "112" ∧
    (governmentRegulation ∧ under78Or113 ∧ madeDate ≤ 19961231)

/-- Section 113. Models one transitional rulemaking head for previously paid contributions. -/
def governmentMaySetTransitionalContributionTreatment (c : Context)
    (governmentRegulation coveredPersonAndReferencePeriod preRepealHealthInsuranceContribution : Prop)
    : Prop :=
  c.sectionApplies "113" ∧
    (governmentRegulation ∧ coveredPersonAndReferencePeriod ∧ preRepealHealthInsuranceContribution)

/-- Section 114. Models continuation of listed prior regulations. -/
def legacyHealthInsuranceRegulationContinuity (c : Context)
    (coveredFormerHealthInsuranceRegulation notAmendedReplacedOrRepealedUnderAct : Prop)
    : Prop :=
  c.sectionApplies "114" ∧
    (coveredFormerHealthInsuranceRegulation ∧ notAmendedReplacedOrRepealedUnderAct)

/-- Section 115. Models continuation pending appointment to the new council. -/
def legacyPharmacologyCouncilAndMembersContinue (c : Context)
    (legacyCouncilOrExistingMember newCouncilMembersNotYetAppointed : Prop)
    : Prop :=
  c.sectionApplies "115" ∧
    (legacyCouncilOrExistingMember ∧ newCouncilMembersNotYetAppointed)

/-- Section 116. Models transitional authority up to August 1, 1997 (YYYYMMDD). -/
def governmentMayCorrectEarlyTransitionOmission (c : Context)
    (governmentRegulation remediesOmissionToImplementBasicPlan : Prop)
    (madeDate : Nat)
    : Prop :=
  c.sectionApplies "116" ∧
    (governmentRegulation ∧ remediesOmissionToImplementBasicPlan ∧ madeDate ≤ 19970801)

/-- Section 117. Models the deemed commencement dates only for the specified tax instalment purposes. -/
def oldTaxInstalmentDeemedCommencement (c : Context)
    (coveredR5Individual : Prop)
    (taxSection paymentYear deemedStart : Nat)
    : Prop :=
  c.sectionApplies "117" ∧
    (coveredR5Individual ∧ ((taxSection = 1025 ∧ paymentYear = 1997 ∧ deemedStart = 19960101) ∨ (taxSection = 1026 ∧ ((paymentYear = 1997 ∧ deemedStart = 19950101) ∨ (paymentYear = 1998 ∧ deemedStart = 19960101)))))

/-- Section 118. Models authority to assign effective dates by class. -/
def governmentMaySpecifyClassEffectiveDate (c : Context)
    (governmentCommencementOrder classesOfPersonsDeterminedByGovernment : Prop)
    : Prop :=
  c.sectionApplies "118" ∧
    (governmentCommencementOrder ∧ classesOfPersonsDeterminedByGovernment)

end QuebecLaw.PrescriptionDrugInsurance.Provisions131To187
