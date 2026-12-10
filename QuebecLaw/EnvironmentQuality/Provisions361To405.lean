namespace QuebecLaw.EnvironmentQuality.Provisions361To405

/-- Q-2, s. 53.31.0.3. Municipal by-law authority to enable facilities for container returns. -/
def containerReturnPermitByLawWithinScope (localMunicipalCouncilActsByByLaw permitsForCoveredUseOrBuilding returnableContainerFacilityPurpose : Prop) : Prop :=
  localMunicipalCouncilActsByByLaw ∧ permitsForCoveredUseOrBuilding ∧ returnableContainerFacilityPurpose

/-- Q-2, s. 53.31.0.4. Obligation to compensate designated service providers. -/
def recoveryServicesCompensationDue (coveredContributor personPrescribedByRegulation coveredRecoveryOrReclamationService prescribedConditionsMet : Prop) : Prop :=
  coveredContributor ∧ personPrescribedByRegulation ∧ coveredRecoveryOrReclamationService ∧ prescribedConditionsMet

/-- Q-2, s. 53.31.0.5. Annual calculation by the Société on prescribed criteria and services. -/
def annualCompensationDeterminationComplies (determinedBySociete annually prescribedMethodAndCriteria basedOnServicesForDesignatedMaterials : Prop) : Prop :=
  determinedBySociete ∧ annually ∧ prescribedMethodAndCriteria ∧ basedOnServicesForDesignatedMaterials

/-- Q-2, s. 53.31.0.6. Representation of persons owing contributions by certified body. -/
def certifiedBodyMayRepresentContributor (certifiedUnder53_31_0_7 personOwesCompensatoryContribution : Prop) : Prop :=
  certifiedUnder53_31_0_7 ∧ personOwesCompensatoryContribution

/-- Q-2, s. 53.31.0.7. Applications to the Société under regulated procedure. -/
def certificationApplicationRouteComplies (applicationMadeToSociete prescribedFilingProcedure : Prop) : Prop :=
  applicationMadeToSociete ∧ prescribedFilingProcedure

/-- Q-2, s. 53.31.0.8. Collection from members and qualifying nonmembers for statutory purposes. -/
def certifiedBodyMayCollect (certifiedBody member similarActivityForDesignatedMaterials authorizedCollectionPurpose : Prop) : Prop :=
  certifiedBody ∧ (member ∨ similarActivityForDesignatedMaterials) ∧ authorizedCollectionPurpose

/-- Q-2, s. 53.31.0.9. Mandatory regulation of amount payable to the Société. -/
def societeCostAmountPrescribed (governmentRegulation indemnifiesSocieteForCoveredCosts : Prop) : Prop :=
  governmentRegulation ∧ indemnifiesSocieteForCoveredCosts

/-- Q-2, s. 54. Hazardous-material exclusion and sections 65–66 exception. -/
def eliminationSubdivisionApplies (hazardousMaterial provisionIn65Through66 : Prop) : Prop :=
  ¬ hazardousMaterial ∨ provisionIn65Through66

/-- Q-2, s. 56. Financial guarantee prerequisite for designated facilities. -/
def facilityOperationMeetsFinancialGuaranteeGate (facilityDesignated socialTrustSetUp compliesWithPrescribedTerms : Prop) : Prop :=
  ¬ facilityDesignated ∨ (socialTrustSetUp ∧ compliesWithPrescribedTerms)

/-- Q-2, s. 57. Committee duty for covered facility operators. -/
def facilityMonitoringCommitteeRequired (facilityDesignatedByRegulation : Prop) : Prop :=
  facilityDesignatedByRegulation

/-- Q-2, s. 58. Remedial power on establishment, operation, closure or post-closure noncompliance. -/
def facilityRemedialOrderGrounds (ministerFoundNoncompliance coveredOperatorOrOversightPerson : Prop) : Prop :=
  ministerFoundNoncompliance ∧ coveredOperatorOrOversightPerson

/-- Q-2, s. 60. Inquiry prerequisite to a directive concerning municipal facility establishment, change or closure. -/
def municipalFacilityMeasureAvailable (ministerConductedInquiry municipalFacilityMeasureCovered : Prop) : Prop :=
  ministerConductedInquiry ∧ municipalFacilityMeasureCovered

/-- Q-2, s. 61. Minister’s order in absence of municipal agreement and on inquiry finding. -/
def jointMunicipalServiceOrderGrounds (inquiryEstablishedObviousAdvantage municipalitiesDidNotAgree : Prop) : Prop :=
  inquiryEstablishedObviousAdvantage ∧ municipalitiesDidNotAgree

/-- Q-2, s. 64.1. Regulation defines facilities subject to tariff provisions. -/
def tariffSubdivisionApplies (facilityDesignatedByRegulation : Prop) : Prop :=
  facilityDesignatedByRegulation

/-- Q-2, s. 64.2. Price under published tariff or municipal commission decision. -/
def facilityPriceAuthorized (conformsToPublishedInForceTariff conformsToCommissionPrice : Prop) : Prop :=
  conformsToPublishedInForceTariff ∨ conformsToCommissionPrice

/-- Q-2, s. 64.3. Advance publication and notice in qualified newspaper. -/
def tariffPublicationCoreComplies (daysBeforeEffective : Nat) (correctNewspaper simultaneousNotice : Prop) : Prop :=
  90 ≤ daysBeforeEffective ∧ correctNewspaper ∧ simultaneousNotice

/-- Q-2, s. 64.4. Application to change all or some prices and associated inquiry. -/
def commissionMayReviewPublishedPrices (personApplies pricesPublishedByOperator : Prop) : Prop :=
  personApplies ∧ pricesPublishedByOperator

/-- Q-2, s. 64.5. Forty-five-day written application with proof and notification. -/
def tariffApplicationComplies (daysAfterPublication : Nat) (inWriting proofOfPublication operatorNotified : Prop) : Prop :=
  daysAfterPublication ≤ 45 ∧ inWriting ∧ proofOfPublication ∧ operatorNotified

/-- Q-2, s. 64.6. Conditions and minimum waiting period for interim prices. -/
def temporaryPriceMayBeEffective (daysAfterNotification : Nat) (interestedPersonApplication summaryInquiry coveredBeforeFinalDecision : Prop) : Prop :=
  2 ≤ daysAfterNotification ∧ interestedPersonApplication ∧ summaryInquiry ∧ coveredBeforeFinalDecision

end QuebecLaw.EnvironmentQuality.Provisions361To405
