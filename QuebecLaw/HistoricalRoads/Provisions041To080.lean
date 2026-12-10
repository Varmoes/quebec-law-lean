namespace QuebecLaw.HistoricalRoads.Provisions041To080

/-- V-8, s. 34. -/
def provincialClassificationAction (verifiedHistoricalApplicability : Prop) (determine addOrReroute removeRoadOrPart : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (determine ∨ addOrReroute ∨ removeRoadOrPart)

/-- V-8, s. 35. -/
def regionalHighway
    (verifiedHistoricalApplicability : Prop) (priorMinisterialNotice priorGovernmentOrder section36Classification : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (priorMinisterialNotice ∨ priorGovernmentOrder ∨ section36Classification)

/-- V-8, s. 36. -/
def regionalClassificationAction (verifiedHistoricalApplicability : Prop) (determine addOrReroute excludeRoadOrPart : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (determine ∨ addOrReroute ∨ excludeRoadOrPart)

/-- V-8, s. 37. -/
def improvedRoad (verifiedHistoricalApplicability : Prop) (improvedUnderSection23 : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (improvedUnderSection23)

/-- V-8, s. 38. -/
def ministerMaintainedRoad
    (verifiedHistoricalApplicability : Prop) (provincial regional improved ministerMaintainsAtQuebecExpense : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (provincial ∨ regional ∨ (improved ∧ ministerMaintainsAtQuebecExpense))

/-- V-8, s. 39. -/
def quebecFundsHighwayMaintenance (verifiedHistoricalApplicability : Prop) (provincial regional necessaryMaintenanceOrRepair : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ ((provincial ∨ regional) ∧ necessaryMaintenanceOrRepair)

/-- V-8, s. 40. -/
def attorneyGeneralBoundaryAction (verifiedHistoricalApplicability : Prop) (ministerMaintains boundaryPurpose : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (ministerMaintains ∧ boundaryPurpose)

/-- V-8, s. 41. -/
def wideningAcquisition (verifiedHistoricalApplicability : Prop) (ministerMaintains wideningOrRerouting landNeeded : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (ministerMaintains ∧ wideningOrRerouting ∧ landNeeded)

/-- V-8, s. 42. -/
def municipalDispositionAllowed
    (verifiedHistoricalApplicability : Prop) (municipalOwner ministerMaintains coveredDisposition permission : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (municipalOwner ∧ ministerMaintains ∧ coveredDisposition ∧ permission)

/-- V-8, s. 43. -/
def municipalWorkAllowed (verifiedHistoricalApplicability : Prop) (ministerMaintains municipalWork priorPermission : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (ministerMaintains ∧ municipalWork ∧ priorPermission)

/-- V-8, s. 44. -/
def ditchAccessReferral
    (verifiedHistoricalApplicability : Prop) (crossingNeeded ministerMaintains noAgreement ministerOwnerOrOccupantApplies : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (crossingNeeded ∧ ministerMaintains ∧ noAgreement ∧ ministerOwnerOrOccupantApplies)

/-- V-8, s. 45. -/
def conduitReferral (verifiedHistoricalApplicability : Prop) (ministerMaintains qualifiedApplicant ministerHeard : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (ministerMaintains ∧ qualifiedApplicant ∧ ministerHeard)

/-- V-8, s. 46. -/
def watercourseReferral
    (verifiedHistoricalApplicability : Prop) (necessaryForLand receivesMinisterialRoadDrainage noAgreement qualifiedApplication : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (necessaryForLand ∧ receivesMinisterialRoadDrainage ∧ noAgreement ∧ qualifiedApplication)

/-- V-8, s. 47. -/
def municipalImprovedRoadDuty (verifiedHistoricalApplicability : Prop) (improved localJurisdiction : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (improved ∧ localJurisdiction)

/-- V-8, s. 48. -/
def municipalRepairNoticeRequired (verifiedHistoricalApplicability : Prop) (superintendentReportsNeglect : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (superintendentReportsNeglect)

/-- V-8, s. 49. -/
def substituteRepairRequired
    (verifiedHistoricalApplicability : Prop) (mailedNotice fifteenDayWindowElapsed withinFifteenDaysSteps withinFifteenDaysArrangement : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (mailedNotice ∧
    fifteenDayWindowElapsed ∧ ¬ withinFifteenDaysSteps ∧ ¬ withinFifteenDaysArrangement)

/-- V-8, s. 50. -/
def certificateRequired (verifiedHistoricalApplicability : Prop) (worksUnderSection49 : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (worksUnderSection49)

/-- V-8, s. 51. -/
def municipalMaintenanceRequest (verifiedHistoricalApplicability : Prop) (bylawOrResolution improvedRoad : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (bylawOrResolution ∧ improvedRoad)

/-- V-8, s. 52. -/
def writtenMaintenanceContractRequired
    (verifiedHistoricalApplicability : Prop) (cityOrTown conditionsImposed contributionRequired : Prop) (population : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (cityOrTown ∧ conditionsImposed ∧ contributionRequired ∧ 5000 < population)

/-- V-8, s. 53. -/
def amendmentWithoutConsentBarred
    (verifiedHistoricalApplicability : Prop) (section51Measure section52ContractSigned ministerConsents : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (section51Measure ∧ section52ContractSigned ∧ ¬ ministerConsents)

/-- V-8, s. 54. -/
def workCompletionCertificateRequired (verifiedHistoricalApplicability : Prop) (section52Arrangement agreedWorkDone : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (section52Arrangement ∧ agreedWorkDone)

/-- V-8, s. 55. -/
def roadContributionDebtor (verifiedHistoricalApplicability : Prop) (recoverableUnderPrecedingSections corporationControlsRoad : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (recoverableUnderPrecedingSections ∧ corporationControlsRoad)

/-- V-8, s. 56. -/
def finalDebtCertificate (verifiedHistoricalApplicability : Prop) (section50Or54 ministerOrDeputySignature : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (section50Or54 ∧ ministerOrDeputySignature)

/-- V-8, s. 57. -/
def specialCollectionRollRequired (verifiedHistoricalApplicability : Prop) (financeSignifiedCertifiedAmount : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (financeSignifiedCertifiedAmount)

/-- V-8, s. 58. -/
def maintenanceRevertsToMunicipality (verifiedHistoricalApplicability : Prop) (eligibleRoad quebecFundingCeasedByDeclaration : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (eligibleRoad ∧ quebecFundingCeasedByDeclaration)

/-- V-8, s. 59. -/
def winterRoadMunicipalControl (verifiedHistoricalApplicability : Prop) (ministerMaintainedRoad winterRoad : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (ministerMaintainedRoad ∧ winterRoad)

/-- V-8, s. 60. -/
def pavedMarkersProhibited (verifiedHistoricalApplicability : Prop) (pavedPortion eligibleRoad : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (pavedPortion ∧ eligibleRoad)

/-- V-8, s. 61. -/
def motorWinterMaintenanceOrder (verifiedHistoricalApplicability : Prop) (roadDesignated decreedForMotorTraffic : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (roadDesignated ∧ decreedForMotorTraffic)

/-- V-8, s. 62. -/
def snowGuardPlacementAuthorized (verifiedHistoricalApplicability : Prop) (governmentAuthorization noDamage atProtectedFront : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (governmentAuthorization ∧ noDamage ∧ ¬ atProtectedFront)

/-- V-8, s. 63. -/
def municipalWinterContribution (verifiedHistoricalApplicability : Prop) (interestedCorporation authorizedByResolution : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (interestedCorporation ∧ authorizedByResolution)

/-- V-8, s. 64. -/
def roadSubsidyWorkCompliant
    (verifiedHistoricalApplicability : Prop) (amountSetBeforeWork underMinisterDirection followsInstructions : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (amountSetBeforeWork ∧ underMinisterDirection ∧ followsInstructions)

/-- V-8, s. 65. -/
def levelCrossingMeasuresAuthorized
    (verifiedHistoricalApplicability : Prop) (governmentAuthorizes publicProtection removalOrAvoidance : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (governmentAuthorizes ∧ (publicProtection ∨ removalOrAvoidance))

/-- V-8, s. 66. -/
def crossingOrderDepositedTimely
    (verifiedHistoricalApplicability : Prop) (sessionAtPassage immediateDeposit : Prop) (dayOfNextSession : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ ((sessionAtPassage ∧
    immediateDeposit) ∨ (¬ sessionAtPassage ∧ 1 ≤ dayOfNextSession ∧ dayOfNextSession ≤ 15))

/-- V-8, s. 67. -/
def financePaysDivisionIIWork (verifiedHistoricalApplicability : Prop) (workUnderDivisionII ministerOrDeputyCertificate : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (workUnderDivisionII ∧ ministerOrDeputyCertificate)

/-- V-8, s. 68. -/
def roadAllocationPaysAward (verifiedHistoricalApplicability : Prop) (eligibleAwardOrCosts relatedRoadAllocation : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (eligibleAwardOrCosts ∧ relatedRoadAllocation)

/-- V-8, s. 69. -/
def federalSubsidyArrangement
    (verifiedHistoricalApplicability : Prop) (governmentAuthorizes federalRepresentativeQualified parliamentaryRoadSubsidy : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (governmentAuthorizes ∧ federalRepresentativeQualified ∧ parliamentaryRoadSubsidy)

/-- V-8, s. 70. -/
def mainCommunicationWorkPower (verifiedHistoricalApplicability : Prop) (ministerClassifiesMainRoad divisionConditionsMet : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (ministerClassifiesMainRoad ∧ divisionConditionsMet)

/-- V-8, s. 71. -/
def mainRoadNoticeCompliant
    (verifiedHistoricalApplicability : Prop) (properEnvelope properRecipient includesCostAndDeadlines landDescriptionRequired landDescriptionIncluded : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (properEnvelope ∧
    properRecipient ∧ includesCostAndDeadlines ∧ (landDescriptionRequired → landDescriptionIncluded))

/-- V-8, s. 72. -/
def municipalLandExpropriation
    (verifiedHistoricalApplicability : Prop) (municipalJurisdiction wideningOrRerouting ministerOrdersAcquisition : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (municipalJurisdiction ∧ wideningOrRerouting ∧ ministerOrdersAcquisition)

/-- V-8, s. 73. -/
def specialCouncilMeetingRequired (verifiedHistoricalApplicability : Prop) (receivedSection71Notice earlierGeneralMeeting : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (receivedSection71Notice ∧ ¬ earlierGeneralMeeting)

end QuebecLaw.HistoricalRoads.Provisions041To080
