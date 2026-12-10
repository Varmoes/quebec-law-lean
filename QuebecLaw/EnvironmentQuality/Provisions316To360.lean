namespace QuebecLaw.EnvironmentQuality.Provisions316To360

/-- Section 53.2. Division excludes specified gases, mine tailings and contaminated soils above regulated limits. -/
def ResidualDivisionExcluded
    (gas gasContainedInOrFromTreatmentOfResidualMaterial mineTailings contaminatedSoilOverLimit : Prop) : Prop :=
  (gas ∧ ¬ gasContainedInOrFromTreatmentOfResidualMaterial) ∨ mineTailings ∨ contaminatedSoilOverLimit

/-- Section 53.3. Classifies core statutory objectives. -/
def ResidualManagementObjectIdentified
    (sourceReduction recoveryOrReclamation reducedEliminationOrSafeElimination : Prop) : Prop :=
  sourceReduction ∨ recoveryOrReclamation ∨ reducedEliminationOrSafeElimination

/-- Section 53.4. Minister must propose a residual materials policy. -/
def ResidualPolicyProposalDutySatisfied
    (ministerProposedPolicyToGovernment : Prop) : Prop :=
  ministerProposedPolicyToGovernment

/-- Section 53.4.1. Source reduction, treatment precedence and justified life-cycle waiver. -/
def ResidualTreatmentPrecedenceSatisfied
    (sourceReductionPrioritized hierarchyObserved justifiedLifeCycleWaiver : Prop) : Prop :=
  sourceReductionPrioritized ∧ (hierarchyObserved ∨ justifiedLifeCycleWaiver)

/-- Section 53.5. Municipal residual-management duties must align with policy. -/
def MunicipalResidualDutiesPolicyConsistent
    (authorizedMunicipalEntity actingOnResidualManagement performsDutiesConsistentlyWithPolicy : Prop) : Prop :=
  authorizedMunicipalEntity ∧ actingOnResidualManagement → performsDutiesConsistentlyWithPolicy

/-- Section 53.5.1. Minister may enlist Société to assist responsibilities. -/
def MinisterMayMandateRecyclingSociete
    (mandateAssistsMinisterialResponsibilities : Prop) : Prop :=
  mandateAssistsMinisterialResponsibilities

/-- Section 53.6. Subdivision exclusion for nondomestic hazardous material and regulated biomedical waste. -/
def MunicipalPlanningSubdivisionExcluded
    (hazardousMaterial domesticOrigin biomedicalWasteRegulatedUnder70 : Prop) : Prop :=
  (hazardousMaterial ∧ ¬ domesticOrigin) ∨ biomedicalWasteRegulatedUnder70

/-- Section 53.7. Regional municipality must establish and maintain in-force plan. -/
def RegionalPlanDutySatisfied
    (regionalMunicipality planEstablishedAndMaintainedInForce : Prop) : Prop :=
  regionalMunicipality → planEstablishedAndMaintainedInForce

/-- Section 53.8. Preparation of draft may be delegated to eligible municipal body. -/
def DraftResidualPlanDelegationAvailable
    (regionalMunicipality eligibleIntermunicipalBody preparationOfRequiredDraft : Prop) : Prop :=
  regionalMunicipality ∧ eligibleIntermunicipalBody ∧ preparationOfRequiredDraft

/-- Section 53.9. Territorial and municipal contents required in plan. -/
def ManagementPlanTerritorialContentsSatisfied
    (territoryDescribed localMunicipalitiesIdentified applicableIntermunicipalAgreementsIdentified : Prop) : Prop :=
  territoryDescribed ∧ localMunicipalitiesIdentified ∧ applicableIntermunicipalAgreementsIdentified

/-- Section 53.10. Account for other relevant regional municipalities’ elimination capacity needs. -/
def NeighbourEliminationNeedsConsidered
    (draftingPlan neighbouringOrServedMunicipalitiesNeedsAccountedFor : Prop) : Prop :=
  draftingPlan → neighbouringOrServedMunicipalitiesNeedsAccountedFor

/-- Section 53.11. Council resolution adopts draft and sets consultation submission time. -/
def DraftPlanAdoptionSatisfied
    (adoptedByCouncilResolution consultationDeadlineSpecified : Prop) : Prop :=
  adoptedByCouncilResolution ∧ consultationDeadlineSpecified

/-- Section 53.13. Consultation procedure and territorial public meeting minimum. -/
def PublicConsultationProcedureSatisfied
    (procedureDeveloped atLeastOnePublicMeetingInCoveredTerritory : Prop) : Prop :=
  procedureDeveloped ∧ atLeastOnePublicMeetingInCoveredTerritory

/-- Section 53.14. At least forty-five days’ publication lead time. -/
def PublicPlanNoticeTimely
    (summaryAndMeetingNoticePublished publicationMethodAuthorized : Prop) (daysBeforeMeeting : Nat) : Prop :=
  summaryAndMeetingNoticePublished ∧ publicationMethodAuthorized ∧ 45 ≤ daysBeforeMeeting

/-- Section 53.15. Explain draft and hear participants who wish to be heard. -/
def PublicPlanMeetingDutySatisfied
    (necessaryExplanationsProvided allWishingToBeHeardHeard : Prop) : Prop :=
  necessaryExplanationsProvided ∧ allWishingToBeHeardHeard

/-- Section 53.16. Post-consultation draft transmittal to statutory recipients. -/
def ConsultedPlanTransmissionSatisfied
    (publicConsultationConcluded draftSentToSociete andToApplicableRegionalMunicipalities : Prop) : Prop :=
  publicConsultationConcluded → draftSentToSociete ∧ andToApplicableRegionalMunicipalities

/-- Section 53.17. Deemed compliance after opinion deadline expires. -/
def InitialDraftDeemedCompliant
    (societeGaveOpinion : Prop) (daysSinceReceipt : Nat) : Prop :=
  ¬ societeGaveOpinion ∧ 120 ≤ daysSinceReceipt

/-- Section 53.20. Non-compliance notice grounds tied to policy or a restriction threatening public health or safety. -/
def DraftNoncomplianceNoticeTriggered
    (societeFindsPlanPolicyNoncompliant societeFindsCoveredOutsideWasteRestrictionLikelyCompromisesHealthOrSafety : Prop) : Prop :=
  societeFindsPlanPolicyNoncompliant ∨ societeFindsCoveredOutsideWasteRestrictionLikelyCompromisesHealthOrSafety

/-- Section 53.20.1. Council must replace draft under notice deadline or extension. -/
def ReplacementDraftDutySatisfied
    (noncomplianceNotice issuedNewDraftWithinSpecifiedOrExtendedTime newDraftAddressesRequestedChanges : Prop) : Prop :=
  noncomplianceNotice → issuedNewDraftWithinSpecifiedOrExtendedTime ∧ newDraftAddressesRequestedChanges

/-- Section 53.20.2. Deemed compliance after sixty-day amended plan decision deadline. -/
def AmendedDraftDeemedCompliant
    (societeDecidedOnAmendments : Prop) (daysSinceReceipt : Nat) : Prop :=
  ¬ societeDecidedOnAmendments ∧ 60 ≤ daysSinceReceipt

/-- Section 53.20.3. Effective on by-law adoption or specified later date. -/
def ManagementPlanEffectiveDateSatisfied
    (adoption effective : Nat) (specifiedLaterDate : Option Nat) : Prop :=
  effective = specifiedLaterDate.getD adoption ∧ adoption ≤ effective

/-- Section 53.21. Discretionary intervention in place of regional municipality after recommendation. -/
def MinisterialPlanSubstitutionAvailable
    (societeRecommended statutoryPolicyOrPreventionObjective : Prop) : Prop :=
  societeRecommended ∧ statutoryPolicyOrPreventionObjective

/-- Section 53.23. Council may amend plan at any time. -/
def RegionalCouncilMayAmendPlan
    (regionalCouncilActingOnManagementPlan : Prop) : Prop :=
  regionalCouncilActingOnManagementPlan

/-- Section 53.23.1. Revision period starts at fifth anniversary or authorized earlier date. -/
def RevisionStartSatisfied
    (atFifthAnniversary earlierStartSetByCouncilResolution : Prop) : Prop :=
  atFifthAnniversary ∨ earlierStartSetByCouncilResolution

/-- Section 53.23.2. Sections 53.7–53.21 apply with necessary modifications. -/
def AdaptedPlanProceduresApply
    (managementPlanAmendment managementPlanRevision : Prop) : Prop :=
  managementPlanAmendment ∨ managementPlanRevision

/-- Section 53.24. Binding effect limited by regulatory assignment of plan responsibility. -/
def LocalMunicipalityBoundByPlanResponsibility
    (planInForce municipalityInCoveredTerritory responsibilityAssignedToOtherByRegulation : Prop) : Prop :=
  planInForce ∧ municipalityInCoveredTerritory ∧ ¬ responsibilityAssignedToOtherByRegulation

/-- Section 53.25. By-law power triggered by effective plan or amendment containing qualifying limitation. -/
def RegionalWasteRestrictionBylawAvailable
    (planOrAmendmentInForce containsCoveredRestrictionOrProhibition : Prop) : Prop :=
  planOrAmendmentInForce ∧ containsCoveredRestrictionOrProhibition

/-- Section 53.26. Information request power for plan development or revision. -/
def MunicipalityMayRequirePlanInformation
    (requestedForEstablishingOrRevisingPlan recipientWithinStatutoryClass : Prop) : Prop :=
  requestedForEstablishingOrRevisingPlan ∧ recipientWithinStatutoryClass

/-- Section 53.27. Authorization powers must account for plan in covered facility decisions. -/
def FacilityAuthorizationMustConsiderManagementPlan
    (coveredFacilityEstablishmentExtensionOrAlteration : Prop) : Prop :=
  coveredFacilityEstablishmentExtensionOrAlteration

/-- Section 53.28. Power to prescribe conditions and prohibitions for designated product activities. -/
def RegulatoryProductConditionsAvailable
    (designatedProduct prescribedManufactureOrSupplyActivity : Prop) : Prop :=
  designatedProduct ∧ prescribedManufactureOrSupplyActivity

/-- Section 53.29. Commercial supply prohibited for regulated noncompliant or banned products. -/
def CommercialSupplyProhibited
    (commercialSupplyOfCoveredProduct designatedProductFailsStandards otherwiseProhibitedUnderRegulation : Prop) : Prop :=
  commercialSupplyOfCoveredProduct ∧ (designatedProductFailsStandards ∨ otherwiseProhibitedUnderRegulation)

/-- Section 53.29.1. Government may prescribe prevention and recovery measures. -/
def ResidualPreventionMeasureRulemakingAvailable
    (measureLimitsProductionAndEnsuresRecoveryAndReclamation : Prop) : Prop :=
  measureLimitsProductionAndEnsuresRecoveryAndReclamation

/-- Section 53.30. General territorial recovery and reclamation regulation power. -/
def RecoveryAndReclamationRulemakingAvailable
    (recoveryOrReclamationOfResidualMaterials allOrPartOfQuebec : Prop) : Prop :=
  recoveryOrReclamationOfResidualMaterials ∧ allOrPartOfQuebec

/-- Section 53.30.1. Additional scope for required selective collection system. -/
def SelectiveCollectionAdditionalRegulationAvailable
    (measureUnder53Point30 coveredSelectiveCollectionRequirement : Prop) : Prop :=
  measureUnder53Point30 ∧ coveredSelectiveCollectionRequirement

/-- Section 53.30.2. Additional scope for required deposit system. -/
def DepositSystemAdditionalRegulationAvailable
    (measureUnder53Point30 coveredDepositSystemRequirement : Prop) : Prop :=
  measureUnder53Point30 ∧ coveredDepositSystemRequirement

/-- Section 53.30.2.1. Special rulemaking for mandatory residual materials programs or measures. -/
def MaterialsProgramAdditionalRegulationAvailable
    (measureUnder53Point30 mandatoryReductionRecoveryOrReclamationProgram : Prop) : Prop :=
  measureUnder53Point30 ∧ mandatoryReductionRecoveryOrReclamationProgram

/-- Section 53.30.3. Allocation of responsibility for developing, implementing and financing statutory systems. -/
def ProgramResponsibilityRulemakingAvailable
    (regulationUnder53Point30 applicableSupplementaryScopeSatisfied : Prop) : Prop :=
  regulationUnder53Point30 ∧ applicableSupplementaryScopeSatisfied

/-- Section 53.30.4. Incompatible regulatory provisions displaced only to extent community complies. -/
def CommunityAgreementRegulatoryExemptionApplies
    (communityPartyToApplicableAgreement incompatibleRegulatoryProvision communityCompliesWithAgreement : Prop) : Prop :=
  communityPartyToApplicableAgreement ∧ incompatibleRegulatoryProvision ∧ communityCompliesWithAgreement

/-- Section 53.31. Duty to provide covered data on terms and to competent recipient. -/
def ResidualInformationRequestSatisfied
    (statutorilyCoveredInformationRequested compliesWithMinisterialConditions furnishedToApplicableRecipient : Prop) : Prop :=
  statutorilyCoveredInformationRequested → compliesWithMinisterialConditions ∧ furnishedToApplicableRecipient

/-- Section 53.31.0.1. Three-percent cap on indemnity. -/
def SocieteIndemnityWithinCap
    (indemnity annualDevelopmentAndImplementationCosts : Nat) : Prop :=
  100 * indemnity ≤ 3 * annualDevelopmentAndImplementationCosts

/-- Section 53.31.0.2. Municipal initiative prohibited where system reserved to assigned persons. -/
def MunicipalSelectiveCollectionInitiativeProhibited
    (municipalityOrGroup ownInitiativeDevelopmentOrImplementation systemConferredOnOthersByRegulation : Prop) : Prop :=
  municipalityOrGroup ∧ ownInitiativeDevelopmentOrImplementation ∧ systemConferredOnOthersByRegulation

end QuebecLaw.EnvironmentQuality.Provisions316To360
