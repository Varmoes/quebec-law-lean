namespace QuebecLaw.TransportMinistry.Provisions001To050

/-- M-28 s. 1. Department direction and administration. -/
def transportDepartmentDirectedByMinister (isMinisterOfTransport : Prop) : Prop :=
  isMinisterOfTransport

/-- M-28 s. 2. Policy responsibilities.. -/
def transportMinisterPolicyFunctionInScope
    (preparesOrProposesTransportAndRoadPolicies implementsOrSupervisesPolicies : Prop) : Prop :=
  preparesOrProposesTransportAndRoadPolicies ∨ implementsOrSupervisesPolicies

/-- M-28 s. 3. Selected inventory and assessment function. -/
def transportMinisterInventoryResponsibility
    (inventoryOfTransportMeansAndSystems evaluatesEffectiveness : Prop) : Prop :=
  inventoryOfTransportMeansAndSystems ∧ evaluatesEffectiveness

/-- M-28 s. 4. Appointment, supervision and day-to-day administration.. -/
def deputyTransportMinisterAdministrationComplies
    (governmentAppointed worksUnderMinisterDirection supervisesAndAdministersDailyBusiness : Prop) :
      Prop :=
  governmentAppointed ∧ worksUnderMinisterDirection ∧ supervisesAndAdministersDailyBusiness

/-- M-28 s. 5. Signature gives legal force. -/
def deputyMinisterOfficialSignatureEffective
    (deputyOfficialSignature documentWithinDepartmentJurisdiction : Prop) : Prop :=
  deputyOfficialSignature ∧ documentWithinDepartmentJurisdiction

/-- M-28 s. 6. Personnel appointment rule.. -/
def transportDepartmentEmployeeAppointmentComplies (appointedUnderPublicServiceAct : Prop) : Prop :=
  appointedUnderPublicServiceAct

/-- M-28 s. 7. Signatory and facsimile conditions. -/
def transportDepartmentDocumentSignatureComplies
    (ministerOrDeputySigned authorizedFunctionarySigned facsimileUsed governmentPermittedFacsimile
      countersignedByMinisterAuthorizedPerson : Prop) : Prop :=
  (ministerOrDeputySigned ∨ authorizedFunctionarySigned) ∧ (facsimileUsed →
    governmentPermittedFacsimile ∧ countersignedByMinisterAuthorizedPerson)

/-- M-28 s. 8. Certified copy has same force as original.. -/
def transportDepartmentRecordCopyAuthentic
    (copyFromDepartmentRecords certifiedByMinisterDeputyOrAssistantDeputy : Prop) : Prop :=
  copyFromDepartmentRecords ∧ certifiedByMinisterDeputyOrAssistantDeputy

/-- M-28 s. 9. Access to land for preparatory work, time limit and no-damage condition. -/
def transportPreparatoryLandWorkAuthorized
    (authorizedOfficerEmployeeOrDesignee reasonableTime preparatoryWorkRelatedToMission
      causesLandDamage : Prop) : Prop :=
  authorizedOfficerEmployeeOrDesignee ∧ reasonableTime ∧ preparatoryWorkRelatedToMission ∧ ¬
    causesLandDamage

/-- M-28 s. 9.1. Legal authority for safety order and related report. -/
def transportInfrastructureSafetyOrderAuthorized
    (aimsAtSafetyAssessment recipientContractorOrOwner coveredTransportInfrastructure : Prop) : Prop
      :=
  aimsAtSafetyAssessment ∧ recipientContractorOrOwner ∧ coveredTransportInfrastructure

/-- M-28 s. 10. Agreement counterparty and applicable-law gate.. -/
def transportExternalAgreementAuthorized
    (eligibleGovernmentOrInternationalCounterparty compliesWithApplicableLaws : Prop) : Prop :=
  eligibleGovernmentOrInternationalCounterparty ∧ compliesWithApplicableLaws

/-- M-28 s. 10.1. Road grant power including specified recognized communities. -/
def transportRoadSubsidyGrantAuthorized
    (qualifyingMunicipalityOrCommunity qualifyingRoadWork ministerialConditionsSatisfied : Prop) :
      Prop :=
  qualifyingMunicipalityOrCommunity ∧ qualifyingRoadWork ∧ ministerialConditionsSatisfied

/-- M-28 s. 10.2. Requires conformity with governing regulation.. -/
def transportRoadSubsidyRegulatoryCompliance
    (subsidyUnder101 conformsToPublicAdministrationActRegulation : Prop) : Prop :=
  subsidyUnder101 → conformsToPublicAdministrationActRegulation

/-- M-28 s. 11. Property acquisition or lease for section 3 purposes.. -/
def transportMissionPropertyAcquisitionAuthorized
    (ministerConsidersNecessaryForSection3 agreementExpropriationOrLease : Prop) : Prop :=
  ministerConsidersNecessaryForSection3 ∧ agreementExpropriationOrLease

/-- M-28 s. 11.0.1. Land reserve route. -/
def transportCompensationReserveAcquisitionAuthorized
    (acquisitionByAgreementOrExpropriation environmentalMinisterConsulted
      propertyForRestorationOrCreationReserve : Prop) : Prop :=
  acquisitionByAgreementOrExpropriation ∧ environmentalMinisterConsulted ∧
    propertyForRestorationOrCreationReserve

/-- M-28 s. 11.1. Public works acquisition and separate shared infrastructure route. -/
def transportAcquisitionForGovernmentWorksAuthorized
    (onBehalfOfGovernmentDepartmentOrAgency agreementOrExpropriation
      necessaryForPublicWorksBuildingsOrAccess : Prop) : Prop :=
  onBehalfOfGovernmentDepartmentOrAgency ∧ agreementOrExpropriation ∧
    necessaryForPublicWorksBuildingsOrAccess

/-- M-28 s. 11.1.1. First and second paragraphs of CCQ 3042 apply.. -/
def civilCode3042AppliesToTransportAcquisition
    (ministerAcquisitionByAgreementUnderLegislativeProvision : Prop) : Prop :=
  ministerAcquisitionByAgreementUnderLegislativeProvision

/-- M-28 s. 11.1.2. Notice and registration powers in covered process.. -/
def transportMinisterMayGiveAndRegisterExpropriationNotices
    (ministerConductingExpropriation noticesUnderExpropriationAct38 : Prop) : Prop :=
  ministerConductingExpropriation ∧ noticesUnderExpropriationAct38

/-- M-28 s. 11.2. Acquisition in satisfaction of Revenue obligation. -/
def transportMayAcquireRoadPropertyForRevenueObligation
    (revenueMinisterRequested immovableAlreadyServingAsRoad
      obtainsFullOrPartialPaymentOfRevenueObligation : Prop) : Prop :=
  revenueMinisterRequested ∧ immovableAlreadyServingAsRoad ∧ obtainsFullOrPartialPaymentOfRevenueObligation

/-- M-28 s. 11.3. Acquisition power for disused railway area.. -/
def disusedRailwayLandAcquisitionAuthorized
    (disusedRailwayArea acquisitionByAgreementOrExpropriation : Prop) : Prop :=
  disusedRailwayArea ∧ acquisitionByAgreementOrExpropriation

/-- M-28 s. 11.4. State-domain disposal and separate department-property route. -/
def ministerAcquiredPropertyMayBeDisposedOf
    (acquiredByMinister noLongerNeeded compliesWithSection115 : Prop) : Prop :=
  acquiredByMinister ∧ noLongerNeeded ∧ compliesWithSection115

/-- M-28 s. 11.5. Regulation or qualifying Caisse project exception.. -/
def transportImmovableDispositionComplies
    (qualifyingSharedTransitDisposition regulatoryConditionsMet : Prop) : Prop :=
  qualifyingSharedTransitDisposition ∨ regulatoryConditionsMet

/-- M-28 s. 11.5.1. Strict value cap and contiguity. -/
def gratuitousCadastralTransferAuthorized
    (immovableValueDollars : Nat) (duringCadastralRenovation contiguousLotOwner : Prop) : Prop :=
  immovableValueDollars < 5000 ∧ duringCadastralRenovation ∧ contiguousLotOwner

/-- M-28 s. 11.6. Permits stipulations in the Minister's contracts. -/
def ministerSmallBulkTruckingStipulationPermitted
    (ministerPartyToContractForSection3i coveredSmallEnterpriseSubscribesToLicensedBrokerage : Prop)
      : Prop :=
  ministerPartyToContractForSection3i ∧ coveredSmallEnterpriseSubscribesToLicensedBrokerage

/-- M-28 s. 11.7. Government aviation services. -/
def transportGovernmentAviationServiceInScope
    (supportsGovernmentMission charterOrAirTransportService : Prop) : Prop :=
  supportsGovernmentMission ∧ charterOrAirTransportService

/-- M-28 s. 12. Six-month tabling.. -/
def transportDepartmentAnnualReportTimely
    (withinSixMonthsAfterFiscalYearEnd tabledInNationalAssembly : Prop) : Prop :=
  withinSixMonthsAfterFiscalYearEnd ∧ tabledInNationalAssembly

/-- M-28 s. 12.1. Regulation subjects for covered property, facilities and equipment.. -/
def transportPropertyRegulationSubjectAllowed
    (coveredMinisterOrPartnerProperty enumeratedPropertyUseRegulationSubject : Prop) : Prop :=
  coveredMinisterOrPartnerProperty ∧ enumeratedPropertyUseRegulationSubject

/-- M-28 s. 12.1.1. Statutory authority for restrictions on towing or road service.. -/
def towingRestrictionByRegulationAuthorized
    (specifiedPublicRoadMaintainedByMinisterOrPartner concernsTowTruckServices : Prop) : Prop :=
  specifiedPublicRoadMaintainedByMinisterOrPartner ∧ concernsTowTruckServices

/-- M-28 s. 12.2. Contractual exception power.. -/
def contractMayAuthorizeOtherwiseProhibitedActivity
    (prohibitedUnder121Or1211 ministerContractAuthorizes : Prop) : Prop :=
  prohibitedUnder121Or1211 ∧ ministerContractAuthorizes

/-- M-28 s. 12.2.1. Removal authority and contractual exception. -/
def peaceOfficerRemovalAuthorityApplies
    (officerInPerformanceOfActDuties reasonableGroundsObjectUsedInCoveredContravention
      contractAuthorizesPersonOrAgent : Prop) : Prop :=
  officerInPerformanceOfActDuties ∧ reasonableGroundsObjectUsedInCoveredContravention ∧ ¬
    contractAuthorizesPersonOrAgent

/-- M-28 s. 12.3. Removal and storage at owner expense. -/
def ministerMayRemoveRegulatoryObject
    (objectLeftOnPropertyContraryToSection121Regulation : Prop) : Prop :=
  objectLeftOnPropertyContraryToSection121Regulation

/-- M-28 s. 12.4. Fine range and separate offence gate.. -/
def transportRegulatoryFineWithinLimits (dollars : Nat) : Prop :=
  50 ≤ dollars ∧ dollars ≤ 200

/-- M-28 s. 12.4.1. Natural and other person ranges. -/
def transportInspectionObstructionFineWithinLimits (dollars : Nat) (naturalPerson : Bool) : Prop :=
  if naturalPerson then 1000 ≤ dollars ∧ dollars ≤ 5000 else 3000 ≤ dollars ∧ dollars ≤ 15000

/-- M-28 s. 12.9. Ten days after Gazette publication or later stated date. -/
def transportRegulationEffectiveDate
    (publicationDay : Nat) (specifiedLaterDay : Option Nat) : Nat := max (publicationDay + 10)
      (specifiedLaterDay.getD 0)

/-- M-28 s. 12.10. Advisory board or committee power, subject to others' statutory duties. -/
def transportAdvisoryBoardAuthority
    (advisoryOrAssignedStatutoryFunction respectsOtherBoardsStatutoryDuties : Prop) : Prop :=
  advisoryOrAssignedStatutoryFunction ∧ respectsOtherBoardsStatutoryDuties

/-- M-28 s. 11.1. Acquisition for a qualifying shared transportation project. -/
def transportAcquisitionForSharedProjectAuthorized
    (forCaisseOrEligibleSubsidiary governmentAuthorizedAndConditionsMet
      necessaryForProjectUnderT12Section8810 agreementOrExpropriation : Prop) : Prop :=
  forCaisseOrEligibleSubsidiary ∧ governmentAuthorizedAndConditionsMet ∧
    necessaryForProjectUnderT12Section8810 ∧ agreementOrExpropriation

/-- M-28 s. 11.4. Disposal of qualifying immovables from another department. -/
def ministerMayDisposeOfOtherDepartmentImmovable
    (acquiredByOtherDepartmentOrAgency otherEntityUnableToDispose noLongerNeeded : Prop) :
    Prop :=
  acquiredByOtherDepartmentOrAgency ∧ otherEntityUnableToDispose ∧ noLongerNeeded

/-- M-28 s. 11.5.1. Written consent precedes cadastral entry, and land file opening transfers title. -/
def gratuitousCadastralTransferCompletion
    (authorizedGratuitousTransfer ownerConsentedInWriting surveyorAuthorized landFileOpened :
      Prop) : Prop :=
  authorizedGratuitousTransfer ∧ ownerConsentedInWriting ∧ surveyorAuthorized ∧ landFileOpened

/-- M-28 s. 12.4. Specified statutory and regulatory breaches. -/
def transportRegulatoryOffenceGround
    (contravenes91 contravenesDesignatedRegulationUnder121 contravenesRegulationUnder1211 : Prop) :
    Prop :=
  contravenes91 ∨ contravenesDesignatedRegulationUnder121 ∨ contravenesRegulationUnder1211

/-- M-28 s. 12.4.1. Four classes of conduct against an inspection or inquiry. -/
def transportInspectionObstructionOffenceGround
    (hindersOfficerOrInquirer misleadsByConcealmentOrMisrepresentation
      refusesEntitledInformationOrDocument concealsOrDestroysRelevantDocumentOrProperty : Prop) :
    Prop :=
  hindersOfficerOrInquirer ∨ misleadsByConcealmentOrMisrepresentation ∨
    refusesEntitledInformationOrDocument ∨ concealsOrDestroysRelevantDocumentOrProperty

end QuebecLaw.TransportMinistry.Provisions001To050
