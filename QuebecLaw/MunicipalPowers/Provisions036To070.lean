namespace QuebecLaw.MunicipalPowers.Provisions036To070


/-- Section 26. Section 19 by-laws bind owner or occupant of outside premises served under agreement. -/
def extraterritorialWaterBylawApplies
    (ownerOrOccupant immovableOutsideMunicipality servedUnderIntermunicipalAgreement : Prop) : Prop :=
  ownerOrOccupant ∧ immovableOutsideMunicipality ∧ servedUnderIntermunicipalAgreement

/-- Section 26.1. Emergency substitute performance at the obligated person's expense. -/
def emergencyWaterSourceWorkAllowed
    (workRequiredBySection19Bylaw protectsDrinkingWaterSource obligatedPersonFailed emergency : Prop) : Prop :=
  workRequiredBySection19Bylaw ∧ protectsDrinkingWaterSource ∧ obligatedPersonFailed ∧ emergency

/-- Section 27. Three exclusive suspension routes and continuing fixed charge. -/
def waterSupplySuspensionAllowed
    (misuseOrWasteOrDeterioration properCorrectiveNotice tenDayPeriodExpired noCorrectiveMeasures continuedRefusalOfQualifiedEmployees enterpriseNonPayment properPaymentNotice thirtyDayPeriodExpired defaultUnremedied : Prop) : Prop :=
  (misuseOrWasteOrDeterioration ∧ properCorrectiveNotice ∧ tenDayPeriodExpired ∧ noCorrectiveMeasures) ∨ continuedRefusalOfQualifiedEmployees ∨ (enterpriseNonPayment ∧ properPaymentNotice ∧ thirtyDayPeriodExpired ∧ defaultUnremedied)

/-- Section 28. Lack of supply does not excuse the rate, and no quantity is guaranteed by this section. -/
def lackOfWaterDoesNotExcuseRate
    (waterRateOtherwisePayable nonpaymentBasedOnlyOnLackOfWater : Prop) : Prop :=
  waterRateOtherwisePayable ∧ nonpaymentBasedOnlyOnLackOfWater

/-- Section 29. Provisional infrastructure or water-resource protection by-law for up to two years. -/
def provisionalWaterBylawAllowed
    (workOrImmovableUse threatensSystemCapacity threatensWaterAvailabilityOrQuality : Prop) (periodMonths : Nat) : Prop :=
  workOrImmovableUse ∧ (threatensSystemCapacity ∨ threatensWaterAvailabilityOrQuality) ∧ periodMonths ≤ 24

/-- Section 30. Automatic draft moratorium ends on earlier commencement or four-month date, with separate complete application rule. -/
def draftWaterBylawBarsAuthorization
    (draftTabled interventionWouldBeProhibited bylawCommenced fourMonthsExpired : Prop) : Prop :=
  draftTabled ∧ interventionWouldBeProhibited ∧ ¬ bylawCommenced ∧ ¬ fourMonthsExpired

/-- Section 31. Public meeting and notice before adoption except pure renewals. -/
def waterBylawConsultationCompliant
    (renewalOnly explainedDraft heardInterestedPersonsAndBodies explainedRemedialMeasures : Prop) (noticeLeadDays : Nat) : Prop :=
  ¬ renewalOnly → explainedDraft ∧ heardInterestedPersonsAndBodies ∧ explainedRemedialMeasures ∧ 7 ≤ noticeLeadDays

/-- Section 34. Residual materials operation contract financing excludes Municipal Works Act. -/
def municipalWorksActExcludedForWasteContract
    (operatingContractStipulatesWorkFinancing : Prop) : Prop :=
  operatingContractStipulatesWorkFinancing

/-- Section 35. Municipality designates disagreement resolver and fixes eligible costs in instrument. -/
def disagreementDesignationCompliant
    (municipalityDesignatedForSection36 instrumentSetsRemunerationAndExpenses : Prop) : Prop :=
  municipalityDesignatedForSection36 ∧ instrumentSetsRemunerationAndExpenses

/-- Section 36. Owner eligibility, adjacent owner route, application contents, qualifying ditch and discrepancy threshold. -/
def disagreementApplicationEligible
    (ownerOfRelevantLand qualifyingAgriculturalOrForestryLand adjacentToQualifyingLand eligibleDispute writtenApplication requiredDescriptionAndEstimate : Prop) : Prop :=
  ownerOfRelevantLand ∧ (qualifyingAgriculturalOrForestryLand ∨ adjacentToQualifyingLand) ∧ eligibleDispute ∧ writtenApplication ∧ requiredDescriptionAndEstimate

/-- Section 37. Site examination requires notice and copy before attempting agreement. -/
def siteVisitMediationCompliant
    (noticeServedOnInterestedOwners copyOfApplicationAttached observedThreeDayNotice : Prop) : Prop :=
  noticeServedOnInterestedOwners ∧ copyOfApplicationAttached ∧ observedThreeDayNotice

/-- Section 38. Site attendance at a reasonable time. -/
def designatedPersonVisitAllowed
    (landSubjectToApplication reasonableTime : Prop) : Prop :=
  landSubjectToApplication ∧ reasonableTime

/-- Section 39. Additional notice for affected owner to submit observations. -/
def additionalOwnerMayBeInformed
    (interestedOwner notNotifiedUnder37 designatedPersonThinksLandAffected : Prop) : Prop :=
  interestedOwner ∧ notNotifiedUnder37 ∧ designatedPersonThinksLandAffected

/-- Section 40. Observation opportunity and work-order particulars, with drainage allocation hierarchy. -/
def designatedWorkOrderGate
    (allInterestedOwnersHeardOrOfferedOpportunity applicableWorkOrder includesRequiredWorkAndContributionDetails : Prop) : Prop :=
  allInterestedOwnersHeardOrOfferedOpportunity ∧ applicableWorkOrder ∧ includesRequiredWorkAndContributionDetails

/-- Section 41. Applicant pays if no agreement or work order, otherwise proportional work shares. -/
def resolverExpensesPaidByApplicant
    (application hasAgreement hasWorkOrder : Prop) : Prop :=
  application ∧ ¬ hasAgreement ∧ ¬ hasWorkOrder

/-- Section 41.1. Amounts owed to designee deemed municipal claim and non-property tax. -/
def designatedPersonAmountDeemedNonPropertyTax
    (amountOwedToDesignee section36RequestMunicipality : Prop) : Prop :=
  amountOwedToDesignee ∧ section36RequestMunicipality

/-- Section 42. Municipal performance of defaulting owner's share at owner's expense. -/
def substituteWorkAtOwnerExpenseAllowed
    (interestedOwner ownersOrderedShare deadlineExpired ownerFailed : Prop) : Prop :=
  interestedOwner ∧ ownersOrderedShare ∧ deadlineExpired ∧ ownerFailed

/-- Section 43. Written reasoned decision, notice and execution after 20 days from receipt. -/
def workDecisionMayBeExecuted
    (writtenAndReasoned decisionReceived twentyDaysExpired : Prop) : Prop :=
  writtenAndReasoned ∧ decisionReceived ∧ twentyDaysExpired

/-- Section 44. Original retained locally and copies to any other concerned municipality. -/
def workDecisionArchiveCompliant
    (originalArchivedWhereRequestMade copiesSentToOtherConcernedMunicipalities : Prop) : Prop :=
  originalArchivedWhereRequestMade ∧ copiesSentToOtherConcernedMunicipalities

/-- Section 45. Request municipality's council controls incomplete multi-municipality work. -/
def requestMunicipalityCouncilHasWorkAuthority
    (benefitsLandInMultipleMunicipalities workNotDoneByInterestedOwner applicationMadeInMunicipality : Prop) : Prop :=
  benefitsLandInMultipleMunicipalities ∧ workNotDoneByInterestedOwner ∧ applicationMadeInMunicipality

/-- Section 46. Order compliance and inspection during and after work. -/
def workInspectionCompliant
    (workConformsToDecision designatedPersonInspectedDuring designatedPersonInspectedAfter : Prop) : Prop :=
  workConformsToDecision ∧ designatedPersonInspectedDuring ∧ designatedPersonInspectedAfter

/-- Section 47. Completed work triggers report to the municipality of application. -/
def inspectionReportTransmissionDue
    (workCompleted : Prop) : Prop :=
  workCompleted

/-- Section 48. Neighbouring municipality pays upon report and documented claim after completion. -/
def neighbourMunicipalReimbursementDue
    (ownerPropertyInNeighbourMunicipality workCompleted receivedInspectionReport receivedDocumentedClaimFromRequestMunicipality : Prop) : Prop :=
  ownerPropertyInNeighbourMunicipality ∧ workCompleted ∧ receivedInspectionReport ∧ receivedDocumentedClaimFromRequestMunicipality

/-- Section 49. Identification and signed appointment proof on request, with obstruction prohibition. -/
def designationProofCompliant
    (requested identified producedClerkSignedAppointmentProof : Prop) : Prop :=
  requested → identified ∧ producedClerkSignedAppointmentProof

/-- Section 50. Good-faith protection against proceedings for official acts. -/
def designatedPersonGoodFaithImmunity
    (designatedUnder35 actsInExerciseOfFunctions goodFaith : Prop) : Prop :=
  designatedUnder35 ∧ actsInExerciseOfFunctions ∧ goodFaith

/-- Section 51. Interested owner review, service deadline, relief and stay on filing. -/
def reviewApplicationTimingGate
    (interestedOwner appliedAndServedWithinTwentyDays courtGrantedTimeRelief : Prop) : Prop :=
  interestedOwner ∧ (appliedAndServedWithinTwentyDays ∨ courtGrantedTimeRelief)

/-- Section 52. Season, adoption and publication dates, ordinary limits and qualified higher schedule by agreement. -/
def spreadingRestrictionAllowed
    (coveredMaterial prescribedSeason adoptedByFebruaryEnd publishedByMarchEnd validPriorAgreementForHigherSchedule : Prop) (restrictedDays longestConsecutiveRun : Nat) : Prop :=
  coveredMaterial ∧ prescribedSeason ∧ adoptedByFebruaryEnd ∧ publishedByMarchEnd ∧ ((restrictedDays ≤ 12 ∧ longestConsecutiveRun ≤ 3) ∨ validPriorAgreementForHigherSchedule)

/-- Section 53. Owner consent for municipal application on an immovable. -/
def municipalPesticideApplicationConsentGate
    (municipalityAppliesOnImmovable ownerConsented : Prop) : Prop :=
  municipalityAppliesOnImmovable ∧ ownerConsented

/-- Section 54. Owner consent for municipal planting and maintenance. -/
def municipalPlantingConsentGate
    (municipalityPlantsOrMaintainsPlantsOnImmovable ownerConsented : Prop) : Prop :=
  municipalityPlantsOrMaintainsPlantsOnImmovable ∧ ownerConsented

/-- Section 55. Sanitation by-laws cannot cover Food Products Act matters. -/
def sanitationBylawAuthority
    (sanitationSubject matterCoveredByFoodProductsAct : Prop) : Prop :=
  sanitationSubject ∧ ¬ matterCoveredByFoodProductsAct

/-- Section 56. Abatement or preventive work order after conviction and notice exception. -/
def postConvictionSanitationOrderAvailable
    (ownerOrOccupantConvictedUnderSanitationBylaw prosecutorGavePriorNotice partiesBeforeJudge : Prop) : Prop :=
  ownerOrOccupantConvictedUnderSanitationBylaw ∧ (prosecutorGavePriorNotice ∨ partiesBeforeJudge)

/-- Section 57. Formal notice of abatement or preventive work to owner or occupant. -/
def municipalSanitationNoticeAuthorized
    (municipalityNotesUnsanitaryCondition concernsImmovable sentToOwnerOrOccupant setsRemediationTime : Prop) : Prop :=
  municipalityNotesUnsanitaryCondition ∧ concernsImmovable ∧ sentToOwnerOrOccupant ∧ setsRemediationTime

/-- Section 58. Superior Court abatement or prevention order and separate immediate municipal remedy route. -/
def superiorCourtSanitationOrderAvailable
    (section57NoticeUnactedOnPastDeadline courtInImmovableDistrict applicationMade : Prop) : Prop :=
  section57NoticeUnactedOnPastDeadline ∧ courtInImmovableDistrict ∧ applicationMade

/-- Section 26. External provision serves the municipality's own territory. -/
def externalWaterAndSewerPowerApplies (exerciseOutsideTerritory providesWaterOrSewerService
    servesMunicipalTerritory : Prop) : Prop :=
  exerciseOutsideTerritory ∧ providesWaterOrSewerService ∧ servesMunicipalTerritory

/-- Section 27. Charges that do not depend on actual consumption remain payable. -/
def waterChargeDueDuringSuspension (otherwiseDue suspendedUnderSection27
    dependsOnActualConsumption : Prop) : Prop :=
  otherwiseDue ∧ suspendedUnderSection27 ∧ ¬ dependsOnActualConsumption

/-- Section 30. An application complete and compliant at tabling stays suspended
while prohibited unless the by-law ends the suspension. -/
def completeApplicationSuspensionContinues (substantiallyCompleteAndCompliantAtTabling
    remainsProhibited bylawEndsSuspension : Prop) : Prop :=
  substantiallyCompleteAndCompliantAtTabling ∧ remainsProhibited ∧ ¬ bylawEndsSuspension

/-- Section 36. The three qualifying drainage-ditch classes are alternatives. -/
def drainageDitchEligible (solelyDrainageOrIrrigation artificiallyCreated : Prop)
    (watershedAreaNumerator watershedAreaDenominator : Nat) : Prop :=
  solelyDrainageOrIrrigation ∨ artificiallyCreated ∨
    (0 < watershedAreaDenominator ∧ watershedAreaNumerator < 100 * watershedAreaDenominator)

def drainedAreaDiscrepancyAloneDoesNotEndMandate (discrepancyBasisPoints : Nat) : Prop :=
  discrepancyBasisPoints ≤ 1000

/-- Section 40. Use drained area when determinable, otherwise number of interested owners. -/
def drainageContributionBasisCompliant (drainedAreaBasisPossible usedDrainedArea
    usedInterestedOwnerCount : Prop) : Prop :=
  (drainedAreaBasisPossible ∧ usedDrainedArea) ∨
  (¬ drainedAreaBasisPossible ∧ usedInterestedOwnerCount)

/-- Section 49. Hindering a designated person in carrying out their functions is prohibited. -/
def obstructionProhibited (performedOfficialFunctions personHinderedDesignee : Prop) : Prop :=
  performedOfficialFunctions ∧ personHinderedDesignee

/-- Section 51. Filing stays enforcement until judgment. -/
def workDecisionStayedOnReview (applicationFiled judgeDecisionRendered : Prop) : Prop :=
  applicationFiled ∧ ¬ judgeDecisionRendered

/-- Section 52. Written request and a three-day rain period make issuance mandatory. -/
def spreadingAuthorizationRequired (properRequest rainForThreeConsecutiveDays : Prop) : Prop :=
  properRequest ∧ rainForThreeConsecutiveDays

/-- Section 58. Immediate municipal remedy authorized by the judge where the persons
concerned are unknown, unconfirmed or cannot be found. -/
def immediateMunicipalSanitationWorkAuthorized (ownerAndOccupantUnknownUnconfirmedOrUnlocated
    judgeAuthorized : Prop) : Prop :=
  ownerAndOccupantUnknownUnconfirmedOrUnlocated ∧ judgeAuthorized

end QuebecLaw.MunicipalPowers.Provisions036To070
