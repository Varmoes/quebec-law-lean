namespace QuebecLaw.PublicInfrastructure.Provisions001To060


/-- Section 1. Act governs public infrastructure planning and management. -/
def governanceScope
    (infrastructureInvestmentPlanning infrastructureManagement : Prop) : Prop :=
  infrastructureInvestmentPlanning ∨ infrastructureManagement

/-- Section 2. Core purposes of investment planning in statute. -/
def infrastructureGovernanceObjectives
    (longTermVision rigorousTransparentPlanning improvedManagement : Prop) : Prop :=
  longTermVision ∧ rigorousTransparentPlanning ∧ improvedManagement

/-- Section 3. Models item 4 of the first paragraph: majority appointments and at least half expenditure from Consolidated Revenue Fund. Item 7 is repealed. -/
def fundedAppointedBodyClass
    (majorityGovernmentOrMinisterAppointed : Prop) (fundCosts totalCosts : Nat) : Prop :=
  majorityGovernmentOrMinisterAppointed ∧ 0 < totalCosts ∧ totalCosts ≤ 2 * fundCosts

/-- Section 4. Government may exempt qualifying body wholly/partly following recommendation. -/
def governmentExemptionGate
    (bodyUnderSection3 conseilDuTresorRecommends governmentExempts : Prop) : Prop :=
  bodyUnderSection3 ∧ conseilDuTresorRecommends ∧ governmentExempts

/-- Section 5. Assembly subject only to extent determined by statute. -/
def nationalAssemblyCoverage
    (actSpecificallyDeterminesCoverage : Prop) : Prop :=
  actSpecificallyDeterminesCoverage

/-- Section 6. Treasury Board annually proposes a ten-year plan. -/
def annualQuebecInfrastructurePlanGate
    (proposedAnnually byConseilDuTresor toGovernment : Prop) (years : Nat) : Prop :=
  proposedAnnually ∧ byConseilDuTresor ∧ toGovernment ∧ years = 10

/-- Section 7. Plan allocates amounts within Government investment limits for statutory types. -/
def infrastructurePlanAllocationCeiling
    (withinGovernmentInvestmentLimit applicableAllocationCategory : Prop) : Prop :=
  withinGovernmentInvestmentLimit ∧ applicableAllocationCategory

/-- Section 8. Core and qualifying similar investment within definition. -/
def publicInfrastructureInvestmentDefinition
    (coveredInvestmentPurpose belongsToPublicBodyOrUsedForStatePublicServices similarInvestmentNotExcluded : Prop) : Prop :=
  (coveredInvestmentPurpose ∧ belongsToPublicBodyOrUsedForStatePublicServices) ∨ similarInvestmentNotExcluded

/-- Section 9. Plan attaches to estimates tabled under Public Administration Act. -/
def planTabledWithBudgetEstimates
    (planAttached estimatesTabledUnderA6_01 : Prop) : Prop :=
  planAttached ∧ estimatesTabledUnderA6_01

/-- Section 10. Designated body keeps inventory complete and current where assigned. -/
def infrastructureInventoryMeasureDuty
    (bodyDesignated inventoryMeasureAssigned completeInventoryKeptCurrent : Prop) : Prop :=
  (bodyDesignated ∧ inventoryMeasureAssigned) → completeInventoryKeptCurrent

/-- Section 11. Minister submits annual plan to Treasury Board Chair by fixed date, covering department and supervised public bodies. -/
def annualMinisterialPlanSubmission
    (ministerDrawsUp coversDepartmentAndResponsibleBodies submittedToChair byPrescribedDate : Prop) : Prop :=
  ministerDrawsUp ∧ coversDepartmentAndResponsibleBodies ∧ submittedToChair ∧ byPrescribedDate

/-- Section 12. Annual plan includes anticipated effects on objectives, policies and expenditures. -/
def annualPlanImpactContent
    (anticipatedInvestmentImpact addressesObjectivesPoliciesAndGovernmentExpenditures : Prop) : Prop :=
  anticipatedInvestmentImpact ∧ addressesObjectivesPoliciesAndGovernmentExpenditures

/-- Section 13. Chair tables and posts plans no later than one month after infrastructure plan tabling. -/
def annualPlansTabledAndPosted
    (tabledNationalAssembly postedTreasuryBoardWebsite : Prop) (monthsAfterInfrastructurePlanTabling : Nat) : Prop :=
  tabledNationalAssembly ∧ postedTreasuryBoardWebsite ∧ monthsAfterInfrastructurePlanTabling ≤ 1

/-- Section 14. Project managers follow Treasury Board measures on assessment, approval, documents and closure. -/
def publicProjectManagementMeasureDuty
    (publicBody coveredProject compliesWithTreasuryBoardMeasures : Prop) : Prop :=
  (publicBody ∧ coveredProject) → compliesWithTreasuryBoardMeasures

/-- Section 15. Core project definition for work affecting qualifying immovable or civil structure. -/
def publicInfrastructureProjectCoreDefinition
    (coveredPurpose immovableOrCivilEngineeringStructure publicOwnershipOrStateService : Prop) : Prop :=
  coveredPurpose ∧ immovableOrCivilEngineeringStructure ∧ publicOwnershipOrStateService

/-- Section 16. Initial major project inclusion requires Government; subsequent inclusion may be authorized by Government or Treasury Board. -/
def majorProjectPlanInclusionGate
    (initialInclusion : Bool) (governmentAuthorizes treasuryBoardAuthorizes withinManagementMeasures : Prop) : Prop :=
  withinManagementMeasures ∧ (if initialInclusion then governmentAuthorizes else governmentAuthorizes ∨ treasuryBoardAuthorizes)

/-- Section 17. Role appointed from staff when requested for a centralized governance team. -/
def centralGovernanceCoordinatorDesignation
    (treasuryBoardRequests appointedFromStaff coordinatesCentralGovernanceTeam : Prop) : Prop :=
  treasuryBoardRequests → appointedFromStaff ∧ coordinatesCentralGovernanceTeam

/-- Section 18. Treasury Board can issue directive on planning and management within assigned powers. -/
def treasuryBoardInfrastructureDirectiveScope
    (withinPowersInvestmentPlanningOrManagement concernsPublicBodyOrClass : Prop) : Prop :=
  withinPowersInvestmentPlanningOrManagement ∧ concernsPublicBodyOrClass

/-- Section 19. Chair may audit public body compliance with infrastructure planning/management rules. -/
def infrastructurePlanningAuditGate
    (chairConsidersAdvisable publicBodyComplianceAudit : Prop) : Prop :=
  chairConsidersAdvisable ∧ publicBodyComplianceAudit

/-- Section 20. Audited public body supplies information considered necessary when requested. -/
def auditDocumentAvailabilityDuty
    (authorizedAuditRequest informationConsideredNecessary sentOrMadeAvailable : Prop) : Prop :=
  (authorizedAuditRequest ∧ informationConsideredNecessary) → sentOrMadeAvailable

/-- Section 21. Treasury Board can require measures after Chair recommendations. -/
def correctiveMeasuresAfterAuditGate
    (treasuryBoardRequires publicBodyTakesCorrectiveAndFollowupMeasures : Prop) : Prop :=
  treasuryBoardRequires → publicBodyTakesCorrectiveAndFollowupMeasures

/-- Section 21.1. G-1.03 information resource planning/management provisions apply in place of specified provisions. -/
def informationResourcesRegimeSubstitution
    (investmentConcernsInformationResources : Prop) : Prop :=
  investmentConcernsInformationResources

/-- Section 22. Two predecessor entities merge and continue as Société on November 13, 2013. -/
def mergerContinuationDate
    (date : Nat) : Prop :=
  date = 20131113

/-- Section 23. State mandatary Société binds only itself acting in own name. -/
def societeOwnNameActBindsItself
    (actsInOwnName : Prop) : Prop :=
  actsInOwnName

/-- Section 24. Head office in Québec City by Société determination and published designation/change. -/
def societeHeadOfficeCompliance
    (locationInQuebecCity determinedBySociete gazetteNoticePublished : Prop) : Prop :=
  locationInQuebecCity ∧ determinedBySociete ∧ gazetteNoticePublished

/-- Section 25. Core project support and immovable needs management mission. -/
def societeMissionCore
    (projectManagementSupport immovableAssetDevelopmentMaintenanceAndManagement : Prop) : Prop :=
  projectManagementSupport ∧ immovableAssetDevelopmentMaintenanceAndManagement

/-- Section 26. Three support functions for public infrastructure management. -/
def publicBodyProjectSupportService
    (expertProjectManagement adviceOrServices helpsPrepareApprovalDocuments : Prop) : Prop :=
  expertProjectManagement ∨ adviceOrServices ∨ helpsPrepareApprovalDocuments

/-- Section 27. Société may acquire qualifying immovable or real right for asset mission, subject to health-provider rules. -/
def societeMayAcquireRealProperty
    (assetManagementPurpose subjectToSection28 acquisitionByAgreementOrExpropriation : Prop) : Prop :=
  assetManagementPurpose ∧ subjectToSection28 ∧ acquisitionByAgreementOrExpropriation

/-- Section 28. Société objectives include owning provider property and financing qualifying projects/operations. -/
def healthProviderAssetSupportScope
    (healthOrSocialServicesProvider : Prop) (ownsProviderProperty givesSupportForCoveredActivities : Prop) : Prop :=
  healthOrSocialServicesProvider ∧ (ownsProviderProperty ∨ givesSupportForCoveredActivities)

/-- Section 29. Additional advisory role concerning public infrastructure. Subparagraph 2 is repealed. -/
def societeAdditionalAdvisoryFunction
    (advisesGovernment publicInfrastructureMatter : Prop) : Prop :=
  advisesGovernment ∧ publicInfrastructureMatter

/-- Section 30. Designated bodies deal exclusively with Société for covered asset services absent exclusion. -/
def exclusiveSocieteServiceRequirement
    (publicBodyGovernmentDesignated coveredPropertyRequirement excludedActivity : Prop) : Prop :=
  publicBodyGovernmentDesignated ∧ coveredPropertyRequirement ∧ ¬ excludedActivity

/-- Section 31. Ordinary Société control of nontransport major projects, subject to retained control and separate Mobilité Infra Québec route. -/
def ordinaryProjectControlBySociete
    (majorProject publicBodyOtherThanHealthProvider transportInfrastructure authorizedRetention transferredToMobiliteInfraQuebec : Prop) : Prop :=
  majorProject ∧ publicBodyOtherThanHealthProvider ∧ ¬ transportInfrastructure ∧ ¬ authorizedRetention ∧ ¬ transferredToMobiliteInfraQuebec

/-- Section 31.1. Mobilité Infra Québec manages and controls entrusted transport projects. -/
def mobiliteInfraQuebecProjectControl
    (transportInfrastructure plannedOrDeliveredByMobiliteUnderMandate : Prop) : Prop :=
  transportInfrastructure ∧ plannedOrDeliveredByMobiliteUnderMandate

/-- Section 32. Eligible public body may collaborate voluntarily on non-major project. -/
def optionalSocieteCollaborationGate
    (nonHealthPublicBody noSection30Requirement nonMajorProject : Prop) : Prop :=
  nonHealthPublicBody ∧ noSection30Requirement ∧ nonMajorProject

/-- Section 33. Specified bodies’ collaboration request must originate with responsible minister. -/
def ministerOriginOfCollaborationRequest
    (specifiedEducationOrTransportBody coveredCollaborationRequest originatedFromResponsibleMinister : Prop) : Prop :=
  (specifiedEducationOrTransportBody ∧ coveredCollaborationRequest) → originatedFromResponsibleMinister

/-- Section 34. Collaborating public body retains control unless agreement or express decision transfers to Société. -/
def collaboratingPublicBodyRetainsControl
    (collaborationUnder31Or32 agreementOrTreasuryBoardDecisionTransfers : Prop) : Prop :=
  collaborationUnder31Or32 ∧ ¬ agreementOrTreasuryBoardDecisionTransfers

/-- Section 34.1. Activities for covered educational body governed by management agreement with appropriate minister. -/
def educationManagementAgreementDuty
    (coveredEducationBody coveredSocieteActivities agreementWithAppropriateMinister : Prop) : Prop :=
  (coveredEducationBody ∧ coveredSocieteActivities) → agreementWithAppropriateMinister

/-- Section 35. Covered municipal body can work with Société for project operations. -/
def municipalProjectCollaborationGate
    (a2_1MunicipalBody planningPublicInfrastructureProject : Prop) : Prop :=
  a2_1MunicipalBody ∧ planningPublicInfrastructureProject

/-- Section 36. Société manages qualifying authorized health infrastructure absent provider retention. -/
def societeControlsCoveredHealthProject
    (coveredProvider coveredStatutoryProject requiresSpecifiedAuthorization authorizedProviderRetention : Prop) : Prop :=
  coveredProvider ∧ coveredStatutoryProject ∧ requiresSpecifiedAuthorization ∧ ¬ authorizedProviderRetention

/-- Section 37. Management agreement must specify health and social service provider responsibilities. -/
def healthSectorManagementAgreementDuty
    (societeAndHealthMinisterAgreement specifiesProviderResponsibilities : Prop) : Prop :=
  societeAndHealthMinisterAgreement ∧ specifiesProviderResponsibilities

/-- Section 38. Société follows management agreement and relevant health minister orientations. -/
def healthSectorComplianceGate
    (societeActivitiesForHealthProvider compliesWithAgreement followsMinisterOrientations : Prop) : Prop :=
  societeActivitiesForHealthProvider → compliesWithAgreement ∧ followsMinisterOrientations

/-- Section 39. Rent generally based on actual Société costs. -/
def healthProviderRentBasedOnActualCost
    (leasedSocieteImmovable lesseeIsHealthProvider rentReflectsActualCosts : Prop) : Prop :=
  (leasedSocieteImmovable ∧ lesseeIsHealthProvider) → rentReflectsActualCosts

/-- Section 40. D-15.1 duties not payable on covered transfer or resumption of health property. -/
def healthTransferDutyRelief
    (transferOrResumptionOfOwnership authorizedUnderSection40 : Prop) : Prop :=
  transferOrResumptionOfOwnership ∧ authorizedUnderSection40

/-- Section 41. Public body exclusively uses Société for acquisition/disposal of nontransport immovable. -/
def mandatorySocieteImmovableService
    (publicBody acquisitionOrDisposal transportRelated : Prop) : Prop :=
  publicBody ∧ acquisitionOrDisposal ∧ ¬ transportRelated

/-- Section 42. Société may provide optional rental space to specified bodies and officeholders. -/
def optionalSocieteRentalSpace
    (bodyNotObligedUnder30 nationalAssembly assemblyAppointee : Prop) : Prop :=
  bodyNotObligedUnder30 ∨ nationalAssembly ∨ assemblyAppointee

/-- Section 43. Eligible public body may transfer project immovable on agreed terms. -/
def publicBodyImmovableTransferGate
    (firstParagraphSection3Body excludedHealthEntity plansPublicInfrastructureProject agreedTransferTerms : Prop) : Prop :=
  firstParagraphSection3Body ∧ ¬ excludedHealthEntity ∧ plansPublicInfrastructureProject ∧ agreedTransferTerms

/-- Section 43.1. Société may acquire for public body when managing project or providing construction services. -/
def acquisitionOnBehalfOfPublicBodyGate
    (necessaryImmovable publicBodyProject managesAndControls providesConstructionServices agreementOrExpropriation : Prop) : Prop :=
  necessaryImmovable ∧ publicBodyProject ∧ (managesAndControls ∨ providesConstructionServices) ∧ agreementOrExpropriation

/-- Section 43.2. Consideration for qualifying reserve land transfer equals three cost components; transfer duties excluded. -/
def landReserveTransferConsideration
    (acquisitionCost maintenanceCost detentionCost consideration : Nat) : Prop :=
  consideration = acquisitionCost + maintenanceCost + detentionCost

/-- Section 43.3. Société may set conditions or obligations for qualified space/services offering. -/
def spaceServiceConditionsGate
    (societeOffer spaceOrServiceForPublicBodies : Prop) : Prop :=
  societeOffer ∧ spaceOrServiceForPublicBodies

/-- Section 44. Government can transfer assets and liabilities between public bodies on Chair recommendation and terms. -/
def governmentImmovableTransferGate
    (chairRecommends governmentTransfers betweenPublicBodies governmentTermsMet : Prop) : Prop :=
  chairRecommends ∧ governmentTransfers ∧ betweenPublicBodies ∧ governmentTermsMet

/-- Section 45. Treasury Board may set oversight and monitoring mechanisms for project management. -/
def projectMonitoringMechanismGate
    (treasuryBoardEstablishes publicBodyInfrastructureManagement : Prop) : Prop :=
  treasuryBoardEstablishes ∧ publicBodyInfrastructureManagement

/-- Section 46. Treasury Board may entrust management mandate for included project and Société may require necessary records. -/
def societePlanMandateGate
    (treasuryBoardEntrusts projectInQuebecInfrastructurePlan concernsProjectManagement : Prop) : Prop :=
  treasuryBoardEntrusts ∧ projectInQuebecInfrastructurePlan ∧ concernsProjectManagement

/-- Section 46.1. Government can entrust surplus asset repurposing on Treasury Board recommendation. -/
def societeSurplusRepurposingMandateGate
    (governmentEntrusts treasuryBoardRecommends surplusImmovableSpace : Prop) : Prop :=
  governmentEntrusts ∧ treasuryBoardRecommends ∧ surplusImmovableSpace

/-- Section 47. Société advises Chair on submitted questions. -/
def societeAdvisesTreasuryBoardChair
    (chairSubmitsQuestion : Prop) : Prop :=
  chairSubmitsQuestion

/-- Section 48. Société may conclude qualifying external agreements subject to legislation. -/
def externalAgreementGate
    (coveredNonQuebecGovernmentOrInternationalCounterparty compliesWithApplicableLegislation : Prop) : Prop :=
  coveredNonQuebecGovernmentOrInternationalCounterparty ∧ compliesWithApplicableLegislation

/-- Section 49. Alternative share, general-partner and director-control routes; Government authorization needed for useful acquisition/establishment. -/
def societeSubsidiaryControlCriteria
    (votingRightsOrPartnershipSharesBasisPoints : Nat) (generalPartner majorityDirectorsElectable : Prop) : Prop :=
  5000 < votingRightsOrPartnershipSharesBasisPoints ∨ generalPartner ∨ majorityDirectorsElectable

/-- Section 50. Wholly owned subsidiary treated as State mandatary with adapted statutory provisions. -/
def whollyOwnedSubsidiaryStatutoryGate
    (allSharesHeldDirectlyOrIndirectlyBySociete : Prop) : Prop :=
  allSharesHeldDirectlyOrIndirectlyBySociete

/-- Section 51. Loan exceeding total outstanding cap needs Government authorization. -/
def highOutstandingDebtAuthorizationTrigger
    (transactionBetweenSocieteAndSubsidiariesOrAmongSubsidiaries : Prop)
    (outstandingAfterLoan governmentLimit : Nat) : Prop :=
  ¬ transactionBetweenSocieteAndSubsidiariesOrAmongSubsidiaries ∧
    governmentLimit < outstandingAfterLoan

/-- Section 52. Binding Treasury Board directive tabled within 15 days of adoption or resumption. -/
def bindingDirectiveTablingDeadline
    (directiveIssuedUnder52 : Prop) (daysSinceAdoptionOrResumption : Nat) : Prop :=
  directiveIssuedUnder52 ∧ daysSinceAdoptionOrResumption ≤ 15

/-- Section 53. D-15.1 duties absent for covered State-domain transfer to Société. -/
def statePropertyTransferTaxRelief
    (stateDomainProperty governmentTransferToSocieteUnder53 : Prop) : Prop :=
  stateDomainProperty ∧ governmentTransferToSocieteUnder53


end QuebecLaw.PublicInfrastructure.Provisions001To060
