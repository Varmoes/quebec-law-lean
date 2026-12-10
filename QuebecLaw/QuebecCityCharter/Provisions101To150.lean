namespace QuebecLaw.QuebecCityCharter.Provisions101To150

/-- C-11.5 s. 70.2. Recovery of all or part of misused subsidy.. -/
def cityMayClaimMisusedSubsidy
    (recipientNonProfit awardedByCityOrBoroughCouncil usedForOtherPurpose : Prop) : Prop :=
  recipientNonProfit ∧ awardedByCityOrBoroughCouncil ∧ usedForOtherPurpose

/-- C-11.5 s. 71. City by-law prevails on incompatibility.. -/
def cityBylawPrevailsOverConflictingBoroughBylaw (incompatible : Prop) : Prop :=
  incompatible

/-- C-11.5 s. 72. Special powers limited to listed fields and legal scope.. -/
def citySpecialJurisdictionApplies (listedField withinScopeOfCharterOrSection9Order : Prop) : Prop :=
  listedField ∧ withinScopeOfCharterOrSection9Order

/-- C-11.5 s. 72.0.1. Planning measure and agricultural restriction limit. -/
def planningUseDistributionMeasureComplies
    (coveredZoningOrSubdivisionBylaw statutoryPlanningPurpose
      restrictsProtectedAgricultureInAgriculturalZone : Prop) : Prop :=
  coveredZoningOrSubdivisionBylaw ∧ statutoryPlanningPurpose ∧ ¬
    restrictsProtectedAgricultureInAgriculturalZone

/-- C-11.5 s. 72.1. Referendum and ward consultation exemption for harmonization by-law.. -/
def harmonizationBylawExemptFromReferendum (cityBylawHarmonizesSection115BoroughBylaws : Prop) : Prop :=
  cityBylawHarmonizesSection115BoroughBylaws

/-- C-11.5 s. 72.2. Supplement standards apply and borough rules must be at least as restrictive.. -/
def planningSupplementConstrainsBoroughBylaws
    (planningProgramIncludesSupplement boroughBylawUnder115 : Prop) : Prop :=
  planningProgramIncludesSupplement ∧ boroughBylawUnder115

/-- C-11.5 s. 73. Limited referendum classification rule for original by-law.. -/
def citywideSeparateBylawTriggerDoesNotMakeMainBylawReferendable
    (provisionMayLeadToSeparateBylaw thatBylawNeedsWholeCityApprovalUnder1361 : Prop) : Prop :=
  provisionMayLeadToSeparateBylaw ∧ thatBylawNeedsWholeCityApprovalUnder1361

/-- C-11.5 s. 74. City assigns issuance officer to each borough.. -/
def boroughPermitOfficerAssignmentComplies
    (everyBoroughAssignedPermitAndCertificateOfficer : Prop) : Prop :=
  everyBoroughAssignedPermitAndCertificateOfficer

/-- C-11.5 s. 74.1. Public meeting trigger and separate ward-consultation duty. -/
def draftAmendmentPublicMeetingRequired
    (planningSections124Through127Apply approvedByCompetentCommitteeOrBorough : Prop) : Prop :=
  planningSections124Through127Apply ∧ approvedByCompetentCommitteeOrBorough

/-- C-11.5 s. 74.2. Two-thirds of members and specified matters and criteria. -/
def wardConsultationExclusionBylawComplies
    (votesFor councilMembers : Nat) (specifiesMattersAndCriteria : Prop) : Prop :=
  0 < councilMembers ∧ votesFor ≤ councilMembers ∧ 2 * councilMembers ≤ 3 * votesFor ∧
    specifiesMattersAndCriteria

/-- C-11.5 s. 74.3. Consultation already held under section 74.1. -/
def repeatPublicConsultationUnnecessary
    (draftBylawAdoptedFollowingApprovedAmendment compliantPublicMeetingAlreadyHeld : Prop) : Prop :=
  draftBylawAdoptedFollowingApprovedAmendment ∧ compliantPublicMeetingAlreadyHeld

/-- C-11.5 s. 74.4. Enumerated project categories. -/
def specialCityProjectBylawCategory
    (collectiveOrInstitutional majorInfrastructure qualifyingLargeEstablishment specialNeedsHousing
      qualifyingHeritage : Prop) : Prop :=
  collectiveOrInstitutional ∨ majorInfrastructure ∨ qualifyingLargeEstablishment ∨
    specialNeedsHousing ∨ qualifyingHeritage

/-- C-11.5 s. 74.5. Referendum exemption and separate public consultation carve-out for paragraph 4.. -/
def specialProjectBylawExemptFromReferendum (bylawUnder744 authorizesPara5Project : Prop) : Prop :=
  bylawUnder744 ∧ ¬ authorizesPara5Project

/-- C-11.5 s. 74.5.1. Applies local-government and council substitutions under E-20.001.. -/
def agglomerationProjectBylawAdaptationsApply
    (qualifyingProjectDecisionExercisesAgglomerationPower : Prop) : Prop :=
  qualifyingProjectDecisionExercisesAgglomerationPower

/-- C-11.5 s. 74.5.2. Excludes approval when policy meets regulation. -/
def participationPolicyDisappliesCityReferendum
    (otherwiseReferendableCityInstrument compliantParticipationPolicy : Prop) : Prop :=
  otherwiseReferendableCityInstrument ∧ compliantParticipationPolicy

/-- C-11.5 s. 74.6. Exemption for designated borough by-law cases.. -/
def cityPlanningConformityExaminationMayBeOmitted (cityBylawDesignatesCase : Prop) : Prop :=
  cityBylawDesignatesCase

/-- C-11.5 s. 74.7. Acquired-rights protection for transit-related remainder.. -/
def transitTakingRemainderAcquiredRightsProtected
    (remainderAfterQualifyingTransitAcquisition previouslyCompliedOrProtected : Prop) : Prop :=
  remainderAfterQualifyingTransitAcquisition ∧ previouslyCompliedOrProtected

/-- C-11.5 s. 75. Development objectives and borough financial support rules.. -/
def cityDevelopmentPlanContents
    (communityEconomicCulturalSocialObjectives boroughSupportRules : Prop) : Prop :=
  communityEconomicCulturalSocialObjectives ∧ boroughSupportRules

/-- C-11.5 s. 76. Extraterritorial extension of qualifying power.. -/
def residualMaterialsPowersMayApplyOutsideCity
    (powerUnderMunicipalPowersActConcernsResidualMaterials : Prop) : Prop :=
  powerUnderMunicipalPowersActConcernsResidualMaterials

/-- C-11.5 s. 78. Disposal contract subject and operator qualification.. -/
def residualMaterialsDisposalContractAuthorized
    (counterpartyOperatesDisposalSite materialOriginatesInCity : Prop) : Prop :=
  counterpartyOperatesDisposalSite ∧ materialOriginatesInCity

/-- C-11.5 s. 80. Permitted pricing bases despite C-65.01 section 28. -/
def residualMaterialsWorkPriceBasisAllowed
    (unitPrice fixedPrice costPlus otherBasisMinisterApproved : Prop) : Prop :=
  unitPrice ∨ fixedPrice ∨ costPlus ∨ otherBasisMinisterApproved

/-- C-11.5 s. 81. Award compliance and approval for other pricing. -/
def residualSiteOperationAwardComplies
    (contractingActComplied fixedOrUnitPrice priorMinisterAuthorization : Prop) : Prop :=
  contractingActComplied ∧ (fixedOrUnitPrice ∨ priorMinisterAuthorization)

/-- C-11.5 s. 82. Entry conditions for designated officers. -/
def residualMaterialsInspectionEntryAuthorized
    (chargedWithApplyingRelevantBylaws reasonableTime coveredSite inspectionPurpose : Prop) : Prop
      :=
  chargedWithApplyingRelevantBylaws ∧ reasonableTime ∧ coveredSite ∧ inspectionPurpose

/-- C-11.5 s. 83. Obstruction prohibition and separate identification duty.. -/
def residualMaterialsOfficerObstructionProhibited
    (coveredOfficerInFunctions obstructedOrMisled : Prop) : Prop :=
  coveredOfficerInFunctions ∧ obstructedOrMisled

inductive ResidualOffenceCategory where
  | obstruction
  | separationOrConditioning
  | other

/-- C-11.5 s. 84. The pair bounds the prescribed minimum and maximum respectively. -/
def residualFineCaps (category : ResidualOffenceCategory) (subsequent : Bool) : Nat × Nat :=
  let caps := match category with
    | .obstruction => (300, 500)
    | .separationOrConditioning => (100, 1000)
    | .other => (1000, 2000)
  if subsequent then (2 * caps.1, 2 * caps.2) else caps

/-- C-11.5 s. 84. Separate statutory ceilings for prescribed minimum and maximum. -/
def residualMaterialsBylawFineCeilings
    (category : ResidualOffenceCategory) (subsequent : Bool) : Nat × Nat := residualFineCaps
      category subsequent

/-- C-11.5 s. 85. Identifies authorities for parks and equipment.. -/
def parkAndEquipmentAuthorityIdentified (cityDistinguishesCityAndBoroughResponsibility : Prop) : Prop :=
  cityDistinguishesCityAndBoroughResponsibility

/-- C-11.5 s. 93. Fund establishment and annual funding floor. -/
def socialHousingFundContributionComplies
    (annualAmount baselineContribution : Nat) (fundEstablished : Prop) : Prop :=
  fundEstablished ∧ baselineContribution ≤ annualAmount

/-- C-11.5 s. 94. Road classification and management standards. -/
def roadSystemBasicGovernanceComplies
    (arterialAndBoroughRoadsIdentified minimumManagementStandardsEstablished : Prop) : Prop :=
  arterialAndBoroughRoadsIdentified ∧ minimumManagementStandardsEstablished

/-- C-11.5 s. 95. Legal purpose and authorized subjects. -/
def airQualityOrResourceBylawPurpose (airQualityOrResources objectiveWithinListedPowers : Prop) : Prop :=
  airQualityOrResources ∧ objectiveWithinListedPowers

/-- C-11.5 s. 97. Authorized subjects and approval. -/
def drinkingWaterBylawComplies (authorizedWaterSubject environmentMinisterApproved : Prop) : Prop :=
  authorizedWaterSubject ∧ environmentMinisterApproved

/-- C-11.5 s. 98. Scope of wastewater regulatory authority. -/
def wastewaterBylawSubjectAuthorized (statutorilyAuthorizedWastewaterSubject : Prop) : Prop :=
  statutorilyAuthorizedWastewaterSubject

/-- C-11.5 s. 99. Legal gate for cleanup, repairs or reimbursement. -/
def wastewaterRemediationOrderAuthorized
    (dischargerContravenesSection98Bylaw qualifyingDischarge : Prop) : Prop :=
  dischargerContravenesSection98Bylaw ∧ qualifyingDischarge

/-- C-11.5 s. 100. Legal gate for imposing conditions. -/
def wastewaterDischargeConditionsMayBeRequired
    (dischargeIntoPurificationWorks conditionAmongStatutoryOptions : Prop) : Prop :=
  dischargeIntoPurificationWorks ∧ conditionAmongStatutoryOptions

/-- C-11.5 s. 101. Cost-shifting gate for missing satisfactory results. -/
def cityMayObtainWastewaterMeasurementsAtPersonsExpense
    (requiredResultsNotProvidedToCitySatisfaction : Prop) : Prop :=
  requiredResultsNotProvidedToCitySatisfaction

/-- C-11.5 s. 102. Prevention and plan approval authority. -/
def cityMayRequireHarmfulDischargePrevention
    (substanceHarmfulToPersonsWorksOrWatercourse : Prop) : Prop :=
  substanceHarmfulToPersonsWorksOrWatercourse

/-- C-11.5 s. 103. Power, instrument and recipient restrictions.. -/
def wastewaterPowerDelegationAuthorized
    (withinSections99Through102 delegationByBylaw departmentHeadRecipient : Prop) : Prop :=
  withinSections99Through102 ∧ delegationByBylaw ∧ departmentHeadRecipient

/-- C-11.5 s. 104. Administrative Tribunal contestation and adapted Q-2 rules.. -/
def wastewaterDecisionContestableAtTribunal
    (decisionUnder99Through102 decidedByCityOrAuthorizedDelegate : Prop) : Prop :=
  decisionUnder99Through102 ∧ decidedByCityOrAuthorizedDelegate

/-- C-11.5 s. 105. Entry scope and timing. -/
def wastewaterInspectionEntryAuthorized
    (chargedWithSection98Bylaw reasonableTime premisesPossiblyContainsCoveredThingOrActivity : Prop)
      : Prop :=
  chargedWithSection98Bylaw ∧ reasonableTime ∧ premisesPossiblyContainsCoveredThingOrActivity

/-- C-11.5 s. 106. Obstruction prohibition, with separate identification and signed certificate when requested.. -/
def wastewaterOfficerObstructionProhibited
    (section105OfficerInFunctions obstructedOrMisled : Prop) : Prop :=
  section105OfficerInFunctions ∧ obstructedOrMisled

/-- C-11.5 s. 107. Penalty ceilings for first or subsequent offence. -/
def wastewaterBylawPenaltyCeilings
    (subsequent : Bool) (prescribedMinimum prescribedMaximum prisonMonths : Nat) : Prop :=
  (if subsequent then prescribedMinimum ≤ 50000 ∧ prescribedMaximum ≤ 1000000 else prescribedMinimum
    ≤ 25000 ∧ prescribedMaximum ≤ 500000) ∧ prisonMonths ≤ 18

/-- C-11.5 s. 74.1. Consult the ward council where a covered ward is concerned. -/
def draftAmendmentWardCouncilConsultationRequired
    (publicMeetingRequired concernsWardWithCouncil authorizedConsultationExclusion : Prop) :
    Prop :=
  publicMeetingRequired ∧ concernsWardWithCouncil ∧ ¬ authorizedConsultationExclusion

/-- C-11.5 s. 74.5. The ordinary planning consultation provisions do not apply here. -/
def planningConsultationSectionsDisapplied (bylawUnder744AuthorizesPara4Project : Prop) :
    Prop :=
  bylawUnder744AuthorizesPara4Project

/-- C-11.5 ss. 83 and 106. Covered officers identify themselves on request. -/
def environmentalOfficerIdentificationComplies
    (identificationRequested identified producedDepartmentHeadCertificate : Prop) : Prop :=
  identificationRequested → identified ∧ producedDepartmentHeadCertificate

end QuebecLaw.QuebecCityCharter.Provisions101To150
