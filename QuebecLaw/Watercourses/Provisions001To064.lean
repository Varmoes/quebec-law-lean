namespace QuebecLaw.Watercourses.Provisions001To064

/-- R-13, s. 1. Energy Minister jurisdiction over section 3 and Division VIII. -/
def energyMinisterHasSpecialJurisdiction (section3OrDivisionVIII : Prop) : Prop :=
  section3OrDivisionVIII

/-- R-13, s. 2. Express government authorization in specified historical period. -/
def historicalStateLandAuthorizationRequired (coveredProperty alienationOrLease inMarch1916ToDecember1974Interval : Prop) : Prop :=
  coveredProperty ∧ alienationOrLease ∧ inMarch1916ToDecember1974Interval

/-- R-13, s. 2.1. Government may authorize designated categories of minor works by regulation. -/
def minorWorkOccupationRegulationAvailable (coveredStateProperty designatedMinorWorkCategory : Prop) : Prop :=
  coveredStateProperty ∧ designatedMinorWorkCategory

/-- R-13, s. 2.2. Ministerial order under section requires Gazette publication. -/
def commercialFishingOrderPublicationRequired (orderUnderSection2p2 : Prop) : Prop :=
  orderUnderSection2p2

/-- R-13, s. 3. State hydraulic power transfer bar subject to H-5 section 32. -/
def stateHydraulicPowerTransferProhibited (stateDomainPower hydroQuebecActException : Prop) : Prop :=
  stateDomainPower ∧ ¬ hydroQuebecActException

/-- R-13, s. 3.1. Express concession prerequisite subject to H-5 exception. -/
def stateWaterWorksConcessionRequired (workOnOrAffectingStateLakeOrWatercourse hydroQuebecActException : Prop) : Prop :=
  workOnOrAffectingStateLakeOrWatercourse ∧ ¬ hydroQuebecActException

/-- R-13, s. 4. Lessee can take possession and bring specified proceedings in own name. -/
def lesseePossessionAndActionGate (validLeaseUnderAct landDescribedInLease : Prop) : Prop :=
  validLeaseUnderAct ∧ landDescribedInLease

/-- R-13, s. 5. Landowner improvement authority for adjoining or crossing watercourse. -/
def landownerStatutoryImprovementScope (landowner watercourseBordersRunsAlongOrCrossesLand : Prop) : Prop :=
  landowner ∧ watercourseBordersRunsAlongOrCrossesLand

/-- R-13, s. 6. Court may order demolition and restoration upon qualifying action and unauthorized work. -/
def restorationOrderGate (attorneyGeneralOrdinaryAction coveredStateWaterLand unauthorizedWorks : Prop) : Prop :=
  attorneyGeneralOrdinaryAction ∧ coveredStateWaterLand ∧ unauthorizedWorks

/-- R-13, s. 8. Local permit bar pending floodplain by-law. -/
def floodplainBuildingPermitBar (recognizedFloodplain compliantMunicipalBylawInForce : Prop) : Prop :=
  recognizedFloodplain ∧ ¬ compliantMunicipalBylawInForce

/-- R-13, s. 13. Owner or operator liable for resulting damage. -/
def watercourseWorkDamageLiabilityGate (ownerOrOperatorOfCoveredWork damageResultedFromWork : Prop) : Prop :=
  ownerOrOperatorOfCoveredWork ∧ damageResultedFromWork

/-- R-13, s. 14. Tribunal may set off increased property value caused by work. -/
def increasedPropertyValueSetoffGround (increasedValueCausedByWork setoffProper : Prop) : Prop :=
  increasedValueCausedByWork ∧ setoffProper

/-- R-13, s. 15. Nonpayment past six months triggers demolition duty. -/
def nonpaymentDemolitionDutyGate (awardAndLegalInterestUnpaid sixMonthDeadlineExpired : Prop) : Prop :=
  awardAndLegalInterestUnpaid ∧ sixMonthDeadlineExpired

/-- R-13, s. 16. Owner can expropriate necessary land subject to division. -/
def waterPowerOwnerExpropriationScope (ownsCoveredWaterPower landRequiredToUtilizePower divisionConditionsMet : Prop) : Prop :=
  ownsCoveredWaterPower ∧ landRequiredToUtilizePower ∧ divisionConditionsMet

/-- R-13, s. 17. Certain highway installations require local municipal council approval. -/
def highwayInstallationNeedsCouncilApproval (installationsUnderParagraph2 placedOnHighway : Prop) : Prop :=
  installationsUnderParagraph2 ∧ placedOnHighway

/-- R-13, s. 18. 150 kW floor, industrial suitability and protected existing uses. -/
def industrialWaterPowerExpropriationGate (averageNaturalPowerKw : Nat) (industrialUseSufficient prejudicesExistingIndustry prejudicesMunicipalWaterworks : Prop) : Prop :=
  150 ≤ averageNaturalPowerKw ∧ industrialUseSufficient ∧ ¬ prejudicesExistingIndustry ∧ ¬ prejudicesMunicipalWaterworks

/-- R-13, s. 19. Expropriation may be limited to necessary transmission servitudes. -/
def limitedTransmissionServitudeAvailable (expropriationPermitted necessaryTransmissionServitudesOnly : Prop) : Prop :=
  expropriationPermitted ∧ necessaryTransmissionServitudesOnly

/-- R-13, s. 20. Expropriator restores land to practicably convenient prior use. -/
def installationLandRestorationRequired (polesOrTowersInstalledOnExpropriatedLand : Prop) : Prop :=
  polesOrTowersInstalledOnExpropriatedLand

/-- R-13, s. 21. Survey plan service prerequisite to proceedings. -/
def surveyPlanServiceGate (quebecSurveyorPlan sufficientLandDescription bailiffServedOwner : Prop) : Prop :=
  quebecSurveyorPlan ∧ sufficientLandDescription ∧ bailiffServedOwner

/-- R-13, s. 22. Prior government approval on application after notice. -/
def governmentPriorExpropriationApprovalGate (governmentApprovedLandAreaOrServitude partyApplied otherPartyNotified : Prop) : Prop :=
  governmentApprovedLandAreaOrServitude ∧ partyApplied ∧ otherPartyNotified

/-- R-13, s. 23. Application with plans and reasons goes to named Minister. -/
def ministerialApprovalApplicationContentsSatisfied (filedWithMinister landPlansIncluded supportingReasonsIncluded : Prop) : Prop :=
  filedWithMinister ∧ landPlansIncluded ∧ supportingReasonsIncluded

/-- R-13, s. 24. Ordinary lapse upon failure to complete in two years. -/
def ordinaryExpropriationRightLapsed (twoYearCompletionDeadlinePassed proceedingsCompletedInTime : Prop) : Prop :=
  twoYearCompletionDeadlinePassed ∧ ¬ proceedingsCompletedInTime

/-- R-13, s. 25. Annual advance indemnity in specified case through completion year. -/
def annualIndemnityPayableInAdvance (caseUnderSection17Paragraph3 throughYearOfCompletion : Prop) : Prop :=
  caseUnderSection17Paragraph3 ∧ throughYearOfCompletion

/-- R-13, s. 26. Purpose-specific right of way for eligible mill owner or tenant. -/
def undergroundRightOfWayExpropriationGate (pulpOrPaperMillOwnerOrTenant noDirectConnectionToLawfullyUsableDivertibleSupply : Prop) : Prop :=
  pulpOrPaperMillOwnerOrTenant ∧ noDirectConnectionToLawfullyUsableDivertibleSupply

/-- R-13, s. 27. Completion triggers land restoration duty. -/
def pipelineLandRestorationRequired (undergroundLayingCompleted : Prop) : Prop :=
  undergroundLayingCompleted

/-- R-13, s. 28. Compensate owner or occupant for actual repair damage. -/
def repairDamageCompensationRequired (necessaryRepairUnderServitude ownerOrOccupantSufferedActualDamage : Prop) : Prop :=
  necessaryRepairUnderServitude ∧ ownerOrOccupantSufferedActualDamage

/-- R-13, s. 29. Sections 21–25 apply to division expropriation. -/
def priorProcedureAppliesToPipelineExpropriation (expropriationAuthorizedByThisDivision : Prop) : Prop :=
  expropriationAuthorizedByThisDivision

/-- R-13, s. 30. Division scope exception subject to water flow or raft passage. -/
def coveredDivisionStructureExceptionApplies (coveredStructureOrGoodFaithWorksOrBridgeTreeObstruction flowOrRaftPassageImpeded : Prop) : Prop :=
  coveredStructureOrGoodFaithWorksOrBridgeTreeObstruction ∧ ¬ flowOrRaftPassageImpeded

/-- R-13, s. 31. Seasonal authority subject to division. -/
def seasonalTimberFloatingScope (springSummerOrAutumnFreshet furtherDivisionConditionsMet : Prop) : Prop :=
  springSummerOrAutumnFreshet ∧ furtherDivisionConditionsMet

/-- R-13, s. 32. Statutory scope for necessary timber passage works. -/
def timberPassageWorkStatutoryScope (workNecessaryToFacilitateStatutoryPassage : Prop) : Prop :=
  workNecessaryToFacilitateStatutoryPassage

/-- R-13, s. 35. Land Registry deposit and Gazette and regional-newspaper notice applications. -/
def timberWorkPublicNoticeAndDepositSatisfied (copyDepositedAtLandRegistry gazettePublicationAppliedForAccordingToForm2 regionalNewspaperPublicationAppliedFor : Prop) : Prop :=
  copyDepositedAtLandRegistry ∧ gazettePublicationAppliedForAccordingToForm2 ∧ regionalNewspaperPublicationAppliedFor

/-- R-13, s. 41. Passage improvement gives no exclusive right. -/
def improvementDoesNotConferExclusiveUse (coveredTimberPassageImprovement : Prop) : Prop :=
  coveredTimberPassageImprovement

/-- R-13, s. 44. Operator exercising statutory rights liable for damage caused. -/
def timberOperationsDamageLiabilityGate (exercisesDivisionRights damageCausedByOperations : Prop) : Prop :=
  exercisesDivisionRights ∧ damageCausedByOperations

/-- R-13, s. 45. Shared ownership presumption absent proof of exclusivity. -/
def unmarkedLogsSharedOwnershipGate (coveredUnmarkedLogs exclusiveOwnershipOrPossessionProven : Prop) : Prop :=
  coveredUnmarkedLogs ∧ ¬ exclusiveOwnershipOrPossessionProven

/-- R-13, s. 46. Failure to provide verified statement after demand bars section 45 claim. -/
def unmarkedLogClaimBarForFailureToDisclose (qualifyingDemand failedToProvideVerifiedStatementWithinReasonableTime : Prop) : Prop :=
  qualifyingDemand ∧ failedToProvideVerifiedStatementWithinReasonableTime

/-- R-13, s. 47. Ten-day obstruction and no-agreement gate. -/
def stoppedTimberProcedureAvailable (daysTimberCannotMoveWithoutIntervention : Nat) (multipleOwners noAgreementWithinTenDays : Prop) : Prop :=
  10 ≤ daysTimberCannotMoveWithoutIntervention ∧ multipleOwners ∧ noAgreementWithinTenDays

/-- R-13, s. 48. Minimum seven clear days measured from expected postal arrival. -/
def ordinaryTimberNoticeLeadTimeSatisfied (clearDaysFromOrdinaryPostalReceipt : Nat) : Prop :=
  7 ≤ clearDaysFromOrdinaryPostalReceipt

/-- R-13, s. 49. First mailed notice establishes priority. -/
def priorityByEarliestMailedNotice (multipleNotices firstDepositedInPostOffice : Prop) : Prop :=
  multipleNotices ∧ firstDepositedInPostOffice

/-- R-13, s. 50. Default proportional costs by ownership quantity. -/
def ordinaryDrivingCostShareProportional (otherwiseAgreed : Prop) (individualQuantity totalQuantity individualCost totalCost : Nat) : Prop :=
  ¬ otherwiseAgreed ∧ 0 < totalQuantity ∧ individualCost * totalQuantity = totalCost * individualQuantity

/-- R-13, s. 51. Daily penalty bounds for covered obstruction. -/
def dailyObstructionPenaltyWithinBounds (cents : Nat) : Prop :=
  20 ≤ cents ∧ cents ≤ 2000

/-- R-13, s. 52. Fine range for damage to protected timber passage works. -/
def timberWorkDamageFineWithinBounds (dollars : Nat) : Prop :=
  2 ≤ dollars ∧ dollars ≤ 20

/-- R-13, s. 54. Precautions at qualifying bridges one metre or less above high-water mark. -/
def lowBridgePrecautionsDutyTriggered (bridgeHeightAboveHighWaterCentimeters : Nat) (coveredFloatableRiver timberMustPassUnderBridge : Prop) : Prop :=
  bridgeHeightAboveHighWaterCentimeters ≤ 100 ∧ coveredFloatableRiver ∧ timberMustPassUnderBridge

/-- R-13, s. 56. Water storage authority subject to Acts and government conditions. -/
def storagePermissionSubjectToConditions (applicableActConditionsMet governmentConditionsMet : Prop) : Prop :=
  applicableActConditionsMet ∧ governmentConditionsMet

/-- R-13, s. 59. Storage project document goes to both statutory ministers. -/
def storageProjectDocumentRecipientsSatisfied (sentToEnvironmentMinister sentToNaturalResourcesMinister : Prop) : Prop :=
  sentToEnvironmentMinister ∧ sentToNaturalResourcesMinister

/-- R-13, s. 60. Storage work requires plans deposit and Gazette and regional-newspaper notices. -/
def storageWorksPublicNoticeAndDepositSatisfied (filedPlansAndSpecifications gazettePublicationAppliedForAccordingToForm2 regionalNewspaperPublicationAppliedFor : Prop) : Prop :=
  filedPlansAndSpecifications ∧ gazettePublicationAppliedForAccordingToForm2 ∧ regionalNewspaperPublicationAppliedFor

end QuebecLaw.Watercourses.Provisions001To064
