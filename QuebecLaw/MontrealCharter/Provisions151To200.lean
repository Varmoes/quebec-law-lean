namespace QuebecLaw.MontrealCharter.Provisions151To200

/-- C-11.4, s. 84: General local municipal jurisdiction subject to charter and order. -/
def MontrealGeneralLocalMunicipalJurisdictionApplies (matterWithinGeneralLocalMunicipalJurisdiction charterOrSection9OrderDisplaces : Prop) : Prop :=
  matterWithinGeneralLocalMunicipalJurisdiction ∧ ¬ charterOrSection9OrderDisplaces

/-- C-11.4, s. 85: Reciprocal city–borough service offers become effective upon receiving council's resolution. -/
def MontrealCityBoroughServiceResolutionEffective (serviceRelatesToReceivingCouncilJurisdiction offeringCouncilPassedResolution receivingCouncilAcceptedByResolution : Prop) : Prop :=
  serviceRelatesToReceivingCouncilJurisdiction ∧ offeringCouncilPassedResolution ∧ receivingCouncilAcceptedByResolution

/-- C-11.4, s. 85.1: Inter-borough service offer effective on acceptance resolution. -/
def MontrealInterBoroughServiceResolutionEffective (serviceRelatesToReceivingBoroughJurisdiction offeringBoroughPassedResolution receivingBoroughAcceptedByResolution : Prop) : Prop :=
  serviceRelatesToReceivingBoroughJurisdiction ∧ offeringBoroughPassedResolution ∧ receivingBoroughAcceptedByResolution

/-- C-11.4, s. 85.1.1: Joint establishment or operation with required resolutions and core terms. -/
def MontrealSharedBoroughInfrastructureResolutionCoreSatisfied (withinBothBoroughJurisdictions eachCouncilAdoptedResolution includesDescriptionDecisionCostsAndEndTerms : Prop) : Prop :=
  withinBothBoroughJurisdictions ∧ eachCouncilAdoptedResolution ∧ includesDescriptionDecisionCostsAndEndTerms

/-- C-11.4, s. 85.2: City may request return of all or part of misapplied subsidy. -/
def MontrealNonprofitSubsidyRecoveryMayBeRequested (recipientIsNonprofit usedSubsidyForAnotherPurpose : Prop) : Prop :=
  recipientIsNonprofit ∧ usedSubsidyForAnotherPurpose

/-- C-11.4, s. 85.3: City council may give opinions and recommendations on borough matters. -/
def MontrealCityCouncilBoroughAdviceAvailable (matterWithinBoroughCouncilAuthority : Prop) : Prop :=
  matterWithinBoroughCouncilAuthority

/-- C-11.4, s. 85.4: City council may set establishment and update rules for allotment. -/
def MontrealAllotmentRulesMayBeSetByResolution (resolutionSetsSection143AllotmentRules : Prop) : Prop :=
  resolutionSetsSection143AllotmentRules

/-- C-11.4, s. 85.5: Absolute majority ordinarily and two-thirds for duration beyond two years. -/
def MontrealCityAssumptionOfBoroughPowerVoteSatisfied (exceedsTwoYearsIncludingExtension : Prop) (councilMembers affirmativeVotes : Nat) : Prop :=
  councilMembers < 2 * affirmativeVotes ∧ (exceedsTwoYearsIncludingExtension → 2 * councilMembers ≤ 3 * affirmativeVotes)

/-- C-11.4, s. 86: City by-law prevails in case of incompatibility. -/
def MontrealCityBylawPrevailsOverIncompatibleBoroughBylaw (cityAndBoroughBylawProvisionsIncompatible : Prop) : Prop :=
  cityAndBoroughBylawProvisionsIncompatible

/-- C-11.4, s. 86.1: Mandatory adoption of Montréal rights and responsibilities charter. -/
def MontrealRightsAndResponsibilitiesCharterAdoptionSatisfied (cityCouncilAdoptedMontrealRightsAndResponsibilitiesCharter : Prop) : Prop :=
  cityCouncilAdoptedMontrealRightsAndResponsibilitiesCharter

/-- C-11.4, s. 87: Additional jurisdiction within statutory fields and enabling texts. -/
def MontrealAdditionalSpecialJurisdictionGate (listedSpecialField powerProvidedByActOrSection9Order : Prop) : Prop :=
  listedSpecialField ∧ powerProvidedByActOrSection9Order

/-- C-11.4, s. 88: Planning program must include supplemental rules and criteria document. -/
def MontrealPlanningProgramAdditionalDocumentRequirementSatisfied (includesDocumentWithRequiredRulesAndCriteria : Prop) : Prop :=
  includesDocumentWithRequiredRulesAndCriteria

/-- C-11.4, s. 89: Covered project can be authorized by by-law despite borough by-law. -/
def MontrealCouncilMayOverrideBoroughBylawForCoveredProject (listedProjectCategory authorizedByCityCouncilBylaw : Prop) : Prop :=
  listedProjectCategory ∧ authorizedByCityCouncilBylaw

/-- C-11.4, s. 89.1: Public consultation, hearing and reporting for section 89 draft. -/
def MontrealSection89DraftPublicConsultationRequirementSatisfied (draftSection89Bylaw consultationConductedByMontrealPublicConsultationOffice heldPublicHearings preparedReport : Prop) : Prop :=
  draftSection89Bylaw ∧ consultationConductedByMontrealPublicConsultationOffice ∧ heldPublicHearings ∧ preparedReport

/-- C-11.4, s. 89.1.1: Borough by-law references also include covered related municipalities in agglomeration context. -/
def MontrealAgglomerationPlanningBylawReferenceExpanded (coveredSection89Decision inExerciseOfAgglomerationPower : Prop) : Prop :=
  coveredSection89Decision ∧ inExerciseOfAgglomerationPower

/-- C-11.4, s. 89.1.2: Qualifying participation policy displaces otherwise required referendum approval. -/
def MontrealCompliantParticipationPolicyRemovesReferendumApproval (otherwiseReferendumApprovalRequired participationPolicyCompliesWithSection80Point3Regulation : Prop) : Prop :=
  otherwiseReferendumApprovalRequired ∧ participationPolicyCompliesWithSection80Point3Regulation

/-- C-11.4, s. 89.2: City may define borough by-laws exempt from conformity review. -/
def MontrealCanExemptBoroughBylawFromPlanningConformityReview (cityBylawDesignatesExemptCase : Prop) : Prop :=
  cityBylawDesignatesExemptCase

/-- C-11.4, s. 90: City assigns borough officer for permits and certificates. -/
def MontrealBoroughPermitOfficerAssignmentSatisfied (officerAssignedToBorough responsibleForCoveredPermitsAndCertificates : Prop) : Prop :=
  officerAssignedToBorough ∧ responsibleForCoveredPermitsAndCertificates

/-- C-11.4, s. 91: City development plan encompasses enumerated policy objectives. -/
def MontrealDevelopmentPlanCoversListedObjectives (territorialDevelopmentPlan coversStatutoryObjectives : Prop) : Prop :=
  territorialDevelopmentPlan ∧ coversStatutoryObjectives

/-- C-11.4, s. 91.1: City council exercises economic promotion and development jurisdiction subject to section 137. -/
def MontrealCouncilEconomicDevelopmentJurisdictionApplies (economicPromotionOrDevelopment subjectToSection137ConstraintSatisfied : Prop) : Prop :=
  economicPromotionOrDevelopment ∧ subjectToSection137ConstraintSatisfied

/-- C-11.4, s. 92: May exercise covered residual-materials powers outside city territory. -/
def MontrealExtrateritorialResidualMaterialsPowerAvailable (powerProvidedByMunicipalPowersActForResidualMaterialsManagement : Prop) : Prop :=
  powerProvidedByMunicipalPowersActForResidualMaterialsManagement

/-- C-11.4, s. 94: City council exercises powers over Schedule D parks and facilities. -/
def MontrealCouncilJurisdictionOverScheduledFacilitiesApplies (parkOrFacilityListedInScheduleD : Prop) : Prop :=
  parkOrFacilityListedInScheduleD

/-- C-11.4, s. 100: Agreement on Cultural Heritage Act applicability to qualifying park. -/
def MontrealHeritageParkAgreementAvailable (cityAndCultureMinisterParties parkWhollyOrPartlyInCoveredLandArea : Prop) : Prop :=
  cityAndCultureMinisterParties ∧ parkWhollyOrPartlyInCoveredLandArea

/-- C-11.4, s. 102: Nonprofit contractual management of activities in city-council-managed park. -/
def MontrealParkActivityManagementDelegationAvailable (parkManagedByCityCouncil nonprofitBody actsForCity : Prop) : Prop :=
  parkManagedByCityCouncil ∧ nonprofitBody ∧ actsForCity

/-- C-11.4, s. 104: Creates fund and requires annual contribution at least basic amount. -/
def MontrealSocialHousingFundAnnualContributionSatisfied (fundEstablished : Prop) (annualContribution requiredBasicContribution : Nat) : Prop :=
  fundEstablished ∧ requiredBasicContribution ≤ annualContribution

/-- C-11.4, s. 105: Designation of arterial versus borough roads within city jurisdiction. -/
def MontrealRoadSystemClassificationDutySatisfied (identifiesArterialRoads identifiesBoroughRoads : Prop) : Prop :=
  identifiesArterialRoads ∧ identifiesBoroughRoads

/-- C-11.4, s. 105.2: Consent from origin municipality required before covered treatment contract. -/
def MontrealWastewaterTreatmentContractConsentGate (sourcePersonIsNotMunicipality originMunicipalityConsentedBeforeContract : Prop) : Prop :=
  sourcePersonIsNotMunicipality ∧ originMunicipalityConsentedBeforeContract

/-- C-11.4, s. 105.3: Ministerial approval of qualifying water purification support agreements. -/
def MontrealWaterPurificationSupportAgreementApprovalGate (coveredWaterPurificationSupportAgreement responsibleMinisterApproved : Prop) : Prop :=
  coveredWaterPurificationSupportAgreement ∧ responsibleMinisterApproved

/-- C-11.4, s. 106: Police Act applies subject to charter subdivision. -/
def MontrealPoliceDepartmentPoliceActOrdinaryApplication (montrealPoliceDepartment subdivisionProvidesOtherwise : Prop) : Prop :=
  montrealPoliceDepartment ∧ ¬ subdivisionProvidesOtherwise

/-- C-11.4, s. 107: Chief, police officers and other necessary personnel constitute department. -/
def MontrealPoliceDepartmentCompositionCoreSatisfied (includesChief includesPoliceOfficers includesOtherNecessaryPersonnel : Prop) : Prop :=
  includesChief ∧ includesPoliceOfficers ∧ includesOtherNecessaryPersonnel

/-- C-11.4, s. 108: Government appointment on ministerial recommendation after two consultations. -/
def MontrealPoliceChiefAppointmentProcedureSatisfied (governmentAppoints ministerRecommends consultedCityCouncil consultedPublicSafetyCommittee : Prop) : Prop :=
  governmentAppoints ∧ ministerRecommends ∧ consultedCityCouncil ∧ consultedPublicSafetyCommittee

/-- C-11.4, s. 109: Ordinary minimum five years unless Minister recommends different term. -/
def MontrealPoliceChiefTermConditionSatisfied (ministerRecommendsDifferentTerm : Prop) (termYears : Nat) : Prop :=
  5 ≤ termYears ∨ ministerRecommendsDifferentTerm

end QuebecLaw.MontrealCharter.Provisions151To200
