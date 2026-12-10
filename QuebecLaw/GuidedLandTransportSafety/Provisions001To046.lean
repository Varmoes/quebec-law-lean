namespace QuebecLaw.GuidedLandTransportSafety.Provisions001To046


/-- Section 1. Defines covered railway crossing with public highway or qualifying private road. -/
def levelCrossingDefinitionGate
    (railwayIntersection publicHighway privateRoadOpenToGeneralVehicularTraffic : Prop) : Prop :=
  railwayIntersection ∧ (publicHighway ∨ privateRoadOpenToGeneralVehicularTraffic)

/-- Section 2. Four activities count as construction work. -/
def constructionWorkDefinitionGate
    (foundation erection alteration demolition : Prop) : Prop :=
  foundation ∨ erection ∨ alteration ∨ demolition

/-- Section 3. Act binds Government, departments and State mandatary bodies. -/
def stateBoundByAct
    (government department stateMandataryBody : Prop) : Prop :=
  government ∨ department ∨ stateMandataryBody

/-- Section 4. Construction division exemptions, including strict under-two-kilometre limb. Separate Québec Network declaration and Chapter V powers remain applicable as specified. -/
def constructionDivisionExcluded
    (coveredMetro coveredQuebecNetwork coveredMobiliteRailProject noCrossingOrJunction : Prop) (metres : Nat) : Prop :=
  coveredMetro ∨ coveredQuebecNetwork ∨ coveredMobiliteRailProject ∨ (noCrossingOrJunction ∧ metres < 2000)

/-- Section 5. Prior statutory announcement where required and ministerial approval of a departure from recognized standards. -/
def constructionCommencementGate
    (announcementRequired announcedAsRequired departureFromRecognizedStandards ministerApproval : Prop) : Prop :=
  (announcementRequired → announcedAsRequired) ∧ (departureFromRecognizedStandards → ministerApproval)

/-- Section 6. Required published notice content and document access information. -/
def constructionAnnouncementContents
    (publicationAsPrescribed natureAndSite proposerNameAndAddress whereToConsult periodForObjections : Prop) : Prop :=
  publicationAsPrescribed ∧ natureAndSite ∧ proposerNameAndAddress ∧ whereToConsult ∧ periodForObjections

/-- Section 7. Minister may extend objection period for proposed work. -/
def ministerMayExtendObjectionPeriod
    (decisionByTransportMinister proposedWorkObjectionPeriod : Prop) : Prop :=
  decisionByTransportMinister ∧ proposedWorkObjectionPeriod

/-- Section 8. Interested person may object to announced works for perceived safety prejudice. -/
def interestedPartyObjectionGate
    (interestedParty announcedConstruction considersPersonalOrPropertySafetyPrejudiced : Prop) : Prop :=
  interestedParty ∧ announcedConstruction ∧ considersPersonalOrPropertySafetyPrejudiced

/-- Section 9. Written, reasoned objection served before deadline and transmitted with proof. -/
def objectionSubmissionGate
    (written specifiesInterestAndReasons properlyServedBeforeExpiry ministerReceivesProof : Prop) : Prop :=
  written ∧ specifiesInterestAndReasons ∧ properlyServedBeforeExpiry ∧ ministerReceivesProof

/-- Section 10. Minister may dismiss when prompted and statutory ground exists. -/
def summaryObjectionDismissalGate
    (proposerApplies noEvidentInterest objectionDilatory : Prop) : Prop :=
  proposerApplies ∧ (noEvidentInterest ∨ objectionDilatory)

/-- Section 11. Construction waits for objection window and approval if objection is filed. -/
def objectionStageConstructionGate
    (objectionPeriodExpired objectionFiled ministerApproval : Prop) : Prop :=
  objectionPeriodExpired ∧ (objectionFiled → ministerApproval)

/-- Section 12. Application follows objection responses and explains compatibility; additional departure material where required. -/
def approvalApplicationCompletenessGate
    (responsesToAllOutstandingObjections reasonedSafetyViews departureProposed departureMaterialsIncluded : Prop) : Prop :=
  responsesToAllOutstandingObjections ∧ reasonedSafetyViews ∧ (departureProposed → departureMaterialsIncluded)

/-- Section 13. Minister choosing expert advice promptly notifies proposer and objectors in writing. -/
def expertAdviceNotifications
    (ministerSolicitsExpertAdvice promptlyNotifiesProposerAndObjectorsInWriting : Prop) : Prop :=
  ministerSolicitsExpertAdvice → promptlyNotifiesProposerAndObjectorsInWriting

/-- Section 14. Minister can require particulars before decision on specified deadline. -/
def furtherParticularsRequestGate
    (beforeMinisterialDecision deadlineSpecified : Prop) : Prop :=
  beforeMinisterialDecision ∧ deadlineSpecified

/-- Section 15. Safety assessment enables discretionary approval in whole or part or departure authorization. -/
def ministerialApprovalSafetyGate
    (ministerConsidersCompatibleWithPersonalAndPropertySafety : Prop) : Prop :=
  ministerConsidersCompatibleWithPersonalAndPropertySafety

/-- Section 16. Written reasoned decision sent within 60 counted days. -/
def reasonedApprovalDecisionTimely
    (written reasoned servedOnProposerAndObjectors : Prop) (daysExcludingStatutorySuspensions : Nat) : Prop :=
  written ∧ reasoned ∧ servedOnProposerAndObjectors ∧ daysExcludingStatutorySuspensions ≤ 60

/-- Section 17. Preoperation declaration after completion by engineer in charge. -/
def engineerDeclarationBeforeOperation
    (workCompleted beforeOperation engineerInChargeDeclaration transmittedToMinister : Prop) : Prop :=
  workCompleted ∧ beforeOperation ∧ engineerInChargeDeclaration ∧ transmittedToMinister

/-- Section 18. Guideway owner must erect and maintain prescribed signs where required. -/
def ownerCrossingSignDuty
    (guidewayOwner coveredLevelCrossing coveredPublicTrailOrPathIntersection : Prop) : Prop :=
  guidewayOwner ∧ (coveredLevelCrossing ∨ coveredPublicTrailOrPathIntersection)

/-- Section 19. Minister can direct regulated signalling/gate measures on statutory terms. -/
def ministerMayOrderTrafficControl
    (trafficControlPurpose guidewayOwner prescribedSystemOrGates deadlineSet : Prop) : Prop :=
  trafficControlPurpose ∧ guidewayOwner ∧ prescribedSystemOrGates ∧ deadlineSet

/-- Section 20. Guideway owner complies with ministerial installation deadline. -/
def requiredTrafficControlInstallation
    (signallingOrGateOrder ownerInstalledWithinPrescribedTime : Prop) : Prop :=
  signallingOrGateOrder → ownerInstalledWithinPrescribedTime

/-- Section 21. Defective level-crossing signal triggers operator duty to provide qualified signalling attendance as specified. -/
def defectiveCrossingStaffingDuty
    (operator defectiveCrossingSignal : Prop) : Prop :=
  operator ∧ defectiveCrossingSignal

/-- Section 22. Minister may order construction, relocation or grade separation on initiative or qualifying request. -/
def ministerMayOrderCrossingWorks
    (ownInitiative qualifyingMunicipalityOrRoadOwnerRequest coveredCrossingWork : Prop) : Prop :=
  (ownInitiative ∨ qualifyingMunicipalityOrRoadOwnerRequest) ∧ coveredCrossingWork

/-- Section 23. Owner or entrusted operator maintains according to safety code and ministerial rules. -/
def guidewayMaintenanceCompliance
    (ownerOrEntrustedOperator meetsRegulatorySafetyCode compliesWithMinisterialSafetyRules : Prop) : Prop :=
  ownerOrEntrustedOperator ∧ meetsRegulatorySafetyCode ∧ compliesWithMinisterialSafetyRules

/-- Section 24. Covered work and trail/path placement require express guideway-owner authorization. -/
def guidewayWorkAuthorizationGate
    (coveredConstructionMaintenanceOrPublicPathLocation expressOwnerAuthorization : Prop) : Prop :=
  coveredConstructionMaintenanceOrPublicPathLocation → expressOwnerAuthorization

/-- Section 25. Guideway owner's required fence, gate and farm-crossing work within six months of written request. -/
def adjoiningOwnerRequestWorkTimely
    (writtenRequestFromAdjoiningOwner : Prop) (elapsedMonths : Nat) : Prop :=
  writtenRequestFromAdjoiningOwner ∧ elapsedMonths ≤ 6

/-- Section 26. Safety-purpose access to adjoining land by owner or designee at reasonable times. -/
def adjoiningLandSafetyAccessGate
    (ownerOrDesignee reasonableTime adjoiningLand coveredSafetyPurpose : Prop) : Prop :=
  ownerOrDesignee ∧ reasonableTime ∧ adjoiningLand ∧ coveredSafetyPurpose

/-- Section 27. Prohibits covered installations where prescribed safety rules forbid them or are unmet. -/
def nearGuidewayConstructionProhibited
    (nearAboveOrBelowGuideway coveredWorksOrFuelTank prohibitedOrNoncompliantUnderRegulation : Prop) : Prop :=
  nearAboveOrBelowGuideway ∧ coveredWorksOrFuelTank ∧ prohibitedOrNoncompliantUnderRegulation

/-- Section 28. Owner liability for damage from specified adjoining-land work. -/
def adjoiningLandDamageLiability
    (guidewayOwner causedByCoveredPruningOrSnowFenceWork : Prop) : Prop :=
  guidewayOwner ∧ causedByCoveredPruningOrSnowFenceWork

/-- Section 29. Owner ensures crossing signalling erection and maintenance according to regulations. -/
def crossingSafetySystemDuty
    (owner levelCrossing : Prop) : Prop :=
  owner ∧ levelCrossing

/-- Section 30. Identifies parties responsible for crossing-surface upkeep and snow removal. -/
def crossingSurfaceMaintenanceResponsibility
    (publicHighwayTrailOrPathMaintainer qualifyingPrivateRoadOwner : Prop) : Prop :=
  publicHighwayTrailOrPathMaintainer ∨ qualifyingPrivateRoadOwner

/-- Section 31. Guideway owner generally pays for qualifying crossing built after May 17, 1989 where guideway is newer, subject to exceptions. -/
def defaultGuidewayOwnerCrossingCosts
    (postCutoffCrossing guidewayBuiltAfterHighway contraryAgreement highwayRelocationOrWideningException : Prop) : Prop :=
  postCutoffCrossing ∧ guidewayBuiltAfterHighway ∧ ¬ contraryAgreement ∧ ¬ highwayRelocationOrWideningException

/-- Section 32. Default bearer depends on which route is elevated, absent contrary agreement. -/
def ordinaryGradeSeparationCostBearer
    (guidewayAboveHighway : Bool) (contraryAgreement ownerPays publicHighwayMaintainerPays : Prop) : Prop :=
  ¬ contraryAgreement ∧ (if guidewayAboveHighway then ownerPays else publicHighwayMaintainerPays)

/-- Section 33. Five percent of qualifying ministerially ordered building costs capped by regulation using exact units. -/
def orderedWorkGuidewayOwnerShare
    (buildingCost regulatoryCap ownerShare : Nat) : Prop :=
  100 * ownerShare = min (5 * buildingCost) (100 * regulatoryCap)

/-- Section 34. Allocates installation costs to relevant road party and maintenance to guideway owner. -/
def ministerialSignalCostAllocation
    (publicHighwayMaintainerOrPrivateRoadOwnerPaysInstall guidewayOwnerPaysUpkeep : Prop) : Prop :=
  publicHighwayMaintainerOrPrivateRoadOwnerPaysInstall ∧ guidewayOwnerPaysUpkeep

/-- Section 35. Up to 80% of municipal cost allocated under Act. -/
def municipalSubsidyCeiling
    (coveredMunicipalCost subsidy : Nat) : Prop :=
  100 * subsidy ≤ 80 * coveredMunicipalCost

/-- Section 36. Operator compliance with vehicle/equipment standards and applicable rules. -/
def operatorVehicleEquipmentCompliance
    (operator regulatoryVehicleEquipmentStandards ministerialRulesIfApplicable otherSection54Rules : Prop) : Prop :=
  operator ∧ regulatoryVehicleEquipmentStandards ∧ ministerialRulesIfApplicable ∧ otherSection54Rules

/-- Section 37. Presence on guideway or right-of-way requires ordinary authorized crossing or express operator authorization. -/
def presenceOnGuidewayGate
    (levelCrossing signpostedTrailIntersection operatorExpresslyAuthorizes : Prop) : Prop :=
  levelCrossing ∨ signpostedTrailIntersection ∨ operatorExpresslyAuthorizes

/-- Section 38. Vehicle operation there requires authorized crossing location or express operator authorization. -/
def vehicleUseOnGuidewayGate
    (levelCrossing signpostedTrailIntersection operatorExpresslyAuthorizes : Prop) : Prop :=
  levelCrossing ∨ signpostedTrailIntersection ∨ operatorExpresslyAuthorizes

/-- Section 39. Prohibits obstructing or interrupting use of covered works, vehicles or equipment. -/
def obstructionProhibited
    (impedesOrInterrupts guidedWorksOrVehicleOrEquipment : Prop) : Prop :=
  impedesOrInterrupts ∧ guidedWorksOrVehicleOrEquipment

/-- Section 40. Statutory authorization required at covered mobile bridge or guideway intersection. -/
def guidedVehicleCrossingAuthorizationGate
    (coveredBridgeOrGuidewayIntersection authorizedToProceed : Prop) : Prop :=
  coveredBridgeOrGuidewayIntersection → authorizedToProceed

/-- Section 42. Ordinary audible warning duty subject to statutory urban exception and ministerial exemption. -/
def levelCrossingWarningDutyApplies
    (operatorApproachesLevelCrossing urbanPassengerSystem ministerialExemption : Prop) : Prop :=
  operatorApproachesLevelCrossing ∧ ¬ urbanPassengerSystem ∧ ¬ ministerialExemption

/-- Section 43. Headlight must remain on when guided vehicle is moving. -/
def headlightDuty
    (guidedVehicleInMotion headlightOn : Prop) : Prop :=
  guidedVehicleInMotion → headlightOn

/-- Section 44. Covered accident entails notice and prompt prescribed report unless regulatory exemption. -/
def accidentReportRequired
    (operator injuryOrDeath coveredPropertyDamage regulatoryExemption : Prop) : Prop :=
  operator ∧ (injuryOrDeath ∨ coveredPropertyDamage) ∧ ¬ regulatoryExemption

/-- Section 45. Operator implements applicable dangerous substance, traffic, fire and accident rules. -/
def operatorSafetyImplementation
    (dangerousGoodsRegulationsImplemented trafficAndAccidentStandardsImplemented applicableMinisterialRulesImplemented : Prop) : Prop :=
  dangerousGoodsRegulationsImplemented ∧ trafficAndAccidentStandardsImplemented ∧ applicableMinisterialRulesImplemented

/-- Section 46. Employees must comply with section 45 standards. -/
def employeeSafetyComplianceDuty
    (employeeOfGuidedTransportSystem meetsSection45Standards : Prop) : Prop :=
  employeeOfGuidedTransportSystem → meetsSection45Standards


end QuebecLaw.GuidedLandTransportSafety.Provisions001To046
