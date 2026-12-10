namespace QuebecLaw.HistoricalForestAct.Provisions211To280

/-- Historical applicability of this archived text must be independently verified. -/
structure HistoricalContext where
  applicableVersionVerified : Prop

/-- F-4.1, s. 87. Annual permits deemed continuation of the first for registration. -/
def managementPermitRegistrationContinuity (historical : HistoricalContext) (sameAgreementHolder sameManagementUnit issuedInEachFollowingYear : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (sameAgreementHolder ∧ sameManagementUnit ∧ issuedInEachFollowingYear)

/-- F-4.1, s. 92.0.1. Ordinary same-unit carry-forward of unharvested allocation. -/
def ordinaryUnusedAllocationCarryForwardGate (historical : HistoricalContext) (unharvestedAllocation beforeEndOfPlanPeriod currentYearReduction : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (unharvestedAllocation ∧ beforeEndOfPlanPeriod ∧ ¬ currentYearReduction)

/-- F-4.1, s. 92.0.1.1. Ten percent annual cap on advance volumes. -/
def advanceHarvestAnnualVolumeWithinCap (historical : HistoricalContext) (allocated additional : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (100 * additional ≤ 10 * allocated)

/-- F-4.1, s. 92.0.2. Ministerial authority for otherwise unallocated timber in specified annual-plan circumstances. -/
def unallocatedTimberAuthorizationScope (historical : HistoricalContext) (necessaryForAnnualPlanActivities notAllocatedInUnit recipientHoldsPlantOperatingPermit : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (necessaryForAnnualPlanActivities ∧ notAllocatedInUnit ∧ recipientHoldsPlantOperatingPermit)

/-- F-4.1, s. 92.0.3. Accreditation branch for volume released by renunciation. -/
def renouncedVolumeAccreditationAvailable (historical : HistoricalContext) (ministerConsidersExpedient plantOperatingPermitHolder agreementHolderRenouncedEligibleVolume : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (ministerConsidersExpedient ∧ plantOperatingPermitHolder ∧ agreementHolderRenouncedEligibleVolume)

/-- F-4.1, s. 92.0.3.1. Accreditation branch for volume arising from cancelled agreement. -/
def cancelledAgreementAccreditationAvailable (historical : HistoricalContext) (beforePlanPeriodExpires ministerConsidersExpedient plantOperatingPermitHolder cancellationMakesVolumeAvailable : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (beforePlanPeriodExpires ∧ ministerConsidersExpedient ∧ plantOperatingPermitHolder ∧ cancellationMakesVolumeAvailable)

/-- F-4.1, s. 92.0.3.2. Accreditation based on qualifying stand condition. -/
def standConditionAccreditationAvailable (historical : HistoricalContext) (ministerConsidersExpedient plantOperatingPermitHolder degradedOrDisasterProneStand : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (ministerConsidersExpedient ∧ plantOperatingPermitHolder ∧ degradedOrDisasterProneStand)

/-- F-4.1, s. 92.0.4. Accreditation specifies species volumes and processing plant. -/
def accreditationCoreContentsSatisfied (historical : HistoricalContext) (volumeSpecifiedBySpeciesOrGroup processingPlantSpecified : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (volumeSpecifiedBySpeciesOrGroup ∧ processingPlantSpecified)

/-- F-4.1, s. 92.0.5. Plan must integrate accredited-volume activities. -/
def annualPlanIntegrationRequired (historical : HistoricalContext) (accreditedVolumeForUnit relatedActivity : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (accreditedVolumeForUnit ∧ relatedActivity)

/-- F-4.1, s. 92.0.6. Accredited and agreement holders submit modifications at Minister’s request. -/
def approvedPlanModificationSubmissionRequired (historical : HistoricalContext) (alreadyApprovedWhenAccredited ministerRequestedModifications : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (alreadyApprovedWhenAccredited ∧ ministerRequestedModifications)

/-- F-4.1, s. 92.0.7. Special permit issued after approval unless section 86 permit amendment route applies. -/
def specialPermitIssuanceBranch (historical : HistoricalContext) (accredited planOrModificationApproved holdsUnitSupplyAndManagementAgreement : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (accredited ∧ planOrModificationApproved ∧ ¬ holdsUnitSupplyAndManagementAgreement)

/-- F-4.1, s. 92.0.8. Special permit must state species-group volumes and plant. -/
def specialPermitMandatoryContentsSatisfied (historical : HistoricalContext) (speciesOrGroupVolumesSpecified processingPlantSpecified : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (speciesOrGroupVolumesSpecified ∧ processingPlantSpecified)

/-- F-4.1, s. 92.0.9. Designated agreement holder performs work at special permit holder’s expense. -/
def designatedHolderWorkAtPermitHolderExpense (historical : HistoricalContext) (agreementHolderDesignatedInPlan : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (agreementHolderDesignatedInPlan)

/-- F-4.1, s. 92.0.10. Special permit holder treated as agreement holder for reporting. -/
def specialPermitDeemedAgreementHolderForReporting (historical : HistoricalContext) (holdsSpecialPermit : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (holdsSpecialPermit)

/-- F-4.1, s. 92.0.11. Reimburse prior agreement holder’s attributable paid contribution or assessment. -/
def reimbursementDutyForReleasedVolume (historical : HistoricalContext) (caseUnderListedParagraph1Or2 contributionPaidForRelevantVolume : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (caseUnderListedParagraph1Or2 ∧ contributionPaidForRelevantVolume)

/-- F-4.1, s. 92.0.12. Special plan permit duty in qualifying disaster case. -/
def specialDisasterPlanPermitRequired (historical : HistoricalContext) (section79Case permitRequiredBySalvageVolumeOrUrgency : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (section79Case ∧ permitRequiredBySalvageVolumeOrUrgency)

/-- F-4.1, s. 92.0.13. Prior statutory notice and at least ten days for observations. -/
def preRevocationNoticeSatisfied (historical : HistoricalContext) (prescribedWrittenNotice : Prop) (daysForObservations : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (prescribedWrittenNotice ∧ 10 ≤ daysForObservations)

/-- F-4.1, s. 92.1. Replacement permit supports covered residue supply defaults when production permits. -/
def replacementSupplyPurposeGate (historical : HistoricalContext) (forestProductionSufficient agreementHolderFailedToSupplyCoveredResidue : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (forestProductionSufficient ∧ agreementHolderFailedToSupplyCoveredResidue)

/-- F-4.1, s. 92.2. Substitute permit holder assumes corresponding management obligations. -/
def substitutePermitHolderManagementObligationsApply (historical : HistoricalContext) (section92p1Permit issuedAreaWhereTimberRightExercised : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (section92p1Permit ∧ issuedAreaWhereTimberRightExercised)

/-- F-4.1, s. 93. Written forest management permit application by eligible plant permit holder. -/
def energyOrMetallurgyPermitApplicationScope (historical : HistoricalContext) (plantPermitAuthorizesListedUse writtenApplication : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (plantPermitAuthorizesListedUse ∧ writtenApplication)

/-- F-4.1, s. 94. Minister issues qualifying salvage permit if both statutory conditions met. -/
def salvagePermitIssuanceGate (historical : HistoricalContext) (sufficientForestProduction salvagePromotesStandGrowth : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (sufficientForestProduction ∧ salvagePromotesStandGrowth)

/-- F-4.1, s. 95. Permit terms delimit authorized supply to the holder’s plant. -/
def slashAndCullSupplyWithinPermitScope (historical : HistoricalContext) (timberCategoryCovered suppliesHolderPlant withinPermitTerms : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (timberCategoryCovered ∧ suppliesHolderPlant ∧ withinPermitTerms)

/-- F-4.1, s. 95.1. Auxiliary guarantee agreement scope and purpose. -/
def auxiliaryGuaranteeAgreementAvailable (historical : HistoricalContext) (forestProductionSufficient plantOperatingPermitHolder establishmentOrExpansionPurpose : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (forestProductionSufficient ∧ plantOperatingPermitHolder ∧ establishmentOrExpansionPurpose)

/-- F-4.1, s. 95.2. Guarantee undertaking tied to necessity and long-term supplier default. -/
def auxiliarySupplyUndertakingTriggered (historical : HistoricalContext) (coveredLongTermSupplierDefault supplyNecessary : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (coveredLongTermSupplierDefault ∧ supplyNecessary)

/-- F-4.1, s. 95.2.1. Auxiliary volume is statutory basis of contribution. -/
def auxiliaryContributionBasisMatches (historical : HistoricalContext) (auxiliaryVolume contributionVolumeBasis : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (contributionVolumeBasis = auxiliaryVolume)

/-- F-4.1, s. 95.3. Minister must supply only when no comparable available source can be suggested. -/
def ministerAuxiliarySupplyRequired (historical : HistoricalContext) (guaranteeObligation comparableAlternativeAvailable : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (guaranteeObligation ∧ ¬ comparableAlternativeAvailable)

/-- F-4.1, s. 95.4. Entitled holder has sale preference for deficiency. -/
def auxiliaryReserveTimberSalePreferenceRequired (historical : HistoricalContext) (holderEntitledToAuxiliarySupplyFromReserve : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (holderEntitledToAuxiliarySupplyFromReserve)

/-- F-4.1, s. 95.5. Nonpayment as termination ground. -/
def unpaidContributionTerminationGround (historical : HistoricalContext) (section95p2p1ContributionUnpaid : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (section95p2p1ContributionUnpaid)

/-- F-4.1, s. 95.6. Defined Agreement includes the 2002 instrument and amendments by parties. -/
def agreementDefinitionIncludesAmendments (historical : HistoricalContext) (isFebruary2002AgreementOrPartyAmendment : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (isFebruary2002AgreementOrPartyAmendment)

/-- F-4.1, s. 95.7. Division application tied to defined Territory. -/
def adaptedRegimeTerritorialGate (historical : HistoricalContext) (withinApplicableAgreementTerritory : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (withinApplicableAgreementTerritory)

/-- F-4.1, s. 95.8. Adapted regime applies to forest management in Territory. -/
def adaptedRegimeAppliesToActivitiesInTerritory (historical : HistoricalContext) (forestManagementActivitiesInTerritory : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (forestManagementActivitiesInTerritory)

/-- F-4.1, s. 95.9. Planning and reporting on Cree employment and agreements. -/
def agreementHolderTerritorialReportingSatisfied (historical : HistoricalContext) (annualPlanIdentifiesEmploymentAndAgreementOpportunities annualReportRecordsCreeEmploymentAndEnterpriseAgreements : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (annualPlanIdentifiesEmploymentAndAgreementOpportunities ∧ annualReportRecordsCreeEmploymentAndEnterpriseAgreements)

/-- F-4.1, s. 95.10. Minister integrates applicable harmonization measures in forest plans. -/
def harmonizationMeasureIntegrationRequired (historical : HistoricalContext) (qualifyingAgreementHarmonizationMeasure : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (qualifyingAgreementHarmonizationMeasure)

/-- F-4.1, s. 95.11. Establishes Cree–Québec Forestry Board. -/
def creeQuebecForestryBoardEstablished (historical : HistoricalContext)  : Prop :=
  historical.applicableVersionVerified ∧ (True)

/-- F-4.1, s. 95.12. Eleven members with five appointments per party plus chair. -/
def boardCompositionSatisfied (historical : HistoricalContext) (governmentAppointees creeRegionalAppointees chairpersons : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (governmentAppointees = 5 ∧ creeRegionalAppointees = 5 ∧ chairpersons = 1)

/-- F-4.1, s. 95.13. Chair appointment after consultation for up to three years. -/
def chairInitialAppointmentGate (historical : HistoricalContext) (governmentAppoints ministerRecommends creeRegionalAuthorityConsulted : Prop) (termYears : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (governmentAppoints ∧ ministerRecommends ∧ creeRegionalAuthorityConsulted ∧ termYears ≤ 3)

/-- F-4.1, s. 95.14. Default conflict rule, with agreed and inherited or gifted interest exceptions. -/
def chairConflictForfeitureRuleApplies (historical : HistoricalContext) (listedEmploymentOrInterest governmentAndCreeRegionalAuthorityAgreedOtherwise promptDispositionOfSuccessionOrGift : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (listedEmploymentOrInterest ∧ ¬ governmentAndCreeRegionalAuthorityAgreedOtherwise ∧ ¬ promptDispositionOfSuccessionOrGift)

/-- F-4.1, s. 95.15. Vice-chair selected from Cree Regional Authority appointees. -/
def viceChairAppointmentSatisfied (historical : HistoricalContext) (designatedByBoardMembers originallyAppointedByCreeRegionalAuthority : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (designatedByBoardMembers ∧ originallyAppointedByCreeRegionalAuthority)

/-- F-4.1, s. 95.16. Quorum requires a majority with at least three appointees from each side. -/
def boardQuorumSatisfied (historical : HistoricalContext) (totalMembers membersPresent governmentAppointeesPresent creeAppointeesPresent : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (totalMembers < 2 * membersPresent ∧ 3 ≤ governmentAppointeesPresent ∧ 3 ≤ creeAppointeesPresent)

/-- F-4.1, s. 95.17. Majority of votes cast and recording decision and dissents. -/
def ordinaryBoardVoteAndMinutesSatisfied (historical : HistoricalContext) (votesCast votesInFavour : Nat) (decisionAndDissentsRecorded : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (votesCast < 2 * votesInFavour ∧ decisionAndDissentsRecorded)

/-- F-4.1, s. 95.18. Up to two technical advisors for each appointing side. -/
def boardTechnicalAdvisorsWithinCap (historical : HistoricalContext) (technicalAdvisors : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (technicalAdvisors ≤ 2)

/-- F-4.1, s. 95.19. Board monitors and assesses implementation in Territory. -/
def adaptedRegimeMonitoringWithinMandate (historical : HistoricalContext) (monitoringAnalysisOrAssessment implementationForTerritory : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (monitoringAnalysisOrAssessment ∧ implementationForTerritory)

/-- F-4.1, s. 95.20. Board comment deadlines for plan and amendment. -/
def boardPlanCommentOrdinaryDeadlineSatisfied (historical : HistoricalContext) (amendmentDuringPlanPeriod : Bool) (daysSinceReceipt : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (daysSinceReceipt ≤ (if amendmentDuringPlanPeriod then 90 else 120))

/-- F-4.1, s. 95.21. Board studies approved annual plans for Territory. -/
def boardMayReviewApprovedTerritorialAnnualPlan (historical : HistoricalContext) (approvedAnnualManagementPlan applicableToTerritory : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (approvedAnnualManagementPlan ∧ applicableToTerritory)

/-- F-4.1, s. 95.22. Minister considers comments and informs Board of position or reasons. -/
def ministerBoardResponseDutySatisfied (historical : HistoricalContext) (commentsConsidered boardInformedOfPositionOrMainReasons : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (commentsConsidered ∧ boardInformedOfPositionOrMainReasons)

/-- F-4.1, s. 95.23. Internal by-law requires majority of appointees of each party. -/
def internalBylawDualApprovalSatisfied (historical : HistoricalContext) (governmentAppointeeMajorityApproved creeAppointeeMajorityApproved : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (governmentAppointeeMajorityApproved ∧ creeAppointeeMajorityApproved)

/-- F-4.1, s. 95.24. Annual activity report sent to both recipients. -/
def annualBoardActivityReportSent (historical : HistoricalContext) (sentToMinister sentToCreeRegionalAuthority : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (sentToMinister ∧ sentToCreeRegionalAuthority)

/-- F-4.1, s. 95.25. Joint working group for each affected Cree community. -/
def workingGroupRequiredForAffectedCommunity (historical : HistoricalContext) (creeCommunityAffectedByTerritorialForestActivities : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (creeCommunityAffectedByTerritorialForestActivities)

/-- F-4.1, s. 95.26. Default two appointments per side. -/
def defaultWorkingGroupCompositionSatisfied (historical : HistoricalContext) (ministerAppointees communityCouncilAppointees : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (ministerAppointees = 2 ∧ communityCouncilAppointees = 2)

/-- F-4.1, s. 95.27. Agreed variation accounts for community characteristics. -/
def workingGroupSizeVariationAvailable (historical : HistoricalContext) (ministerAndCreeRegionalAuthorityAgree communityCharacteristicsTakenIntoAccount : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (ministerAndCreeRegionalAuthorityAgree ∧ communityCharacteristicsTakenIntoAccount)

/-- F-4.1, s. 95.28. Working groups exercise functions assigned by Agreement. -/
def workingGroupAgreementFunctionScope (historical : HistoricalContext) (functionConferredUnderSpecifiedAgreementClauses : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (functionConferredUnderSpecifiedAgreementClauses)

/-- F-4.1, s. 95.29. Divided group positions transmitted to both recipients. -/
def dividedRecommendationsTransmissionSatisfied (historical : HistoricalContext) (unanimous sentPositionsToMinister sentPositionsToCreeQuebecBoard : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (unanimous ∨ (sentPositionsToMinister ∧ sentPositionsToCreeQuebecBoard))

/-- F-4.1, s. 95.30. Minister considers, explains and gives reasons for refusal where applicable. -/
def ministerWorkingGroupRecommendationDutiesSatisfied (historical : HistoricalContext) (recommendationsConsidered positionExplained refusalReasonsGivenIfApplicable : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (recommendationsConsidered ∧ positionExplained ∧ refusalReasonsGivenIfApplicable)

/-- F-4.1, s. 95.31. Working groups protect qualifying information where required. -/
def workingGroupConfidentialityRequired (historical : HistoricalContext) (informationCoveredByAgreementParagraph3p46 confidentialityRequired : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (informationCoveredByAgreementParagraph3p46 ∧ confidentialityRequired)

/-- F-4.1, s. 95.32. Offence for breach of integrated standard by covered party. -/
def adaptedPlanOffenceGate (historical : HistoricalContext) (coveredPermitHolderOrEntrustedPerson contravenedIntegratedStandard : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (coveredPermitHolderOrEntrustedPerson ∧ contravenedIntegratedStandard)

/-- F-4.1, s. 95.33. Second and later offences under subdivision double the fine. -/
def subsequentOffenceFineDoubled (historical : HistoricalContext) (baseFine imposedFine : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (imposedFine = 2 * baseFine)

/-- F-4.1, s. 95.34. Minimum fine for section 95.32 paragraphs 1 and 2. -/
def specifiedAdaptedOffenceFineMinimumSatisfied (historical : HistoricalContext) (dollars : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (200 ≤ dollars)

/-- F-4.1, s. 96. Areas with neither type of agreement become public forest reserves. -/
def publicForestReserveDesignationRequired (historical : HistoricalContext) (timberSupplyAndForestManagementAgreementInForce forestManagementAgreementInForce : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (¬ timberSupplyAndForestManagementAgreementInForce ∧ ¬ forestManagementAgreementInForce)

/-- F-4.1, s. 96.1. Minister must administer special management plan in qualifying cases. -/
def specialReservePlanRequired (historical : HistoricalContext) (naturalDisasterSubstantialDestruction governmentDesignatedHydroelectricArea : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (naturalDisasterSubstantialDestruction ∨ governmentDesignatedHydroelectricArea)

/-- F-4.1, s. 97. Ordinary reserve auction authority subject to preference and exclusions. -/
def ordinaryReserveAuctionAuthorityGate (historical : HistoricalContext) (publicReserveTimber priorityRightUnder95p4 excludedContractOrForest : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (publicReserveTimber ∧ ¬ priorityRightUnder95p4 ∧ ¬ excludedContractOrForest)

end QuebecLaw.HistoricalForestAct.Provisions211To280
