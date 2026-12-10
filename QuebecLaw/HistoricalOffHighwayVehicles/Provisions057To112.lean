namespace QuebecLaw.HistoricalOffHighwayVehicles.Provisions057To112

/-- Historical applicability of this archived text must be independently verified. -/
structure HistoricalContext where
  applicableVersionVerified : Prop

/-- V-1.2, s. 21.9. Passenger capacity follows manufacturer-installed seat belts. -/
def passengerCapacitySatisfied (historical : HistoricalContext) (passengers beltedManufacturerSeats : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (passengers ≤ beltedManufacturerSeats)

/-- V-1.2, s. 21.10. Winter track conversion conditions for quad bikes. -/
def winterTracksConditionsSatisfied (historical : HistoricalContext) (winterDesign replacesAllTiresOrWheels designedForQuad attachedAsManufacturerDirects : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (winterDesign ∧ replacesAllTiresOrWheels ∧ designedForQuad ∧ attachedAsManufacturerDirects)

/-- V-1.2, s. 22. One sleigh or trailer maximum. -/
def towedUnitsWithinLimit (historical : HistoricalContext) (units : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (units ≤ 1)

/-- V-1.2, s. 23. Protective gear and enclosed passenger eye protection exception. -/
def requiredProtectiveGearWorn (historical : HistoricalContext) (footwear helmet visor glasses closedSleighOrTrailerPassenger otherPrescribedEquipment : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (footwear ∧ helmet ∧ (visor ∨ glasses ∨ closedSleighOrTrailerPassenger) ∧ otherPrescribedEquipment)

/-- V-1.2, s. 23.1. Unsafe riding positions and movement prohibitions. -/
def unsafeRidingProhibited (historical : HistoricalContext) (hangsOnOrIsPulledOrPushedByMovingVehicle ridesOutsidePassengerSeat : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (hangsOnOrIsPulledOrPushedByMovingVehicle ∨ ridesOutsidePassengerSeat)

/-- V-1.2, s. 24. Onboard alcohol consumption prohibition. -/
def onboardAlcoholConsumptionProhibited (historical : HistoricalContext) (inOrOnVehicleOrTowedUnit consumesAlcohol : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (inOrOnVehicleOrTowedUnit ∧ consumesAlcohol)

/-- V-1.2, s. 25. Operator complies with signs and applicable officer orders. -/
def operatorObedienceSatisfied (historical : HistoricalContext) (compliesWithApplicableSigns obeysApplicableOrders : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (compliesWithApplicableSigns ∧ obeysApplicableOrders)

/-- V-1.2, s. 26. Protection of statutory signs. -/
def signInterferenceProhibited (historical : HistoricalContext) (lawfullyErected concealedRemovedMovedOrDamaged : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (lawfullyErected ∧ concealedRemovedMovedOrDamaged)

/-- V-1.2, s. 27. Default speed ceilings by vehicle class. -/
def defaultSpeedWithinLimit (historical : HistoricalContext) (snowmobile : Bool) (kmh : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (kmh ≤ (if snowmobile then 70 else 50))

/-- V-1.2, s. 27.1. Strict distance thresholds for permitted traffic near protected places. -/
def protectedPlaceSpeedWithinLimit (historical : HistoricalContext) (distanceMeters speedKmh : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (if distanceMeters < 30 then speedKmh ≤ 30 else distanceMeters < 100 → speedKmh ≤ 50)

/-- V-1.2, s. 28. White front and red rear lights must be on during operation. -/
def ordinaryVehicleLightingSatisfied (historical : HistoricalContext) (headlightsOn tailLightOn : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (headlightsOn ∧ tailLightOn)

/-- V-1.2, s. 28.1. Restriction on lit headlights on roofs or protective structures at specified places. -/
def coveredRoofHeadlightUseProhibited (historical : HistoricalContext) (recreationalVehicle coveredLocation roofOrProtectiveStructureHeadlightOn : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (recreationalVehicle ∧ coveredLocation ∧ roofOrProtectiveStructureHeadlightOn)

/-- V-1.2, s. 29. Condition requirement for lighting, reflectors and mirrors. -/
def ordinaryVisibilityEquipmentConditionSatisfied (historical : HistoricalContext) (lightsReflectorsMirrorsProperlyMaintained : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (lightsReflectorsMirrorsProperlyMaintained)

/-- V-1.2, s. 30. Ordinary drive-right rule. -/
def ordinaryRightSideDrivingSatisfied (historical : HistoricalContext) (asFarRightAsPracticable : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (asFarRightAsPracticable)

/-- V-1.2, s. 31. Safe following distance in context. -/
def followingDistanceDutySatisfied (historical : HistoricalContext) (distanceSafeUnderConditions : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (distanceSafeUnderConditions)

/-- V-1.2, s. 32. Yielding to sufficiently close oncoming traffic at left turn. -/
def leftTurnYieldRequired (historical : HistoricalContext) (leftTurnOntoTwoWayWay closeOncomingTraffic : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (leftTurnOntoTwoWayWay ∧ closeOncomingTraffic)

/-- V-1.2, s. 33. Trail restriction scope and public road exclusion. -/
def ordinaryTrailUseRestrictionApplies (historical : HistoricalContext) (section15Trail onPublicRoadNegotiablePortion : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (section15Trail ∧ ¬ onPublicRoadNegotiablePortion)

/-- V-1.2, s. 33.1. Certain engine classes require ministerial permission at listed places. -/
def ministerialEnginePermissionRequired (historical : HistoricalContext) (inListedPlace hasFourStrokeOrDirectInjectionTwoStroke : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (inListedPlace ∧ ¬ hasFourStrokeOrDirectInjectionTwoStroke)

/-- V-1.2, s. 34. Trail damage, obstruction and interference prohibited. -/
def trailInterferenceProhibited (historical : HistoricalContext) (damagesTrail obstructsTrail interferesWithTraffic : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (damagesTrail ∨ obstructsTrail ∨ interferesWithTraffic)

/-- V-1.2, s. 35. Blue warning light restriction. -/
def blueWarningLightOnlyForPeaceOfficerUse (historical : HistoricalContext) (blueWarningLights usedByPeaceOfficer : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (blueWarningLights → usedByPeaceOfficer)

/-- V-1.2, s. 35.1. Officer warning light operation conditions. -/
def officerWarningLightOperationAllowed (historical : HistoricalContext) (coveredOfficer inPerformanceOfDuties circumstancesRequireUse : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (coveredOfficer ∧ inPerformanceOfDuties ∧ circumstancesRequireUse)

/-- V-1.2, s. 36. Dangerous action or speed prohibited. -/
def dangerousUseProhibited (historical : HistoricalContext) (vehicleInUseOrTowing dangerToPersonsOrProperty : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (vehicleInUseOrTowing ∧ dangerToPersonsOrProperty)

/-- V-1.2, s. 37. Appointment or qualified recruitment routes to trail security officer status. -/
def trailSecurityOfficerQualified (historical : HistoricalContext) (appointedInspectorOrInvestigator recruitedByClubOrAssociation meetsRegulatoryConditions : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (appointedInspectorOrInvestigator ∨ (recruitedByClubOrAssociation ∧ meetsRegulatoryConditions))

/-- V-1.2, s. 38. Official compliance context for peace officer powers. -/
def peaceOfficerVerificationContext (historical : HistoricalContext) (peaceOfficer performingDuties compliancePurpose : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (peaceOfficer ∧ performingDuties ∧ compliancePurpose)

/-- V-1.2, s. 39. Statutory seizure threshold during compliance verification. -/
def evidenceSeizureLegalGate (historical : HistoricalContext) (peaceOfficer verification reasonableGrounds itemMayBeEvidence : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (peaceOfficer ∧ verification ∧ reasonableGrounds ∧ itemMayBeEvidence)

/-- V-1.2, s. 40. Owner pays actual custody costs to recover vehicle. -/
def recoveryOfImpoundedVehicleCostGate (historical : HistoricalContext) (actualCostsPaidToCustodian : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (actualCostsPaidToCustodian)

/-- V-1.2, s. 41. Restriction on trail security officer arrest or search. -/
def trailSecurityOfficerArrestOrSearchBar (historical : HistoricalContext) (trailSecurityOfficer proposesArrestOrSearch : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (trailSecurityOfficer ∧ proposesArrestOrSearch)

/-- V-1.2, s. 42. Officer must identify and show credentials on request. -/
def officerCredentialsRequiredOnRequest (historical : HistoricalContext) (peaceOfficerOrTrailSecurityOfficer requestMade : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (peaceOfficerOrTrailSecurityOfficer ∧ requestMade)

/-- V-1.2, s. 43. Official information disclosure limited to statutory purposes. -/
def trailOfficerDisclosureBar (historical : HistoricalContext) (learnedInPerformanceOfDuties disclosureForActPurposes : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (learnedInPerformanceOfDuties ∧ ¬ disclosureForActPurposes)

/-- V-1.2, s. 44. Good-faith official acts protected from action. -/
def officerGoodFaithActionBar (historical : HistoricalContext) (coveredOfficer officialActInPerformingDuties goodFaith : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (coveredOfficer ∧ officialActInPerformingDuties ∧ goodFaith)

/-- V-1.2, s. 45. Clerk or subordinate notifies SAAQ of section 19 conviction. -/
def convictionNoticeRequired (historical : HistoricalContext) (section19Conviction : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (section19Conviction)

/-- V-1.2, s. 45.1. Procedure covers specified harm where no action under Act available. -/
def complaintProcedureSubjectGate (historical : HistoricalContext) (coveredDisturbanceOrContaminantDamage legalActionAvailableUnderAct : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (coveredDisturbanceOrContaminantDamage ∧ ¬ legalActionAvailableUnderAct)

/-- V-1.2, s. 45.2. Mediation request available from day 30 after complaint if no settlement. -/
def mediationRequestAvailable (historical : HistoricalContext) (noAgreement : Prop) (daysSinceComplaint : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (noAgreement ∧ 30 ≤ daysSinceComplaint)

/-- V-1.2, s. 45.3. Parties pay for meetings beyond funded limit. -/
def partiesPayExtraMediationMeetings (historical : HistoricalContext) (continuedByPartyDecision coveredMeetingLimitExceeded : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (continuedByPartyDecision ∧ coveredMeetingLimitExceeded)

/-- V-1.2, s. 45.4. Mediator may give opinion and recommendations if dispute persists. -/
def mediatorMayGiveOpinion (historical : HistoricalContext) (disputePersists : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (disputePersists)

/-- V-1.2, s. 45.5. Attendance at mediation sessions. -/
def mediationSessionPresenceSatisfied (historical : HistoricalContext) (bothPartiesPresent mediatorPresent : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (bothPartiesPresent ∧ mediatorPresent)

/-- V-1.2, s. 45.6. Parties must attend mediator-called initial session. -/
def initialSessionAttendanceRequired (historical : HistoricalContext) (mediatorCalledInitialSession : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (mediatorCalledInitialSession)

/-- V-1.2, s. 45.7. Mediator consults parties before fixing rules and schedule. -/
def mediatorRuleSettingConsultationGate (historical : HistoricalContext) (consultedParties : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (consultedParties)

/-- V-1.2, s. 45.8. Sixty-day default duration with agreement exception. -/
def mediationDurationAllowed (historical : HistoricalContext) (daysSinceAppointment : Nat) (partiesAgreedToDifferentDuration : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (daysSinceAppointment ≤ 60 ∨ partiesAgreedToDifferentDuration)

/-- V-1.2, s. 45.9. Mediator sends report to Minister and parties, plus signed agreement if any to Minister. -/
def mediationReportDistributionSatisfied (historical : HistoricalContext) (reportSentToMinister reportSentToParties signedAgreementCopiedIfAny : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (reportSentToMinister ∧ reportSentToParties ∧ signedAgreementCopiedIfAny)

/-- V-1.2, s. 45.10. Mediation evidence excluded in covered forums without parties’ consent. -/
def mediationEvidenceBar (historical : HistoricalContext) (saidOrWrittenDuringSession coveredForum allPartiesConsented : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (saidOrWrittenDuringSession ∧ coveredForum ∧ ¬ allPartiesConsented)

/-- V-1.2, s. 45.11. Documents in mediation record inaccessible despite statutory access provision. -/
def mediationRecordAccessBar (historical : HistoricalContext) (documentContainedInMediationRecord : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (documentContainedInMediationRecord)

/-- V-1.2, s. 45.12. Good-faith official mediator acts or omissions protected. -/
def mediatorGoodFaithProceedingBar (historical : HistoricalContext) (actOrOmissionInOffice goodFaith : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (actOrOmissionInOffice ∧ goodFaith)

/-- V-1.2, s. 45.13. Arbitration request window if mediation failed. -/
def arbitrationRequestAvailable (historical : HistoricalContext) (noMediationAgreement : Prop) (daysSinceReportFiled : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (noMediationAgreement ∧ 30 ≤ daysSinceReportFiled ∧ daysSinceReportFiled ≤ 120)

/-- V-1.2, s. 45.14. Arbitral remedy purpose and damages bar. -/
def arbitrationRemedyWithinScope (historical : HistoricalContext) (remediesNeighbourhoodDisturbance stopsContaminantDamage awardsDamages : Prop) : Prop :=
  historical.applicableVersionVerified ∧ ((remediesNeighbourhoodDisturbance ∨ stopsContaminantDamage) ∧ ¬ awardsDamages)

/-- V-1.2, s. 45.15. Arbitrator decides questions of fact within jurisdiction. -/
def arbitratorMayDecideFact (historical : HistoricalContext) (withinJurisdiction questionOfFact : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (withinJurisdiction ∧ questionOfFact)

/-- V-1.2, s. 45.16. Ordinary review and injunction bar with jurisdiction exception. -/
def reviewOrInjunctionBar (historical : HistoricalContext) (againstArbitratorInOfficialCapacity reviewOrInjunction jurisdictionQuestion : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (againstArbitratorInOfficialCapacity ∧ reviewOrInjunction ∧ ¬ jurisdictionQuestion)

/-- V-1.2, s. 45.17. Listed and cross-referenced civil procedure provisions apply with necessary modifications. -/
def civilProcedureRulesApplyWithAdaptations (historical : HistoricalContext) (arbitrationUnderChapter provisionListedOrCrossReferenced : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (arbitrationUnderChapter ∧ provisionListedOrCrossReferenced)

/-- V-1.2, s. 46. Government may extend Act to designated off-highway motor vehicles by regulation. -/
def governmentMayDesignateVehicleClass (historical : HistoricalContext) (offHighwayMotorVehicle designationByGovernmentRegulation : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (offHighwayMotorVehicle ∧ designationByGovernmentRegulation)

/-- V-1.2, s. 47. Ministerial regulatory authority on maintained highways. -/
def ministerialHighwayPermissionScope (historical : HistoricalContext) (highwayMaintainedByMinister regulatoryVehicleClassPermission : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (highwayMaintainedByMinister ∧ regulatoryVehicleClassPermission)

/-- V-1.2, s. 47.1. Three-year pilot cap and two-year justified extension cap. -/
def pilotPeriodWithinLimits (historical : HistoricalContext) (originalYears extensionYears : Nat) (extensionNecessaryInMinisterView : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (originalYears ≤ 3 ∧ extensionYears ≤ 2 ∧ (0 < extensionYears → extensionNecessaryInMinisterView))

/-- V-1.2, s. 47.2. Copy of regional hours by-law sent within 15 days. -/
def regionalHoursBylawTransmissionTimely (historical : HistoricalContext) (daysSincePassed : Nat) : Prop :=
  historical.applicableVersionVerified ∧ (daysSincePassed ≤ 15)

/-- V-1.2, s. 48. Public meeting required before distance by-law adoption. -/
def distanceBylawMeetingRequired (historical : HistoricalContext) (localBylawUnderDistanceParagraph : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (localBylawUnderDistanceParagraph)

/-- V-1.2, s. 49. Private road or trail sign restrictions subject to regulatory conditions. -/
def signPowerSubjectToRegulation (historical : HistoricalContext) (coveredPrivateRoadOrTrailRestrictionOrLowerSpeed regulatoryConditionsMet : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (coveredPrivateRoadOrTrailRestrictionOrLowerSpeed ∧ regulatoryConditionsMet)

/-- V-1.2, s. 49.1. Vehicle owners pay statutory contribution at registration or applicable payment point. -/
def vehicleOwnerContributionRequired (historical : HistoricalContext) (offHighwayVehicleOwner : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (offHighwayVehicleOwner)

/-- V-1.2, s. 49.2. Regulation may vary contribution by vehicle characteristics. -/
def contributionMayVaryByVehicleCharacteristics (historical : HistoricalContext) (setByGovernmentRegulation variationByTypeMassOrOtherMechanicalOrPhysicalFeature : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (setByGovernmentRegulation ∧ variationByTypeMassOrOtherMechanicalOrPhysicalFeature)

end QuebecLaw.HistoricalOffHighwayVehicles.Provisions057To112
