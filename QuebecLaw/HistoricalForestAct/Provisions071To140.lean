namespace QuebecLaw.HistoricalForestAct.Provisions071To140

/-- Verify whether this former version governs, including under any applicable A-18.1 saving. -/
structure ArchivedContext where
  applicableVersionVerified : Prop

/-- Section 28.1. Prohibition on covered discharges during forest management. -/
def dumpingProhibitionApplies (context : ArchivedContext)
    (forestManagementActivity coveredDischargeIntoLakeOrWatercourse : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (forestManagementActivity ∧ coveredDischargeIntoLakeOrWatercourse)

/-- Section 28.2. Prior ministerial authorization within 60-metre protected zone. -/
def salmonRiverAuthorizationRequired (context : ArchivedContext)
    (forestManagementActivity inStatutoryBufferOfDesignatedSalmonRiver : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (forestManagementActivity ∧ inStatutoryBufferOfDesignatedSalmonRiver)

/-- Section 29. Publication and updating of the forest management manual. -/
def ministerMustMaintainManual (context : ArchivedContext)
    (manualPublished keptCurrent : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (manualPublished ∧ keptCurrent)

/-- Section 31. Prior written authorization for construction or improvement of other roads in forests. -/
def nonForestRoadAuthorizationRequired (context : ArchivedContext)
    (constructsOrImprovesRoadInForest roadIsForestRoad : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (constructsOrImprovesRoadInForest ∧ ¬ roadIsForestRoad)

/-- Section 32. Special authorization in management permit for covered works. -/
def forestRoadPermitAuthorizationRequired (context : ArchivedContext)
    (constructsImprovesOrDecommissionsForestRoad : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (constructsImprovesOrDecommissionsForestRoad)

/-- Section 32.1. Municipal maintenance and repair subject to ministerial authorization. -/
def municipalityMayMaintainForestRoad (context : ArchivedContext)
    (roadInMunicipality ministerAuthorizedIdentifiedRoadPart : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (roadInMunicipality ∧ ministerAuthorizedIdentifiedRoadPart)

/-- Section 33. Ordinary use subject to regulatory standards and public-interest restrictions. -/
def forestRoadUsePermitted (context : ArchivedContext)
    (meetsPrescribedNorms ministerialAccessLimitOrProhibitionApplies : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (meetsPrescribedNorms ∧ ¬ ministerialAccessLimitOrProhibitionApplies)

/-- Section 34. Loaded weight must stay within the posted limit. -/
def bridgeWeightWithinPostedLimit (context : ArchivedContext)
    (loadedWeight postedMinisterialLimit : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (loadedWeight ≤ postedMinisterialLimit)

/-- Section 35. Statutory damages bar for covered road defects. -/
def forestRoadDefectClaimBarred (context : ArchivedContext)
    (claimByRoadUser damageFromConstructionImprovementOrMaintenanceDefect : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (claimByRoadUser ∧ damageFromConstructionImprovementOrMaintenanceDefect)

/-- Section 35.1. Management unit serves as statutory territorial unit. -/
def managementUnitIsBasicTerritorialUnit (context : ArchivedContext)
    (forestManagementToSupplyWoodProcessingPlant : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (forestManagementToSupplyWoodProcessingPlant)

/-- Section 35.2. Minister’s September 1, 2002 publication deadline and April 1, 2008 commencement documented. -/
def initialDelimitationPublishedTimely (context : ArchivedContext)
    (date : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (date ≤ 20020901)

/-- Section 35.3. Departmental map documentation. -/
def managementPerimeterDocumented (context : ArchivedContext)
    (perimeterDrawnOnDepartmentMaps : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (perimeterDrawnOnDepartmentMaps)

/-- Section 35.4. Ministerial determination duty for allowable cut and annual yield. -/
def ministerDeterminationRequired (context : ArchivedContext)
    (qualifyingManagementUnit : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (qualifyingManagementUnit)

/-- Section 35.5. Maximum annual harvest in perpetuity without reducing productive capacity. -/
def allowableCutCapacityCondition (context : ArchivedContext)
    (volumeIsAnnualPerpetualMaximum withoutReducingProductiveCapacity : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (volumeIsAnnualPerpetualMaximum ∧ withoutReducingProductiveCapacity)

/-- Section 35.6. Discretion to assign objectives to units. -/
def ministerMayAssignManagementObjectives (context : ArchivedContext)
    (protectionDevelopmentOrHigherYieldObjectiveForUnit : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (protectionDevelopmentOrHigherYieldObjectiveForUnit)

/-- Section 35.7. General plan integrates statutory determinations; Minister supervises preparation. -/
def integratedGeneralPlanRequirements (context : ArchivedContext)
    (includesAllowableCutYieldAndAssignedObjectives ministerSupervisesPreparation : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (includesAllowableCutYieldAndAssignedObjectives ∧ ministerSupervisesPreparation)

/-- Section 35.8. Special requirements for specified ministerial functions. -/
def specialAgreementHolderRequirementsAvailable (context : ArchivedContext)
    (coveredAgreementHolder forSections35_4Or35_6Or35_7 : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (coveredAgreementHolder ∧ forSections35_4Or35_6Or35_7)

/-- Section 35.9. Aggregate allocations per species/group may not exceed allowable cut. -/
def allocatedVolumeWithinAllowableCut (context : ArchivedContext)
    (totalAllocatedBySpeciesOrGroup annualAllowableCut : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (totalAllocatedBySpeciesOrGroup ≤ annualAllowableCut)

/-- Section 35.10. Joint filing in a shared management unit. -/
def jointFilingRequired (context : ArchivedContext)
    (severalAgreementsCoverUnit coveredPlanEvaluationProgramOrAnnualReport : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (severalAgreementsCoverUnit ∧ coveredPlanEvaluationProgramOrAnnualReport)

/-- Section 35.11. Arbitration after 45 days without agreement on shared management rules. -/
def arbitrationMayBeRequired (context : ArchivedContext)
    (severalAgreementsCoverUnit managementRulesRequested otherwiseAgreed rulesAgreed : Prop) (daysAfterRequestNotified : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (severalAgreementsCoverUnit ∧ managementRulesRequested ∧ ¬ otherwiseAgreed ∧ ¬ rulesAgreed ∧ 45 ≤ daysAfterRequestNotified)

/-- Section 35.12. Adapted Book VII of the former Code of Civil Procedure. -/
def adaptedArbitrationProcedureApplies (context : ArchivedContext)
    (arbitrationUnderSection35_11 : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (arbitrationUnderSection35_11)

/-- Section 35.13. State non-opposability. -/
def managementAgreementOrAwardNotOpposableToState (context : ArchivedContext)
    (agreementUnderSection35_11OrArbitrationAward : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (agreementUnderSection35_11OrArbitrationAward)

/-- Section 35.14. Two-year lead time between public delimitation and submission date. -/
def revisedDelimitationPublishedTimely (context : ArchivedContext)
    (atLeastTwoCalendarYearsBeforePlanSubmission : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (atLeastTwoCalendarYearsBeforePlanSubmission)

/-- Section 35.14.1. Exception to ordinary boundary formalities for corrections or addition of later-acquired lands. -/
def minorBoundaryCorrectionMayUseException (context : ArchivedContext)
    (correctsClericalOrTechnicalError includesForestLandAcquiredByStateAfterDelimitation : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (correctsClericalOrTechnicalError ∨ includesForestLandAcquiredByStateAfterDelimitation)

/-- Section 35.15. Power to change production areas without redrawing boundaries. -/
def productionAreaMayChangeWithoutBoundaryChange (context : ArchivedContext)
    (publicInterestGround retainsManagementUnitBoundaries : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (publicInterestGround ∧ retainsManagementUnitBoundaries)

/-- Section 35.16. Five-year revision cycle for allowable cut, yield and assigned objectives. -/
def periodicDeterminationsReviewDue (context : ArchivedContext)
    (fiveYearRevisionPoint : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (fiveYearRevisionPoint)

/-- Section 35.17. Threshold for the statutory public information rule. -/
def approvedPlanInformationSubjectToDisclosureRule (context : ArchivedContext)
    (informationInQualifyingApprovedPlanOrReport : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (informationInQualifyingApprovedPlanOrReport)

/-- Section 36. Minister may conclude agreement under the three specified conditions. -/
def timberAgreementCanBeMade (context : ArchivedContext)
    (qualifiedPerson sufficientForestProduction ministerConsidersPublicInterest : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (qualifiedPerson ∧ sufficientForestProduction ∧ ministerConsidersPublicInterest)

/-- Section 37. Necessary authorization to be qualified for an agreement. -/
def titleIVAuthorizationNeeded (context : ArchivedContext)
    (titleIVPlantConstructionOrOperationAuthorization : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (titleIVPlantConstructionOrOperationAuthorization)

/-- Section 38. Deposit registration and Gazette notice. -/
def agreementRegistrationPublicationComplies (context : ArchivedContext)
    (publicRegisterEntryByDeposit gazetteNoticePublished : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (publicRegisterEntryByDeposit ∧ gazetteNoticePublished)

/-- Section 39. Secured-financing exception to ordinary non-transferability. -/
def agreementRightsTransferExceptionApplies (context : ArchivedContext)
    (considerationIsLoanOrLineOfCredit holderRetainsExerciseOfRights : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (considerationIsLoanOrLineOfCredit ∧ holderRetainsExerciseOfRights)

/-- Section 40. Agreement holder must register affecting instruments. -/
def instrumentAffectingAgreementMustBeRegistered (context : ArchivedContext)
    (instrumentAffectsAgreement : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (instrumentAffectsAgreement)

/-- Section 41. Sixty-day written notice of control change. -/
def controlChangeNoticeTimely (context : ArchivedContext)
    (holderIsLegalPersonOrPartnership changedControl writtenNoticeToMinister : Prop) (elapsedDays : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (holderIsLegalPersonOrPartnership ∧ changedControl ∧ writtenNoticeToMinister ∧ elapsedDays ≤ 60)

/-- Section 42. Annual permit entitlement for covered units and volume. -/
def annualPermitEntitlementUnderAgreement (context : ArchivedContext)
    (validAgreement coveredUnit relevantAgreementVolume : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (validAgreement ∧ coveredUnit ∧ relevantAgreementVolume)

/-- Section 43. Minister allocates residual volume with prescribed factors. -/
def allocationReflectsResidualVolume (context : ArchivedContext)
    (ministerDeterminesResidualVolume considersStatutorySupplyAndDemandFactors : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (ministerDeterminesResidualVolume ∧ considersStatutorySupplyAndDemandFactors)

/-- Section 43.1. Agreement specifies volume by species or group and unit. -/
def agreementVolumeSpecificationComplies (context : ArchivedContext)
    (specifiesVolumeBySpeciesOrGroupAndCoveredUnit : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (specifiesVolumeBySpeciesOrGroupAndCoveredUnit)

/-- Section 43.1.1. Outbound annual regulatory limit for eligible transfers. -/
def redirectionWithinOutboundLimit (context : ArchivedContext)
    (outboundVolume applicableRegulatoryLimit : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (outboundVolume ≤ applicableRegulatoryLimit)

/-- Section 43.2. Minister may authorize exceptional change of processing-plant destination. -/
def exceptionalDiversionMayBeAuthorized (context : ArchivedContext)
    (ministerAuthorizesException coveredAlternativePlantAndTimber : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (ministerAuthorizesException ∧ coveredAlternativePlantAndTimber)

/-- Section 46.1. Order to encourage use of qualifying surplus supply excluding timber from outside Québec. -/
def surplusSupplyOrderMayBeMade (context : ArchivedContext)
    (ministerAnticipatesSurplusInEligibleSection43Source : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (ministerAnticipatesSurplusInEligibleSection43Source)

/-- Section 46.2. Gazette publication and order effective date subject to statutory exceptions. -/
def surplusOrderPublishedAndEffective (context : ArchivedContext)
    (publishedInGazette specifiedEffectiveDateReached : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (publishedInGazette ∧ specifiedEffectiveDateReached)

/-- Section 47. Area must comprise one or more management units. -/
def agreementAreaContainsManagementUnits (context : ArchivedContext)
    (atLeastOneManagementUnit : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (atLeastOneManagementUnit)

/-- Section 50. Alteration during agreement only on five-year revision or other specified exceptions. -/
def managementAreaAlterationAllowed (context : ArchivedContext)
    (section77Revision otherListedStatutoryException : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (section77Revision ∨ otherListedStatutoryException)

/-- Section 51. General plan submission starting before April 1, 2007 and every five years. -/
def generalPlanSubmissionRequirement (context : ArchivedContext)
    (agreementHolder affectedManagementUnit dueInFiveYearCycle : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (agreementHolder ∧ affectedManagementUnit ∧ dueInFiveYearCycle)

/-- Section 52. Selected mandatory general-plan content. -/
def generalPlanDescriptionRequirement (context : ArchivedContext)
    (describesUnitAndSocioeconomicContext identifiesProtectedAndProductionAreas : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (describesUnitAndSocioeconomicContext ∧ identifiesProtectedAndProductionAreas)

/-- Section 53. Five-year plan identifies areas in which other users expressed interest. -/
def fiveYearProgramFlagsAreasOfInterest (context : ArchivedContext)
    (identifiesActivityAreasOfOtherUsersInterest : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (identifiesActivityAreasOfOtherUsersInterest)

/-- Section 54. Participation invitation to specified interested users. -/
def planParticipationInvitationRequired (context : ArchivedContext)
    (preparingPlan eligibleOtherLandUserOrRepresentative : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (preparingPlan ∧ eligibleOtherLandUserOrRepresentative)

/-- Section 55. Participation report requirements. -/
def participationReportFiledWithPlan (context : ArchivedContext)
    (submittedWithGeneralPlan identifiesInviteesAndParticipants describesParticipation : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (submittedWithGeneralPlan ∧ identifiesInviteesAndParticipants ∧ describesParticipation)

/-- Section 58.1. Forty-five days public examination before approval. -/
def publicExaminationPeriodComplies (context : ArchivedContext)
    (generalPlanAndParticipationReportAvailablePriorToApproval : Prop) (days : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (generalPlanAndParticipationReportAvailablePriorToApproval ∧ days = 45)

/-- Section 58.2. Written, reasoned consultation request in first 25 days. -/
def consultationRequestQualifies (context : ArchivedContext)
    (writtenGivesReasonsAndInterest : Prop) (day : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (writtenGivesReasonsAndInterest ∧ 1 ≤ day ∧ day ≤ 25)

/-- Section 58.3. Conciliator’s recommendation within 20 days of appointment. -/
def conciliationRecommendationTimely (context : ArchivedContext)
    (daysFromAppointment : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (daysFromAppointment ≤ 20)

/-- Section 59. Annual submission obligation starting before January 1, 2008. -/
def annualPlanFilingRequirement (context : ArchivedContext)
    (coveredAgreementHolder qualifyingUnit : Prop) (dueYear : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (coveredAgreementHolder ∧ qualifyingUnit ∧ 2008 ≤ dueYear)

/-- Section 59.1. Annual plan describes covered activities needing permit for implementation. -/
def annualPlanActivityDescriptionComplies (context : ArchivedContext)
    (describesCoveredActivitiesForPermitAndGeneralPlanImplementation : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (describesCoveredActivitiesForPermitAndGeneralPlanImplementation)

/-- Section 59.2. Minister finalizes disputed common plan after 45 days public notice. -/
def ministerMayFinalizeDisputedJointPlan (context : ArchivedContext)
    (jointPlanNotAgreedByDeadline publicNoticeGiven : Prop) (noticeDays : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (jointPlanNotAgreedByDeadline ∧ publicNoticeGiven ∧ 45 ≤ noticeDays)

/-- Section 59.3. Annual plan effective on April 1 after transmission or approval if later. -/
def annualPlanEffectiveOnLaterDate (context : ArchivedContext)
    (april1AfterTransmission approvalDate candidateDate : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (candidateDate = max april1AfterTransmission approvalDate)

/-- Section 59.4. Minister specifies information required for next plan. -/
def ministerMustSpecifyInformationForNextPlan (context : ArchivedContext)
    (generalPlanApprovedOrDrawnUp : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (generalPlanApprovedOrDrawnUp)

/-- Section 59.5. Changes may be submitted at any time for approval. -/
def planChangesMayBeSubmitted (context : ArchivedContext)
    (agreementHolder generalOrAnnualPlanChange : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (agreementHolder ∧ generalOrAnnualPlanChange)

/-- Section 59.6. Requested general plan revisions must be submitted. -/
def requestedPlanChangesMustBeSubmitted (context : ArchivedContext)
    (ministerRequests changesNeededFollowingQualifyingRevision : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (ministerRequests ∧ changesNeededFollowingQualifyingRevision)

/-- Section 59.7. Existing general plan binds holder of qualifying new or enlarged agreement. -/
def existingGeneralPlanBindsIncomingHolder (context : ArchivedContext)
    (newOrExpandedAgreement coversUnitWithApprovedOrFinalizedPlan : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (newOrExpandedAgreement ∧ coversUnitWithApprovedOrFinalizedPlan)

end QuebecLaw.HistoricalForestAct.Provisions071To140
