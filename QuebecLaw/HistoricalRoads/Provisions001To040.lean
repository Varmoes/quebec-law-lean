namespace QuebecLaw.HistoricalRoads.Provisions001To040

/-- V-8 was replaced on 1993-04-01. Verify that the archived wording of
    the specific section applies to the event before invoking its model. -/
def historicalApplicability (eventDate : Nat) (archivedWordingVerified : Prop) : Prop :=
  eventDate < 19930401 ∧ archivedWordingVerified

def provincialHighwayNames : List String :=
  ["Montréal-Québec highway", "Edward VII Highway connecting Montréal and Rouse’s Point",
   "Sherbrooke-Derby Line highway", "President Kennedy Highway connecting Levis and Jackman",
   "Chambly road", "Trois-Rivières-Grand’Mère highway"]

/-- Section 1. Creates named department branch. -/
def roadMaintenanceBranchConstituted
    (eventDate : Nat) (archivedWordingVerified : Prop) (withinTransportDepartment : Prop) (name : String) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (withinTransportDepartment ∧ name = "Service de l’entretien et de la réparation des chemins et des ponts")

/-- Section 2. Government appoints general superintendent and other officers and employees. -/
def branchAppointmentsByGovernment
    (eventDate : Nat) (archivedWordingVerified : Prop) (generalSuperintendent appointedOtherNecessaryStaff governmentAppoints : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (generalSuperintendent ∧ appointedOtherNecessaryStaff ∧ governmentAppoints)

/-- Section 3. General superintendent administers historical road/bridge maintenance legislation under Minister. -/
def superintendentImplementsRoadMaintenance
    (eventDate : Nat) (archivedWordingVerified : Prop) (generalSuperintendent underMinisterDirection appliesRoadAndBridgeMaintenanceAndRepair : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (generalSuperintendent ∧ underMinisterDirection ∧ appliesRoadAndBridgeMaintenanceAndRepair)

/-- Section 4. Minister may acquire resources, engage personnel or organize maintenance systems for statutory purposes. -/
def ministerMaintenanceResourcesGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (maintenanceOrRepairPurpose equipmentOrMaterials recruitment maintenanceOrganization : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (maintenanceOrRepairPurpose ∧ (equipmentOrMaterials ∨ recruitment ∨ maintenanceOrganization))

/-- Section 5. Government may authorize Minister to build or rebuild Québec road/bridge. -/
def quebecRoadBridgeBuildAuthorization
    (eventDate : Nat) (archivedWordingVerified : Prop) (governmentAuthorizes ministerCausesBuiltOrRebuilt roadOrBridgeInQuebec : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (governmentAuthorizes ∧ ministerCausesBuiltOrRebuilt ∧ roadOrBridgeInQuebec)

/-- Section 6. Government fixes municipal share per kilometre or part, on municipal resolution and payable after completion. -/
def municipalConstructionShareGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (governmentDecidesHighwayWorks crossesMunicipality municipalResolutionDeterminesShare payableAfterCompletion : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (governmentDecidesHighwayWorks ∧ crossesMunicipality ∧ municipalResolutionDeterminesShare ∧ payableAfterCompletion)

/-- Section 7. Government approval validates statutory pre-December 29, 1922 resolutions. -/
def legacyMunicipalImprovementResolution
    (eventDate : Nat) (archivedWordingVerified : Prop) (contributionForRoadImprovement governmentApproves : Prop) (resolutionDate : Nat) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (contributionForRoadImprovement ∧ governmentApproves ∧ resolutionDate < 19221229)

/-- Section 8. Use general roll if prepared within three months of approval, otherwise special roll. -/
def contributionCollectionRollGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (approvedMunicipalResolution generalRollWithinThreeMonths choosesGeneralRoll : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (approvedMunicipalResolution ∧ (choosesGeneralRoll ↔ generalRollWithinThreeMonths))

/-- Section 9. Division contribution exempt from general/special statutory debt or loan restrictions. -/
def contributionDebtRestrictionExemption
    (eventDate : Nat) (archivedWordingVerified : Prop) (coveredDivisionContribution : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (coveredDivisionContribution)

/-- Section 10. Government-ordered construction or rebuilding enables Minister to determine site and preliminary work. -/
def ministerRoadWorksInitialPowerGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (governmentOrdersRoadOrBridgeWorks necessarySiteOrPreliminaryWork : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (governmentOrdersRoadOrBridgeWorks ∧ necessarySiteOrPreliminaryWork)

/-- Section 11. Minister can use section 10 powers for road/bridge maintained by Minister when needed. -/
def maintainedRoadUseOfSection10Powers
    (eventDate : Nat) (archivedWordingVerified : Prop) (ministerMaintainsRoadOrBridge necessary : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (ministerMaintainsRoadOrBridge ∧ necessary)

/-- Section 12. Minister may acquire permanent or temporary servitude for qualifying road/bridge. -/
def ministerServitudeAcquisitionPurpose
    (eventDate : Nat) (archivedWordingVerified : Prop) (builtOrProjectedRoadOrBridge ministerConsidersServitudeDesirable : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (builtOrProjectedRoadOrBridge ∧ ministerConsidersServitudeDesirable)

/-- Section 13. Acquisition by proprietor agreement or deposited expropriation documentation. -/
def ministerServitudeAcquisitionMethods
    (eventDate : Nat) (archivedWordingVerified : Prop) (ownerAgreement planAndDescriptionDepositedUnderExpropriation : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (ownerAgreement ∨ planAndDescriptionDepositedUnderExpropriation)

/-- Section 14. Deposit site is dump regardless of sale/recycling intention, including scrap autos. -/
def dumpDefinition
    (eventDate : Nat) (archivedWordingVerified : Prop) (placeUsedForDepositOfScrappedObjects : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (placeUsedForDepositOfScrappedObjects)

/-- Section 15. Ordinary roadside dump offence within 150 metres, apart from regulated old-car dump cases. -/
def ordinaryRoadsideDumpOffence
    (eventDate : Nat) (archivedWordingVerified : Prop) (ownerLesseeOrOccupant usesAsDump ministerMaintainedRoad specialOldCarDistanceCase : Prop) (distanceMetres : Nat) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (ownerLesseeOrOccupant ∧ usesAsDump ∧ ministerMaintainedRoad ∧ ¬ specialOldCarDistanceCase ∧ distanceMetres < 150)

/-- Section 15.1. Adapted section 15 application to owner of deposited vehicle. -/
def vehicleOwnerSubjectToAdaptedDumpRule
    (eventDate : Nat) (archivedWordingVerified : Prop) (vehicleOwned depositedInDump : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (vehicleOwned ∧ depositedInDump)

/-- Section 15.2. Removal/destruction order must require compliance within eight days from sentence. -/
def dumpRemovalOrderDeadline
    (eventDate : Nat) (archivedWordingVerified : Prop) (sentenceUnder15Or15_1 : Prop) (daysAfterSentence : Nat) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (sentenceUnder15Or15_1 ∧ daysAfterSentence = 8)

/-- Section 16. Qualifying visible dump must be fenced to regulatory standard. -/
def visibleDumpFenceDuty
    (eventDate : Nat) (archivedWordingVerified : Prop) (ownerLesseeOrOccupant dumpVisibleFromMinisterMaintainedRoad fenceMeetsRegulation : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    ((ownerLesseeOrOccupant ∧ dumpVisibleFromMinisterMaintainedRoad) → fenceMeetsRegulation)

/-- Section 18. Attorney General or authorized person prosecutes listed offences. -/
def dumpOffenceProsecutionGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (offenceUnder15_15_1Or16 attorneyGeneral authorizedProsecutor : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (offenceUnder15_15_1Or16 ∧ (attorneyGeneral ∨ authorizedProsecutor))

/-- Section 19. Minister indemnifies proprietor once required fence work completed. -/
def expropriationFenceIndemnityTrigger
    (eventDate : Nat) (archivedWordingVerified : Prop) (qualifyingFenceMovedOrErectedComplete : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (qualifyingFenceMovedOrErectedComplete)

/-- Section 20. Municipal contribution can be assessed against affected ratepayers pursuant to petition and resolution. -/
def ratepayerAssessmentResolutionGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (municipalityDoesNotPayDirectly majorityOfAffectedRatepayersPetitions municipalResolution : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (municipalityDoesNotPayDirectly ∧ majorityOfAffectedRatepayersPetitions ∧ municipalResolution)

/-- Section 21. Municipality must provide measures to indemnify affected ratepayers when taking over roads. -/
def municipalRoadTakeoverIndemnityDuty
    (eventDate : Nat) (archivedWordingVerified : Prop) (qualifyingHistoricalResolution municipalityTakesChargeOfRoads ratepayerPaidOrContinuesPaying : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (qualifyingHistoricalResolution ∧ municipalityTakesChargeOfRoads ∧ ratepayerPaidOrContinuesPaying)

/-- Section 22. Approved division resolutions validated despite irregularity or illegality as stated. -/
def governmentApprovalValidatesResolution
    (eventDate : Nat) (archivedWordingVerified : Prop) (resolutionUnderDivision governmentApproves : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (resolutionUnderDivision ∧ governmentApproves)

/-- Section 23. Three categories of historic road improvement, including Minister-approved sand/clay method. -/
def roadImprovementDefinition
    (eventDate : Nat) (archivedWordingVerified : Prop) (gravelStoneOrMacadam surfacesUsingSpecifiedMethods approvedSandClayHardening : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (gravelStoneOrMacadam ∨ surfacesUsingSpecifiedMethods ∨ approvedSandClayHardening)

/-- Section 24. Minister may grant qualifying municipality half its incurred improvement expenses. -/
def ordinaryImprovementSubsidyRelation
    (eventDate : Nat) (archivedWordingVerified : Prop) (eligibleMunicipality : Prop) (expenses subsidy : Nat) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (eligibleMunicipality ∧ 2 * subsidy = expenses)

/-- Section 25. Road of general interest can attract special subsidy additional to ordinary subsidy. -/
def specialGeneralInterestSubsidyGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (roadOfGeneralInterest : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (roadOfGeneralInterest)

/-- Section 26. Minister fixes amounts of ordinary and special subsidies before works. -/
def subsidyAmountFixedBeforeWork
    (eventDate : Nat) (archivedWordingVerified : Prop) (ministerDeterminesAmount beforeWorkStarts : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (ministerDeterminesAmount ∧ beforeWorkStarts)

/-- Section 27. Subsidy prerequisites include municipal enactment, ministerial works supervision and approved/attested monthly expense reports. -/
def roadSubsidyMunicipalQualification
    (eventDate : Nat) (archivedWordingVerified : Prop) (improvementInstrumentPassedAndDelivered worksUnderMinisterDirection andAccordingToPlans monthlyExpenseReportsApprovedAndAttested : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (improvementInstrumentPassedAndDelivered ∧ worksUnderMinisterDirection ∧ andAccordingToPlans ∧ monthlyExpenseReportsApprovedAndAttested)

/-- Section 28. Models roadway maintenance limb to permit ordinary lawful passage without damage, subject to exceptions. -/
def roadwayMaintenancePurpose
    (eventDate : Nat) (archivedWordingVerified : Prop) (keepsLawfulVehiclePassageWithoutRoadwayDamage statutoryException : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (keepsLawfulVehiclePassageWithoutRoadwayDamage ∧ ¬ statutoryException)

/-- Section 29. Tree operations on maintained road or adjacent land with owner's permission. -/
def ministerPlantOrMaintainTreesGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (alongMinisterMaintainedRoad onContiguousLand ownerPermission : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (alongMinisterMaintainedRoad ∧ (¬ onContiguousLand ∨ ownerPermission))

/-- Section 30. Interference or falling danger supports adjoining-tree intervention with statutory refusal/neglect. -/
def contiguousTreeInterventionGround
    (eventDate : Nat) (archivedWordingVerified : Prop) (treeInterferesWithTraffic treeInDangerOfFalling ownerRefusesOrNeglects refusesEntryForMinisterPlantedTree : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    ((treeInterferesWithTraffic ∨ treeInDangerOfFalling) ∧ (ownerRefusesOrNeglects ∨ refusesEntryForMinisterPlantedTree))

/-- Section 31. Road maintenance appointee may remove fallen, broken or threatening tree or branch. -/
def authorizedRoadTreeRemovalGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (roadMaintenanceAppointee fallenBrokenOrThreatensRoad : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (roadMaintenanceAppointee ∧ fallenBrokenOrThreatensRoad)

/-- Section 32. Court may fix contribution on Minister's request after failed agreement with wire maintainer. -/
def poleTreeCostDeterminationGate
    (eventDate : Nat) (archivedWordingVerified : Prop) (ministerCannotAgreeContribution ministerRequests courtOfQuebecExpropriationDivision : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (ministerCannotAgreeContribution ∧ ministerRequests ∧ courtOfQuebecExpropriationDivision)

/-- Section 33. Six listed historical provincial highways, subject to section 34 alterations. -/
def listedProvincialHighway
    (eventDate : Nat) (archivedWordingVerified : Prop) (name : String) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧
    (name ∈ provincialHighwayNames)

/-- Sections 15 and 16. Fine band for an established offence, subject to historical applicability. -/
def roadsideDumpFineBounds (eventDate fine : Nat) (archivedWordingVerified : Prop) : Prop :=
  historicalApplicability eventDate archivedWordingVerified ∧ 75 ≤ fine ∧ fine ≤ 125

end QuebecLaw.HistoricalRoads.Provisions001To040
