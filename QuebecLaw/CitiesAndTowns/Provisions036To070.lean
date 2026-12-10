namespace QuebecLaw.CitiesAndTowns.Provisions036To070

-- Sections 29–29.1.4
def municipalPropertyAuthorityException (immovable publicBody nonprofit
    childcareCentreOrDayCareForSetup : Prop) : Prop :=
  immovable ∧ (publicBody ∨ nonprofit ∨ childcareCentreOrDayCareForSetup)

def municipalPropertyTransactionProhibited (acquireOrBuildMainlyForLease gratuitousAlienation
    statutoryException : Prop) : Prop :=
  (acquireOrBuildMainlyForLease ∨ gratuitousAlienation) ∧ ¬ statutoryException

/-- Value is expressed in cents for the strict $50,000 threshold. -/
def municipalPropertyListEntryRequired (valueCents : Nat)
    (section29Immovable disposedOtherThanAuctionOrPublicTender : Prop) : Prop :=
  section29Immovable ∨ (5000000 < valueCents ∧ disposedOtherThanAuctionOrPublicTender)

def municipalPropertyListPublishedCompliantly (updatesPerYear : Nat)
    (municipalWebsiteOrOtherDesignatedByResolution : Prop) : Prop :=
  2 ≤ updatesPerYear ∧ municipalWebsiteOrOtherDesignatedByResolution

def municipalPropertyEntryDetailsComply (immovableIntendedForPersonsRequiringProtection
    description rentOrDisposalPrice counterpartyIdentity : Prop) : Prop :=
  ¬ immovableIntendedForPersonsRequiringProtection →
    description ∧ rentOrDisposalPrice ∧ counterpartyIdentity

def municipalityMayAcceptPowerDelegation (delegatesFromListedGovernmentActor
    lawAllowsDelegation : Prop) : Prop :=
  delegatesFromListedGovernmentActor ∧ lawAllowsDelegation

def governmentalResponsibilitiesAgreementGate (agreementWithQuebecGovernment
    agreementDefinesResponsibilitiesAssignedByActOrRegulation : Prop) : Prop :=
  agreementWithQuebecGovernment ∧ agreementDefinesResponsibilitiesAssignedByActOrRegulation

def municipalityMayJoinForResponsibilitiesAgreement (agreementUnderSection2911
    partnerMunicipalityOrMetropolitanCommunity : Prop) : Prop :=
  agreementUnderSection2911 ∧ partnerMunicipalityOrMetropolitanCommunity

def responsibilitiesAgreementPriority (agreementUnderSection2911 inconsistentStatuteOrRegulation :
    Prop) : Prop :=
  agreementUnderSection2911 ∧ inconsistentStatuteOrRegulation

-- Sections 29.2–29.5
def municipalFoodInspectionAgreementGate (governmentDesignatedMunicipality
    ministersFoodInspectionProvisions scopedToTerritoryOfParty : Prop) : Prop :=
  governmentDesignatedMunicipality ∧ ministersFoodInspectionProvisions ∧ scopedToTerritoryOfParty

def otherMunicipalityInspectionDelegationDoesNotExtendToProsecution (delegatedOtherTerritory
    offenceThere : Prop) : Prop :=
  delegatedOtherTerritory ∧ offenceThere

def foodInspectionMunicipalProsecutionGate (municipalityParty offenceInOwnTerritory
    coveredProvision agreementProvidesOtherwise : Prop) : Prop :=
  municipalityParty ∧ offenceInOwnTerritory ∧ coveredProvision ∧ ¬ agreementProvidesOtherwise

def municipalInfrastructureContractVoterApprovalRequired (municipalFinancialCommitment
    counterpartyMustBuildEnlargeOrSubstantiallyModifyMunicipalEquipmentOrInfrastructure
    constructionContract financedEnergyEfficiencyException intermunicipalAgreement : Prop) : Prop :=
  municipalFinancialCommitment ∧ counterpartyMustBuildEnlargeOrSubstantiallyModifyMunicipalEquipmentOrInfrastructure ∧
    ¬ (constructionContract ∨ financedEnergyEfficiencyException ∨ intermunicipalAgreement)

def municipalLandReserveOwnershipAllowed (immovable landReservePurpose : Prop) : Prop :=
  immovable ∧ landReservePurpose

def lowValueLandDisposalAvailable (parcelOfLittleValue transfereeAdjoiningOwner : Prop) : Prop :=
  parcelOfLittleValue ∧ transfereeAdjoiningOwner

-- Sections 29.10–29.12.2
def bandAgreementGate (qualifyingBandCouncil legalIntermunicipalAgreementType
    applicableMunicipalRulesMet : Prop) : Prop :=
  qualifyingBandCouncil ∧ legalIntermunicipalAgreementType ∧ applicableMunicipalRulesMet

def inMunicipalityReserveAgreementGate (indianActBandCouncil reserveWithinMunicipalTerritory
    councilHasAuthorityOverReserve relatesToMunicipalPowersOnReserve governmentApproved : Prop) :
    Prop :=
  indianActBandCouncil ∧ reserveWithinMunicipalTerritory ∧ councilHasAuthorityOverReserve ∧
    relatesToMunicipalPowersOnReserve ∧ governmentApproved

def reserveAgreementStatutoryPriority (approvedSection29101Agreement
    inconsistentGeneralLawSpecialActOrRegulation : Prop) : Prop :=
  approvedSection29101Agreement ∧ inconsistentGeneralLawSpecialActOrRegulation

def outsideQuebecMunicipalSupplyAgreementGate (listedCounterparty municipalJurisdiction
    municipalSupplyForProfitableUseOutsideQuebec externalRelationsAndExecutiveStatutesComplied :
    Prop) : Prop :=
  listedCounterparty ∧ municipalJurisdiction ∧ municipalSupplyForProfitableUseOutsideQuebec ∧
    externalRelationsAndExecutiveStatutesComplied

def municipalSubdelegationGate (municipalJurisdictionDelegated delegatorAuthorizes
    delegatorConditionsMet listedSubdelegate : Prop) : Prop :=
  municipalJurisdictionDelegated ∧ delegatorAuthorizes ∧ delegatorConditionsMet ∧ listedSubdelegate

-- Sections 29.13–29.17
def stateLandAgreementGate (routeUnderM252 routeUnderT81 : Prop) : Prop :=
  routeUnderM252 ∨ routeUnderT81

inductive StateLandMunicipalPower
  | acquireStateLand | manageDevelopDisposeLeaseAcquiredLand | leaseStateLandForManagement
  | acceptDelegatedResourceManagement | bylawForDelegatedRegulatoryPower
  deriving DecidableEq

def stateLandMunicipalPowerParagraph : StateLandMunicipalPower → Nat
  | .acquireStateLand => 1
  | .manageDevelopDisposeLeaseAcquiredLand => 2
  | .leaseStateLandForManagement => 3
  | .acceptDelegatedResourceManagement => 4
  | .bylawForDelegatedRegulatoryPower => 5

def stateLandAgreementProsecutionGate (section2913Agreement offenceInMunicipalTerritory
    concernedLegislativeOrRegulatoryProvision extentAuthorizedByAgreement : Prop) : Prop :=
  section2913Agreement ∧ offenceInMunicipalTerritory ∧ concernedLegislativeOrRegulatoryProvision ∧
    extentAuthorizedByAgreement

inductive StateLandFineDestination
  | containingCountyFund | municipalityFund | otherMinisterAuthorizedFund
  deriving DecidableEq

def stateLandFineDestination (otherFundAuthorized hasContainingCounty : Bool) :
    StateLandFineDestination :=
  if otherFundAuthorized then .otherMinisterAuthorizedFund
  else if hasContainingCounty then .containingCountyFund else .municipalityFund

def stateLandAgreementMinisterialPowerGate (assignedUnderT81Sections60To66OrA181Section68
    extentAuthorizedByAgreement : Prop) : Prop :=
  assignedUnderT81Sections60To66OrA181Section68 ∧ extentAuthorizedByAgreement

def associatedStatePropertyIncluded (buildingImprovementOrMovable situatedOnLand inStateDomain :
    Prop) : Prop :=
  buildingImprovementOrMovable ∧ situatedOnLand ∧ inStateDomain

def formerStatePropertyAppropriationBarred (municipalityStillOwnsAcquiredStateLand
    landOrPropertyCoveredAtAcquisition occupationPrescriptionOrAccession : Prop) : Prop :=
  municipalityStillOwnsAcquiredStateLand ∧ landOrPropertyCoveredAtAcquisition ∧
    occupationPrescriptionOrAccession

def formerStateLandDispositionComplies (municipalityAcquiredFromStateDomain agreementComplied
    useWithinJurisdiction alienation marketValue agreementAllowsDifferentPrice : Prop) : Prop :=
  municipalityAcquiredFromStateDomain ∧ agreementComplied ∧ (useWithinJurisdiction ∨ alienation) ∧
    (alienation → marketValue ∨ agreementAllowsDifferentPrice)

end QuebecLaw.CitiesAndTowns.Provisions036To070
