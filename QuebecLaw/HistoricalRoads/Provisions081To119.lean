namespace QuebecLaw.HistoricalRoads.Provisions081To119

/-- V-8 s. 74. Certified resolution transmission within seven days.. -/
def roadWorkResolutionCopyTimely
    (applicableHistoricalVersion : Prop) (daysAfterMeeting : Nat) (certifiedCopySentToMinister :
      Prop) : Prop :=
  applicableHistoricalVersion ∧ (daysAfterMeeting ≤ 7 ∧ certifiedCopySentToMinister)

/-- V-8 s. 75. Start date for municipal works and sufficiency of resolution.. -/
def municipalRoadWorkResolutionComplies
    (applicableHistoricalVersion : Prop) (corporationUndertakesMinisterOrderedWorks
      resolutionStatesStartDate : Prop) : Prop :=
  applicableHistoricalVersion ∧ (corporationUndertakesMinisterOrderedWorks ∧ resolutionStatesStartDate)

/-- V-8 s. 76. Alternative intervention grounds. -/
def ministerMayUndertakeMunicipalRoadWork
    (applicableHistoricalVersion : Prop) (startDateDeemedTooRemote resolutionNotSentInTime
      failedToBeginOrProceedDiligently resolutionRequestsMinisterToAct : Prop) : Prop :=
  applicableHistoricalVersion ∧ (startDateDeemedTooRemote ∨ resolutionNotSentInTime ∨
    failedToBeginOrProceedDiligently ∨ resolutionRequestsMinisterToAct)

/-- V-8 s. 77. Ordinary recovery action and statutory charger. -/
def ministerMayRecoverSection76RoadCosts
    (applicableHistoricalVersion : Prop) (claimedWorkCostOrLandPriceUnder76
      ministerOfTransportInformedFinanceMinister actionAgainstControllingCorporation : Prop) : Prop
      :=
  applicableHistoricalVersion ∧ (claimedWorkCostOrLandPriceUnder76 ∧
    ministerOfTransportInformedFinanceMinister ∧ actionAgainstControllingCorporation)

/-- V-8 s. 78. Special roll and collection. -/
def specialRoadCostRollRequired
    (applicableHistoricalVersion : Prop) (financeMinisterNotifiedCorporationOfSection76Amount :
      Prop) : Prop :=
  applicableHistoricalVersion ∧ (financeMinisterNotifiedCorporationOfSection76Amount)

/-- V-8 s. 79. By-law allocates county road work and acquisition costs.. -/
def countyRoadBylawApportionmentAllowed
    (applicableHistoricalVersion : Prop) (workOnCountyRoad bylawIdentifiesContributorsAndProportions
      : Prop) : Prop :=
  applicableHistoricalVersion ∧ (workOnCountyRoad ∧ bylawIdentifiesContributorsAndProportions)

/-- V-8 s. 80. Separate account and following-year deadline.. -/
def municipalRoadWorkSeparateAccountComplies
    (applicableHistoricalVersion : Prop) (corporationDidOrderedWork
      separateAccountAsMinisterIndicated sentBeforeFollowingFebruary8 : Prop) : Prop :=
  applicableHistoricalVersion ∧ (corporationDidOrderedWork ∧ separateAccountAsMinisterIndicated ∧
    sentBeforeFollowingFebruary8)

/-- V-8 s. 81. Payments may count for sections 24–27 subsidies. -/
def roadWorkPaymentCountsTowardSubsidy
    (applicableHistoricalVersion : Prop) (paidForWorkOrderedOrDoneUnderAct : Prop) : Prop :=
  applicableHistoricalVersion ∧ (paidForWorkOrderedOrDoneUnderAct)

/-- V-8 s. 82. Permitted contribution and recipients. -/
def municipalRoadWorkContributionAuthorized
    (applicableHistoricalVersion : Prop) (ministerApproved paymentToWorkCorporationOrFinanceMinister
      : Prop) : Prop :=
  applicableHistoricalVersion ∧ (ministerApproved ∧ paymentToWorkCorporationOrFinanceMinister)

/-- V-8 s. 83. Transfer to jurisdictional municipal corporation at completion.. -/
def acquiredRoadLandOwnershipTransfers
    (applicableHistoricalVersion : Prop) (landAcquiredUnderDivision orderedWorkCompleted
      municipalCorporationControlsImprovedRoad : Prop) : Prop :=
  applicableHistoricalVersion ∧ (landAcquiredUnderDivision ∧ orderedWorkCompleted ∧
    municipalCorporationControlsImprovedRoad)

/-- V-8 s. 84. Selected acquisition power. -/
def governmentRoadMaterialsLandAcquisitionAuthorized
    (applicableHistoricalVersion : Prop) (landContainsRequiredMaterials
      qualifiesUnderSection84ForCoveredRoadWork agreementOrExpropriation : Prop) : Prop :=
  applicableHistoricalVersion ∧ (landContainsRequiredMaterials ∧
    qualifiesUnderSection84ForCoveredRoadWork ∧ agreementOrExpropriation)

/-- V-8 s. 85. Property for road operations.. -/
def governmentRoadOperationsPropertyAcquisitionAuthorized
    (applicableHistoricalVersion : Prop) (immovableForPurposeRelatingToAct
      leaseAgreementOrExpropriation : Prop) : Prop :=
  applicableHistoricalVersion ∧ (immovableForPurposeRelatingToAct ∧ leaseAgreementOrExpropriation)

/-- V-8 s. 86. Lease, sale or other disposal power.. -/
def governmentMayDisposeOfRoadOperationsProperty
    (applicableHistoricalVersion : Prop) (propertyAcquiredUnderCoveredRoadOperationsPower : Prop) :
      Prop :=
  applicableHistoricalVersion ∧ (propertyAcquiredUnderCoveredRoadOperationsPower)

/-- V-8 s. 87. Limited municipal non-liability. -/
def municipalityProtectedForMinistryRoadDamage
    (applicableHistoricalVersion : Prop) (municipalRoadOrBridgeOwner
      ministryMaintenanceConstructionOrImprovement officialEmployeeFaultOrCoveredStatutoryDefault :
      Prop) : Prop :=
  applicableHistoricalVersion ∧ (municipalRoadOrBridgeOwner ∧
    ministryMaintenanceConstructionOrImprovement ∧ officialEmployeeFaultOrCoveredStatutoryDefault)

/-- V-8 s. 88. Court of Québec Expropriation Division forum for disputed claims.. -/
def historicalExpropriationDivisionForumApplies
    (applicableHistoricalVersion : Prop) (immovableDamageThroughAct ministryPotentiallyResponsible
      causeOtherThanExpropriation noAgreement : Prop) : Prop :=
  applicableHistoricalVersion ∧ (immovableDamageThroughAct ∧ ministryPotentiallyResponsible ∧
    causeOtherThanExpropriation ∧ noAgreement)

/-- V-8 s. 89. Two statutory liability exclusions.. -/
def transportMinisterNotLiableForListedRoadDamage
    (applicableHistoricalVersion : Prop) (faultOfEntrustedBuilderOrContractor
      coveredLossFromRoadCourseChange : Prop) : Prop :=
  applicableHistoricalVersion ∧ (faultOfEntrustedBuilderOrContractor ∨ coveredLossFromRoadCourseChange)

/-- V-8 s. 90. Ownership of government-built works subject to autoroute exceptions.. -/
def governmentBuiltRoadWorkMunicipalProperty
    (applicableHistoricalVersion : Prop) (builtOrRebuiltUnderAct municipalityContainsWork
      statutoryException : Prop) : Prop :=
  applicableHistoricalVersion ∧ (builtOrRebuiltUnderAct ∧ municipalityContainsWork ∧ ¬ statutoryException)

/-- V-8 s. 90.1. Excludes two autoroute classes from section 90.. -/
def ordinaryMunicipalRoadOwnershipRuleExcluded
    (applicableHistoricalVersion : Prop) (formerAutorouteOfficeRoadRemainsGovernmentProperty
      roadDeclaredAutoroute : Prop) : Prop :=
  applicableHistoricalVersion ∧ (formerAutorouteOfficeRoadRemainsGovernmentProperty ∨ roadDeclaredAutoroute)

/-- V-8 s. 90.2. Title without indemnity on publication.. -/
def declaredAutorouteTitlePassesToGovernment
    (applicableHistoricalVersion : Prop) (governmentDeclaredByOrder gazettePublished : Prop) : Prop
      :=
  applicableHistoricalVersion ∧ (governmentDeclaredByOrder ∧ gazettePublished)

/-- V-8 s. 90.3. Definition and inclusion for sections 90.1–90.2 only.. -/
def historicalAutorouteDefinitionCore
    (applicableHistoricalVersion : Prop) (limitedAccessRapidTransitHighway
      includedAccessoryWorkOrBridge : Prop) : Prop :=
  applicableHistoricalVersion ∧ (limitedAccessRapidTransitHighway ∨ includedAccessoryWorkOrBridge)

/-- V-8 s. 91. Scope and separate three location-based allocation branches.. -/
def historicalFreeBridgeCostRuleApplies
    (applicableHistoricalVersion : Prop) (builtWhollyOrPartlyByGovernment tollFree : Prop) : Prop :=
  applicableHistoricalVersion ∧ (builtWhollyOrPartlyByGovernment ∧ tollFree)

/-- V-8 s. 92. Local municipality charges despite government construction.. -/
def localMunicipalityChargedForBridgeApproach
    (applicableHistoricalVersion : Prop) (roadLeadsToCoveredBridge roadInMunicipality : Prop) : Prop
      :=
  applicableHistoricalVersion ∧ (roadLeadsToCoveredBridge ∧ roadInMunicipality)

/-- V-8 s. 93. Minister may execute and recover by ordinary suit after default.. -/
def ministerMayExecuteBridgeWorkAfterDefault
    (applicableHistoricalVersion : Prop) (ministerOrderedNecessaryBridgeOrApproachWork
      notExecutedWithinPrescribedTime : Prop) : Prop :=
  applicableHistoricalVersion ∧ (ministerOrderedNecessaryBridgeOrApproachWork ∧
    notExecutedWithinPrescribedTime)

/-- V-8 s. 94. Sections 91–92 independent of material.. -/
def bridgeCostRulesApplyRegardlessOfMaterial
    (applicableHistoricalVersion : Prop) (governmentBuiltWhollyOrPartly : Prop) : Prop :=
  applicableHistoricalVersion ∧ (governmentBuiltWhollyOrPartly)

/-- V-8 s. 95. Existing obligations preserved. -/
def railwayBridgeMaintenanceDutyPreserved
    (applicableHistoricalVersion : Prop) (railwayCompanyBridgeAlreadyUnderItsCharge : Prop) : Prop
      :=
  applicableHistoricalVersion ∧ (railwayCompanyBridgeAlreadyUnderItsCharge)

/-- V-8 s. 96. Prerequisites for provincial designation.. -/
def provincialBridgeMayBeDeclared
    (applicableHistoricalVersion : Prop) (permanentBridge whollyGovernmentBuilt : Prop) : Prop :=
  applicableHistoricalVersion ∧ (permanentBridge ∧ whollyGovernmentBuilt)

/-- V-8 s. 97. Ministerial action on default and remedial period. -/
def ministerMayPerformUncompletedDitchWork
    (applicableHistoricalVersion : Prop) (ministerMaintainsThreatenedRoad requiredNoticeGiven
      requiredWorkNotDoneWithin15Days : Prop) : Prop :=
  applicableHistoricalVersion ∧ (ministerMaintainsThreatenedRoad ∧ requiredNoticeGiven ∧
    requiredWorkNotDoneWithin15Days)

/-- V-8 s. 98. Exclusively road-related portion can be deducted at court's discretion.. -/
def courtMayDeductRoadOnlyDitchWorkCosts
    (applicableHistoricalVersion : Prop) (municipalCorporationSued requestByPleaOrIntervention
      portionExclusivelyRoadRelated : Prop) : Prop :=
  applicableHistoricalVersion ∧ (municipalCorporationSued ∧ requestByPleaOrIntervention ∧
    portionExclusivelyRoadRelated)

/-- V-8 s. 99. Local recovery of sums claimed or paid.. -/
def municipalDitchCostRecoveryAllowed
    (applicableHistoricalVersion : Prop) (municipalityObligedToPayCostsUnder97
      soughtFromInterestedPersons : Prop) : Prop :=
  applicableHistoricalVersion ∧ (municipalityObligedToPayCostsUnder97 ∧ soughtFromInterestedPersons)

/-- V-8 s. 100. Agreement on proportion, work and payment.. -/
def roadDitchMaintenanceAgreementAuthorized
    (applicableHistoricalVersion : Prop) (interestedPersonOrMunicipalCorporation
      allocationOrMaintenanceOfDitchOrWatercourseForMinisterRoad : Prop) : Prop :=
  applicableHistoricalVersion ∧ (interestedPersonOrMunicipalCorporation ∧
    allocationOrMaintenanceOfDitchOrWatercourseForMinisterRoad)

/-- V-8 s. 101. Civil recovery gate.. -/
def historicalRoadDamageCompensationActionGround
    (applicableHistoricalVersion : Prop) (travelOnCoveredRoadOrBridge infringedLaw causedDamage
      attorneyGeneralBroughtSuit : Prop) : Prop :=
  applicableHistoricalVersion ∧ (travelOnCoveredRoadOrBridge ∧ infringedLaw ∧ causedDamage ∧
    attorneyGeneralBroughtSuit)

/-- V-8 s. 102. Government regulation subjects.. -/
def governmentRoadRegulationWithinAuthority
    (applicableHistoricalVersion : Prop) (municipalInterestOrContributionsPayment
      rulesOrFormsNeededToCarryOutAct : Prop) : Prop :=
  applicableHistoricalVersion ∧ (municipalInterestOrContributionsPayment ∨ rulesOrFormsNeededToCarryOutAct)

/-- V-8 s. 103. Tollgate authority on covered autoroute. -/
def transportMinisterMayEstablishTollgate
    (applicableHistoricalVersion : Prop) (autorouteWithinSection901 : Prop) : Prop :=
  applicableHistoricalVersion ∧ (autorouteWithinSection901)

/-- V-8 s. 104. Consolidated revenue.. -/
def tollReceiptsCreditedToConsolidatedRevenue
    (applicableHistoricalVersion : Prop) (amountCollectedAtTollgate : Prop) : Prop :=
  applicableHistoricalVersion ∧ (amountCollectedAtTollgate)

/-- V-8 s. 105. Rate and exemption regulation.. -/
def historicalAutorouteTollRegulationSubject
    (applicableHistoricalVersion : Prop) (tollRatesByVehicleOrOccupants vehicleOrOccupancyExemption
      : Prop) : Prop :=
  applicableHistoricalVersion ∧ (tollRatesByVehicleOrOccupants ∨ vehicleOrOccupancyExemption)

/-- V-8 s. 106. Gazette publication or later stipulated date.. -/
def tollRegulationCommencementDay
    (publicationDay : Nat) (statedLaterDay : Option Nat) : Nat := max publicationDay
      (statedLaterDay.getD 0)

/-- V-8 s. 107. Adaptation to autoroutes.. -/
def ordinaryRoadRuleAppliesWithAdaptation
    (applicableHistoricalVersion : Prop) (ruleAppliesToRoadOrHighway concernsAutoroute : Prop) :
      Prop :=
  applicableHistoricalVersion ∧ (ruleAppliesToRoadOrHighway ∧ concernsAutoroute)

/-- V-8 s. 108. Accessory works subject to statute.. -/
def historicalRoadAccessoryWork
    (applicableHistoricalVersion : Prop) (roadsideRestArea tollgate : Prop) : Prop :=
  applicableHistoricalVersion ∧ (roadsideRestArea ∨ tollgate)

/-- V-8 s. 91. A toll-free bridge's charge depends on its location. -/
inductive FreeBridgeLocation where
  | withinLocalMunicipality
  | linksMunicipalitiesInSameCounty
  | linksTwoCounties

inductive FreeBridgeCostBearer where
  | localMunicipality
  | countyMunicipality
  | bothCountyMunicipalities
  deriving DecidableEq

def bridgeCostChargedTo (location : FreeBridgeLocation) : FreeBridgeCostBearer :=
  match location with
  | .withinLocalMunicipality => .localMunicipality
  | .linksMunicipalitiesInSameCounty => .countyMunicipality
  | .linksTwoCounties => .bothCountyMunicipalities

end QuebecLaw.HistoricalRoads.Provisions081To119
