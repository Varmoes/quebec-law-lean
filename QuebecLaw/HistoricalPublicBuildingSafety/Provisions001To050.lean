namespace QuebecLaw.HistoricalPublicBuildingSafety.Provisions001To050

/-- S-3, s. 1. -/
def publicBuildingOwnerDefined (verifiedHistoricalApplicability : Prop) (listedBuilding ownerTenantOccupantOrAgent : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (listedBuilding ∧ ownerTenantOccupantOrAgent)

/-- S-3, s. 2. -/
def selectedPublicBuildingClassifications
    (verifiedHistoricalApplicability : Prop) (isRoomingHouse isApartmentHouse isOfficeBuilding isStore : Prop) (rooms stories apartments floorAreaSquareMetres : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ ((isRoomingHouse ∧
    10 ≤ rooms) ∨ (isApartmentHouse ∧ 2 < stories ∧ 8 < apartments) ∨ (isOfficeBuilding ∧ 2 < stories) ∨ (isStore ∧ 300 < floorAreaSquareMetres))

/-- S-3, s. 3. -/
def listedBuildingSubjectToAct (verifiedHistoricalApplicability : Prop) (section2PublicBuilding regulatoryRestrictionApplies : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (section2PublicBuilding ∧ ¬ regulatoryRestrictionApplies)

/-- S-3, s. 4. -/
def publicBuildingPermitGate
    (verifiedHistoricalApplicability : Prop) (coveredWork inspectorPermitIssued plansAndSpecificationsConfirmedCompliant : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredWork → (inspectorPermitIssued ∧ plansAndSpecificationsConfirmedCompliant))

/-- S-3, s. 5. -/
def federalRailwayStationExemptFromSection4
    (verifiedHistoricalApplicability : Prop) (stationOfRailwayWithinFederalLegislativeJurisdiction : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (stationOfRailwayWithinFederalLegislativeJurisdiction)

/-- S-3, s. 6. -/
def publicBuildingIncidentNotificationTimely
    (verifiedHistoricalApplicability : Prop) (fireOrAccidentInPublicBuilding writtenNoticeSentToInspector : Prop) (hoursAfterOccurrence : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (fireOrAccidentInPublicBuilding ∧ writtenNoticeSentToInspector ∧ hoursAfterOccurrence ≤ 48)

/-- S-3, s. 7. -/
def inspectorAppointmentCompliant
    (verifiedHistoricalApplicability : Prop) (appointedUnderPublicServiceAct forStatutoryEnforcement : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (appointedUnderPublicServiceAct ∧ forStatutoryEnforcement)

/-- S-3, s. 9. -/
def inspectorInquiryAttendanceAvailable
    (verifiedHistoricalApplicability : Prop) (qualifiedFireOrCoronerInquiry incidentInPublicBuilding questioningToAscertainCause : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (qualifiedFireOrCoronerInquiry ∧ incidentInPublicBuilding ∧ questioningToAscertainCause)

/-- S-3, s. 10. -/
def inspectorEntryEntitlement
    (verifiedHistoricalApplicability : Prop) (inspectorPerformingDuties publicBuilding qualifyingIdentificationPresented : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (inspectorPerformingDuties ∧ publicBuilding ∧ qualifyingIdentificationPresented)

/-- S-3, s. 10.1. -/
def civilServantInspectionDelegationAvailable
    (verifiedHistoricalApplicability : Prop) (recipientCivilServant ministerGrantedInspectorPowers : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (recipientCivilServant ∧ ministerGrantedInspectorPowers)

/-- S-3, s. 12. -/
def publicBuildingCoreSafetyDutiesSatisfied
    (verifiedHistoricalApplicability : Prop) (lifeProtectedAgainstAccidents promptEasyExitMeansProvided : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (lifeProtectedAgainstAccidents ∧ promptEasyExitMeansProvided)

/-- S-3, s. 33. -/
def noncomplianceEventRestrictionApplies
    (verifiedHistoricalApplicability : Prop) (ownerLesseeOrAgentFailedInspectorNotice coveredTheatreOrAmusementHall : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (ownerLesseeOrAgentFailedInspectorNotice ∧ coveredTheatreOrAmusementHall)

/-- S-3, s. 34. -/
def demolitionCostSecuredByLegalHypothec
    (verifiedHistoricalApplicability : Prop) (coveredDamagedOrDangerousBuilding inspectorOrderedDemolition ownerRefusedOrNeglected demolitionAtOwnersExpense : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredDamagedOrDangerousBuilding ∧
    inspectorOrderedDemolition ∧ ownerRefusedOrNeglected ∧ demolitionAtOwnersExpense)

/-- S-3, s. 35. -/
def publicBuildingOwnerFineWithinRange
    (verifiedHistoricalApplicability : Prop) (classifiedOwnerOffence : Prop) (naturalPerson repeatConviction : Bool) (fineDollars : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (classifiedOwnerOffence ∧
    (match naturalPerson, repeatConviction with
    | true, false => 275 ≤ fineDollars ∧ fineDollars ≤ 625
    | true, true => 550 ≤ fineDollars ∧ fineDollars ≤ 1225
    | false, false => 625 ≤ fineDollars ∧ fineDollars ≤ 1225
    | false, true => 1225 ≤ fineDollars ∧ fineDollars ≤ 2450))

/-- S-3, s. 36. -/
def inspectorObstructionOffence
    (verifiedHistoricalApplicability : Prop) (publicBuildingOwner hinderedOrObstructedInspectorInFunctions : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (publicBuildingOwner ∧ hinderedOrObstructedInspectorInFunctions)

/-- S-3, s. 36.1. -/
def seriousSafetyEndangermentFineWithinRange
    (verifiedHistoricalApplicability : Prop) (classifiedDirectSeriousEndangermentOffence : Prop) (naturalPerson repeatConviction : Bool) (fineDollars : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (classifiedDirectSeriousEndangermentOffence ∧
    (match naturalPerson, repeatConviction with
    | true, false => 800 ≤ fineDollars ∧ fineDollars ≤ 1850
    | true, true => 1600 ≤ fineDollars ∧ fineDollars ≤ 3675
    | false, false => 1850 ≤ fineDollars ∧ fineDollars ≤ 3675
    | false, true => 3675 ≤ fineDollars ∧ fineDollars ≤ 7325))

/-- S-3, s. 36.2. -/
def continuingOffenceCount
    (verifiedHistoricalApplicability : Prop) (coveredContinuingOffence : Prop) (daysWithOffence countedOffences : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredContinuingOffence ∧ 1 < daysWithOffence ∧ countedOffences = daysWithOffence)

/-- S-3, s. 36.3. -/
def participationInEntityOffence
    (verifiedHistoricalApplicability : Prop) (entityOffenceUnder35Or361 coveredDirectorOfficerEmployeeOrRepresentative authorizedPermittedOrAcquiesced knewOrShouldHaveKnownProbableResult : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (entityOffenceUnder35Or361 ∧
    coveredDirectorOfficerEmployeeOrRepresentative ∧ authorizedPermittedOrAcquiesced ∧ knewOrShouldHaveKnownProbableResult)

/-- S-3, s. 37. -/
def penalProceedingTimely
    (verifiedHistoricalApplicability : Prop) (withinYearOfProsecutorAwareness noMoreThanFiveYearsSinceCommission : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (withinYearOfProsecutorAwareness ∧ noMoreThanFiveYearsSinceCommission)

/-- S-3, s. 39. -/
def coveredHealthInstitutionSafetyRuleJointRecommendation
    (verifiedHistoricalApplicability : Prop) (regulationConcernsSpecifiedInstitution recommendedByBothMinisters : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (regulationConcernsSpecifiedInstitution → recommendedByBothMinisters)

/-- S-3, s. 40. -/
def pre1908MeasuresContinue (verifiedHistoricalApplicability : Prop) (madeUnderLawBefore1908April25 contraryDecisionUnderAct : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (madeUnderLawBefore1908April25 ∧ ¬ contraryDecisionUnderAct)

/-- S-3, s. 41. -/
def inspectorDefectNoticeAvailable
    (verifiedHistoricalApplicability : Prop) (inspectorConsidersAppropriate defectsIdentified periodFixedForCompliance : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (inspectorConsidersAppropriate ∧ defectsIdentified ∧ periodFixedForCompliance)

/-- S-3, s. 42. -/
def ministerSafetyInterventionAvailable (verifiedHistoricalApplicability : Prop) (publicBuildingOwnerNoncompliance : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (publicBuildingOwnerNoncompliance)

/-- S-3, s. 42.1. -/
def urgentOrderObservationsAvailable
    (verifiedHistoricalApplicability : Prop) (orderNotifiedWithoutPriorNotice inspectorAssessedUrgencyOrIrreparableDamage withinOrderObservationPeriod : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (orderNotifiedWithoutPriorNotice ∧
    inspectorAssessedUrgencyOrIrreparableDamage ∧ withinOrderObservationPeriod)

/-- S-3, s. 44. -/
def archivedAdministeringOffice (verifiedHistoricalApplicability : Prop) (ministerOfLabour : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (ministerOfLabour)

end QuebecLaw.HistoricalPublicBuildingSafety.Provisions001To050
