namespace QuebecLaw.RoadsideAdvertising.Provisions001To039

/-- P-44, s. 1. Minister-maintained highways and associated rest areas or lookouts, subject to exclusions. -/
def signWithinGeographicalScope (alongMaintainedHighway inOrNearAssociatedRestAreaOrLookout excludedSignClass : Prop) : Prop :=
  (alongMaintainedHighway ∨ inOrNearAssociatedRestAreaOrLookout) ∧ ¬ excludedSignClass

/-- P-44, s. 2. Territorial exclusions for municipalities governed by C-19 and reserves under the statutory term. -/
def territoryExcludedFromAct (municipalityGovernedByCitiesAndTownsAct reserveUnderStatutoryTerm : Prop) : Prop :=
  municipalityGovernedByCitiesAndTownsAct ∨ reserveUnderStatutoryTerm

/-- P-44, s. 3. Roadway is the portion ordinarily used for vehicular traffic. -/
def roadwayPartUnderAct (ordinarilyUsedByVehicularTraffic : Prop) : Prop :=
  ordinarilyUsedByVehicularTraffic

/-- P-44, s. 4. Default measurement starts at edge of roadway for a highway. -/
def ordinaryRoadwayMeasurementOriginApplies (measuringHighwayDistance contraryRuleSpecified : Prop) : Prop :=
  measuringHighwayDistance ∧ ¬ contraryRuleSpecified

/-- P-44, s. 5. Occupant-only commercial advertising exclusion and on-site agricultural exception. -/
def commercialChapterOnPremisesExclusion (qualifyingActivityOnPremises onlyOccupantAdvertising onSiteAgriculturalHarvestOrSaleSign : Prop) : Prop :=
  qualifyingActivityOnPremises ∧ onlyOccupantAdvertising ∧ ¬ onSiteAgriculturalHarvestOrSaleSign

/-- P-44, s. 6. Commercial signs within 300 metres prohibited in specified zones or signed curves. -/
def sensitiveHighwayLocationBar (visibleFromHighway commercial indicatedCrossingOrZone signedReducedSpeedCurve : Prop) (distanceMeters : Nat) : Prop :=
  visibleFromHighway ∧ commercial ∧ distanceMeters < 300 ∧ (indicatedCrossingOrZone ∨ signedReducedSpeedCurve)

/-- P-44, s. 7. Permit requirement near covered locations with subject-matter exceptions. -/
def commercialPermitRequired (commercial visible agriculturalHarvestOrSale immovableSaleOrLease : Prop) (distanceMeters : Nat) : Prop :=
  commercial ∧ visible ∧ distanceMeters < 300 ∧ ¬ agriculturalHarvestOrSale ∧ ¬ immovableSaleOrLease

/-- P-44, s. 8. Conformity, authorization, formalities and fees for permit issue or renewal. -/
def permitApplicationConditionsSatisfied (conformityEstablished requiredAuthorizationProved formalitiesMet feesPaid : Prop) : Prop :=
  conformityEstablished ∧ requiredAuthorizationProved ∧ formalitiesMet ∧ feesPaid

/-- P-44, s. 9. Minister may specify display deadline at issue. -/
def permitMaySpecifyDisplayDeadline (permitBeingIssuedByMinister : Prop) : Prop :=
  permitBeingIssuedByMinister

/-- P-44, s. 10. Revocation grounds based on deadline, removal or destruction. -/
def displayStatusRevocationGround (missedFixedDeadline signRemovedOrDestroyed : Prop) : Prop :=
  missedFixedDeadline ∨ signRemovedOrDestroyed

/-- P-44, s. 10.1. Revoked permit holder can contest within 30 days of notice. -/
def revocationContestTimely (daysSinceNotification : Nat) (holderWhosePermitRevoked : Prop) : Prop :=
  holderWhosePermitRevoked ∧ daysSinceNotification ≤ 30

/-- P-44, s. 11. Display panel and identification plate solidly attached to dedicated structure. -/
def panelAndPlateAttachmentSatisfied (panelAffixed plateAffixed structureErectedForPurpose : Prop) : Prop :=
  panelAffixed ∧ plateAffixed ∧ structureErectedForPurpose

/-- P-44, s. 12. Construction, erection and maintenance subject to statutory and regulatory standards. -/
def advertisingConstructionComplianceSatisfied (divisionStandardsMet regulatoryStandardsMet : Prop) : Prop :=
  divisionStandardsMet ∧ regulatoryStandardsMet

/-- P-44, s. 13. Base setback for ordinary highways and autoroutes. -/
def defaultPrimarySetbackSatisfied (autoroute : Bool) (distanceMeters : Nat) : Prop :=
  distanceMeters ≥ (if autoroute then 75 else 30)

/-- P-44, s. 14. Agricultural and on-property sale or lease setback exceptions. -/
def agriculturalOrImmovableSetbackExceptionApplies (agriculturalSign inHarvestSeason propertySaleOrLease displayedOnProperty : Prop) (rightOfWayDistanceMeters signsAtHarvestPlace : Nat) : Prop :=
  (agriculturalSign ∧ inHarvestSeason ∧ 1 ≤ rightOfWayDistanceMeters ∧ signsAtHarvestPlace ≤ 2) ∨ (propertySaleOrLease ∧ displayedOnProperty)

/-- P-44, s. 15. Stepped sign height ceilings at 30, 60 and 90 metres. -/
def heightLimitSatisfied (distanceCentimeters heightCentimeters : Nat) : Prop :=
  heightCentimeters ≤ (if distanceCentimeters < 3000 then 300 else if distanceCentimeters < 6000 then 550 else if distanceCentimeters < 9000 then 1100 else 1600)

/-- P-44, s. 16. Fifteen-day removal rule for covered event signs. -/
def eventSignRemovalTimely (daysAfterEvent : Nat) : Prop :=
  daysAfterEvent ≤ 15

/-- P-44, s. 17. Authorization required within rest areas and lookouts. -/
def unauthorizedRestAreaSignProhibited (insideRestAreaOrLookout maintenanceAuthorityAuthorized : Prop) : Prop :=
  insideRestAreaOrLookout ∧ ¬ maintenanceAuthorityAuthorized

/-- P-44, s. 18. Concealment duty with goods pickup or delivery exception. -/
def parkedVehicleAdvertisingMustBeConcealed (stoppedOnVacantLandOrField pickupOrDelivery : Prop) (distanceMeters : Nat) : Prop :=
  stoppedOnVacantLandOrField ∧ distanceMeters < 300 ∧ ¬ pickupOrDelivery

/-- P-44, s. 19. Lighting that interferes with vision or otherwise endangers users prohibited. -/
def unsafeLightingProhibited (interferesWithVision otherwiseEndangersSafety : Prop) : Prop :=
  interferesWithVision ∨ otherwiseEndangersSafety

/-- P-44, s. 20. Written authorization and reasonable time for sign inspection entry. -/
def privateLandInspectionEntryGate (writtenMinisterialAuthorization reasonableTime inspectionPurpose : Prop) : Prop :=
  writtenMinisterialAuthorization ∧ reasonableTime ∧ inspectionPurpose

/-- P-44, s. 21. Prohibits hindrance of inspector or surveyor performing duties. -/
def inspectionHindranceProhibited (coveredInspectorOrAccompanyingSurveyor performingDuties hindered : Prop) : Prop :=
  coveredInspectorOrAccompanyingSurveyor ∧ performingDuties ∧ hindered

/-- P-44, s. 22. Government may regulate construction, erection and maintenance standards. -/
def governmentSignStandardsRegulationScope (setsConstructionErectionOrMaintenanceStandards : Prop) : Prop :=
  setsConstructionErectionOrMaintenanceStandards

/-- P-44, s. 23. Fine for specified permit contraventions. -/
def permitContraventionFineWithinBounds (section7Contravention failureUnderSection10AfterRevocation : Prop) (dollars : Nat) : Prop :=
  (section7Contravention ∨ failureUnderSection10AfterRevocation) ∧ 300 ≤ dollars ∧ dollars ≤ 600

/-- P-44, s. 24. Fine for the first statutory fine tier. -/
def sensitiveDisplayFineWithinBounds (contraventionOfSection6Or17p3 : Prop) (dollars : Nat) : Prop :=
  contraventionOfSection6Or17p3 ∧ 300 ≤ dollars ∧ dollars ≤ 600

/-- P-44, s. 25. Fine for prohibited lighting installation. -/
def illegalLightingFineWithinBounds (installedOrCausedLightingUnderSection19Contravention : Prop) (dollars : Nat) : Prop :=
  installedOrCausedLightingUnderSection19Contravention ∧ 300 ≤ dollars ∧ dollars ≤ 600

/-- P-44, s. 26. Fine for vehicle owner’s concealment breach. -/
def vehicleAdvertisingFineWithinBounds (vehicleOwnerFailedConcealmentDuty : Prop) (dollars : Nat) : Prop :=
  vehicleOwnerFailedConcealmentDuty ∧ 200 ≤ dollars ∧ dollars ≤ 500

/-- P-44, s. 27. Fine for excess event signs or delayed removal. -/
def eventSignFineWithinBounds (excessNumberContravention overdueRemovalContravention : Prop) (dollars : Nat) : Prop :=
  (excessNumberContravention ∨ overdueRemovalContravention) ∧ 50 ≤ dollars ∧ dollars ≤ 100

/-- P-44, s. 28. Commercial permit holder liable for keeping a nonconforming sign or lighting. -/
def commercialPermitHolderRetentionLiability (permitHolder unlawfulCommercialSignOrLighting keepsWithoutConforming : Prop) : Prop :=
  permitHolder ∧ unlawfulCommercialSignOrLighting ∧ keepsWithoutConforming

/-- P-44, s. 29. Fifteen-day remediation or removal duty after service. -/
def postConvictionRemediationTimely (daysAfterJudgmentService : Nat) (conformed removalRequired removed : Prop) : Prop :=
  daysAfterJudgmentService ≤ 15 ∧ ((¬ removalRequired ∧ conformed) ∨ (removalRequired ∧ removed))

/-- P-44, s. 30. Judge may authorize removal after compliance period. -/
def ministerialRemovalOrderScope (judgePronouncesConviction removalAfterSection29Period : Prop) : Prop :=
  judgePronouncesConviction ∧ removalAfterSection29Period

/-- P-44, s. 31. Separate offences by day or partial day for qualifying continued noncompliance. -/
def dailyOffencesRuleApplies (continuingSection29Paragraph2Offence moreThanOneDay : Prop) : Prop :=
  continuingSection29Paragraph2Offence ∧ moreThanOneDay

/-- P-44, s. 33. Three-year conformity duty following specified highway change or designation. -/
def threeYearConformityDutyTriggered (originallyConforming changesCauseNonconformity : Prop) : Prop :=
  originallyConforming ∧ changesCauseNonconformity

/-- P-44, s. 36. Covered legacy commercial signs require permit application within 18 months from September 15, 1989. -/
def legacyCommercialPermitApplicationDeadlineApplies (formerlyConformingUnderListedAct presentlyNonconforming commercialSign : Prop) : Prop :=
  formerlyConformingUnderListedAct ∧ presentlyNonconforming ∧ commercialSign

/-- P-44, s. 37. Minister of Transport administers Act. -/
def ministerResponsibleForAdministration (isMinisterOfTransport : Prop) : Prop :=
  isMinisterOfTransport

end QuebecLaw.RoadsideAdvertising.Provisions001To039
