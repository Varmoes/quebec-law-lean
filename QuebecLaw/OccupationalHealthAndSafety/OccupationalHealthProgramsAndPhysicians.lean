namespace QuebecLaw.OccupationalHealthAndSafety

inductive OccupationalHealthProgramCoverage where
  | territory
  | establishment
  | categoryOfEstablishments

def section107OccupationalHealthProgramPreparationComplies
    (_coverage : OccupationalHealthProgramCoverage)
    (commissionPreparedWithMinister prioritiesAndScopeDetermined : Bool) : Bool :=
  commissionPreparedWithMinister && prioritiesAndScopeDetermined

def section107ProgramMaintenanceComplies
    (regularlyEvaluated regularlyUpdated commissionCooperatedWithMinister : Bool) : Bool :=
  regularlyEvaluated && regularlyUpdated && commissionCooperatedWithMinister

structure OccupationalHealthProgramObjects where
  identifiesRisksAndImpactsOnWorkers : Bool
  proposesMethodsToIdentifyControlOrEliminateRisks : Bool
  specifiesProviderAndPublicHealthDirectorServicesForEmployers : Bool

def section107_1CoreProgramObjectsCovered (facts : OccupationalHealthProgramObjects) : Bool :=
  facts.identifiesRisksAndImpactsOnWorkers && facts.proposesMethodsToIdentifyControlOrEliminateRisks &&
    facts.specifiesProviderAndPublicHealthDirectorServicesForEmployers

def section107_2PublicationComplies (commissionPublishedProgramsOnWebsite : Bool) : Bool :=
  commissionPublishedProgramsOnWebsite

inductive OccupationalHealthProgramPartner where
  | santeQuebec
  | nunavikRegionalBoard
  | creeBoardOfJamesBay
  deriving DecidableEq

def section108SpecificationsComply (partner : OccupationalHealthProgramPartner)
    (commissionPreparedWithMinister specifyExpectationsAndImplementationForTerritory
      specificToEachHealthRegion : Bool) : Bool :=
  commissionPreparedWithMinister && specifyExpectationsAndImplementationForTerritory &&
    (partner != .santeQuebec || specificToEachHealthRegion)

def section108TerritoryDeemedPartOfRegion
    (territoryUnderPartIV_3OfInuitAndNaskapiHealthServicesAct healthRegionContiguous : Bool) :
    Bool :=
  territoryUnderPartIV_3OfInuitAndNaskapiHealthServicesAct && healthRegionContiguous

def section109FrameworkAgreementRequirements
    (commissionAndMinisterConcludedAgreement accountsForSpecifications
      stipulatesMinimumContractContent stipulatesContractManagementAndReportingRules : Bool) : Bool :=
  commissionAndMinisterConcludedAgreement && accountsForSpecifications &&
    stipulatesMinimumContractContent && stipulatesContractManagementAndReportingRules

def section109SeparateRegionalReportingRequired (partner : OccupationalHealthProgramPartner) :
    Bool :=
  decide (partner = .santeQuebec)

def section109_1ServiceOfferComplies (partner : OccupationalHealthProgramPartner)
    (conformsToSpecifications describesMeansAndCosts specificToEachHealthRegion : Bool) : Bool :=
  conformsToSpecifications && describesMeansAndCosts &&
    (partner != .santeQuebec || specificToEachHealthRegion)

def section109_2ServiceContractRequirements (_partner : OccupationalHealthProgramPartner)
    (enteredByCommissionAndPartner undertakesNecessaryServicesUnderSpecifications
      containsFrameworkComponents containsRequiredServiceOffer filedWithMinisterByPartner : Bool) :
    Bool :=
  enteredByCommissionAndPartner && undertakesNecessaryServicesUnderSpecifications &&
    containsFrameworkComponents && containsRequiredServiceOffer && filedWithMinisterByPartner

def section110BudgetAllocationComplies (partner : OccupationalHealthProgramPartner)
    (commissionSetAnnualBudget allocatedAccordingToContract regionalDivisionBasedOnSpecificationsAndOffer :
      Bool) : Bool :=
  commissionSetAnnualBudget && allocatedAccordingToContract &&
    (partner != .santeQuebec || regionalDivisionBasedOnSpecificationsAndOffer)

inductive OccupationalHealthBudgetExpense where
  | contractedProfessionalTechnicalOrClericalStaff (professionalUnderHealthInsuranceAct : Bool)
  | necessaryExpertServices
  | examinationsAndAnalyses
  | requiredPremisesAndEquipment

def section110BudgetExpenseAuthorized (expense : OccupationalHealthBudgetExpense)
    (compliesWithApplicableHealthServicesStatute : Bool) : Bool :=
  compliesWithApplicableHealthServicesStatute &&
    match expense with
    | .contractedProfessionalTechnicalOrClericalStaff coveredProfessional => !coveredProfessional
    | _ => true

inductive OccupationalHealthRamqRemunerationRecipient where
  | physicianInChargeOfOccupationalHealth
  | otherHealthProfessionalUnderHealthInsuranceAct

def section111RamqRemunerationApplies (_recipient : OccupationalHealthRamqRemunerationRecipient)
    (providesServicesUnderChapter : Bool) : Bool :=
  providesServicesUnderChapter

def section111RemunerationComplies
    (paidByRegieDeLAssuranceMaladieDuQuebec inAccordanceWithSection19Agreements : Bool) : Bool :=
  paidByRegieDeLAssuranceMaladieDuQuebec && inAccordanceWithSection19Agreements

inductive OccupationalHealthPhysicianAcceptanceAuthority where
  | chiefExecutiveOfDesignatedSanteQuebecInstitution
  | executiveDirectorOfInuitAndNaskapiActInstitution
  | creeBoardOfJamesBay

def section117PhysicianMayBeAppointed (_authority : OccupationalHealthPhysicianAcceptanceAuthority)
    (applicationAcceptedUnderApplicableHealthAct publicHealthClinicalDepartmentMember
      holdsOccupationalHealthPracticePrivileges : Bool) : Bool :=
  applicationAcceptedUnderApplicableHealthAct && publicHealthClinicalDepartmentMember &&
    holdsOccupationalHealthPracticePrivileges

inductive OccupationalHealthCooperationProvider where
  | physicianInChargeOfOccupationalHealth
  | otherOccupationalHealthProvider

def section117_1ProgramPreparationCooperationRequired
    (_provider : OccupationalHealthCooperationProvider) (ministerRequested : Bool) : Bool :=
  ministerRequested

def section117_1PreventionOrActionPlanCooperationRequired
    (_provider : OccupationalHealthCooperationProvider)
    (employerRequested commissionOrPublicHealthDirectorConsidersAdvisableForWorkerHealth : Bool) :
    Bool :=
  employerRequested || commissionOrPublicHealthDirectorConsidersAdvisableForWorkerHealth

def section117_1MayRetainOtherProvider (considersOtherOccupationalHealthProviderNecessary : Bool) :
    Bool :=
  considersOtherOccupationalHealthProviderNecessary

def section120UnfavourableDecisionMayBeContested
    (section117ApplicationRefusedOrAcceptanceNotRenewed : Bool) (daysSinceNotification : Nat) :
    Bool :=
  section117ApplicationRefusedOrAcceptanceNotRenewed && decide (daysSinceNotification ≤ 60)

/-- The two inputs preserve the statutory filing condition and absence of a
decision transmitted within the stated period. The deeming rule is separate
from any procedural rules governing how that timing is established. -/
def section120NoDecisionReferralAvailable (noDecisionTransmittedWithinStatedPeriod : Bool)
    (daysSinceApplicationFiled : Nat) : Bool :=
  noDecisionTransmittedWithinStatedPeriod && decide (daysSinceApplicationFiled ≤ 150)

end QuebecLaw.OccupationalHealthAndSafety
