namespace QuebecLaw.TransportAct.Provisions142To188

/-- T-12, s. 48.12. -/
def schoolTransportCompetenceCertificateRequired
    (drivesVehicleUsedForCoveredSchoolTransport : Prop) : Prop :=
  drivesVehicleUsedForCoveredSchoolTransport

/-- T-12, s. 48.13. -/
def competenceCertificatePrerequisites
    (authorizedTrainingCompleted courseCostsPaid requirementsSatisfied : Prop) : Prop :=
  authorizedTrainingCompleted ∧ courseCostsPaid ∧ requirementsSatisfied

/-- T-12, s. 48.14. -/
def driverMustCarryCompetenceCertificate (drivesCoveredSchoolTransport : Prop) : Prop :=
  drivesCoveredSchoolTransport

/-- T-12, s. 48.15. -/
def competenceCertificateMustBeHandedOver
    (coveredDriver peaceOfficerRequestedInspection : Prop) : Prop :=
  coveredDriver ∧ peaceOfficerRequestedInspection

/-- T-12, s. 48.16. -/
def vehicleControllerMayAllowDrivingUnderCertificateRule
    (driverHoldsRequiredCompetenceCertificate : Prop) : Prop :=
  driverHoldsRequiredCompetenceCertificate

/-- T-12, s. 48.17. -/
def temporaryAttestationIssuanceGate
    (issuerAuthorized courseFeesPaid conditionalEmploymentContract issuanceFeePaid : Prop) : Prop :=
  issuerAuthorized ∧ courseFeesPaid ∧ conditionalEmploymentContract ∧ issuanceFeePaid

/-- T-12, s. 48.18. -/
def municipalTransitBylawGate
    (describesProposedService copySentToMinister northOrSouthShore approvedByRegionalAuthority : Prop) : Prop :=
  describesProposedService ∧
    copySentToMinister ∧ (northOrSouthShore → approvedByRegionalAuthority)

/-- T-12, s. 48.19. -/
def serviceCarrierEligible
    (publicTransitBody busPermitHolder contractedSchoolBusCarrier authorizedAutoOwner authorizedSystemOperator qualifyingOwnersAssociation : Prop) : Prop :=
  publicTransitBody ∨ busPermitHolder ∨ contractedSchoolBusCarrier ∨ authorizedAutoOwner ∨ authorizedSystemOperator ∨ qualifyingOwnersAssociation

/-- T-12, s. 48.23. -/
def passengerBasedContractContents
    (remunerationMainlyOrEntirelyPassengerBased projectedPassengerCountPerYear municipalShortfallClause : Prop) : Prop :=
  remunerationMainlyOrEntirelyPassengerBased → projectedPassengerCountPerYear ∧
    municipalShortfallClause

/-- T-12, s. 48.24. -/
def fareOrScheduleChangeMinimumWait (daysSincePublicationAndPosting : Nat) : Prop :=
  30 ≤ daysSincePublicationAndPosting

/-- T-12, s. 48.25. -/
def serviceChangeDraftNoticeLeadTime (publishedAndPosted : Prop) (daysBeforeAdoption : Nat) : Prop :=
  publishedAndPosted ∧ 30 ≤ daysBeforeAdoption

/-- T-12, s. 48.26. -/
def serviceChangeBylawCopyDueToMinister (bylawChangesService : Prop) : Prop :=
  bylawChangesService

/-- T-12, s. 48.28. -/
def crossTerritoryDraftDeliveryGate
    (sentToTransitBodyAndEachConcernedMunicipality : Prop) (daysBeforeScheduledAdoption : Nat) : Prop :=
  sentToTransitBodyAndEachConcernedMunicipality ∧ 30 ≤ daysBeforeScheduledAdoption

/-- T-12, s. 48.29. -/
def municipalityMustAttachReceivedNotices
    (caseUnderSectionFortyEightTwentyEight sendingBylawToMinister : Prop) : Prop :=
  caseUnderSectionFortyEightTwentyEight ∧ sendingBylawToMinister

/-- T-12, s. 48.30. -/
def specialEventTemporaryServiceGate
    (specialEvent qualifyingCarrier temporaryWithinMunicipality : Prop) (competesWithPermittedService : Bool) : Prop :=
  specialEvent ∧
    qualifyingCarrier ∧ temporaryWithinMunicipality ∧ competesWithPermittedService = false

/-- T-12, s. 48.31. -/
def municipalPropertyAcquisitionOrLeasePower (forOrganizingPublicTransitService : Prop) : Prop :=
  forOrganizingPublicTransitService

/-- T-12, s. 48.32. -/
def commissionJurisdictionExcluded
    (transportSuppliedUnderSectionsFortyEightEighteenToThirtyOne : Prop) : Prop :=
  transportSuppliedUnderSectionsFortyEightEighteenToThirtyOne

/-- T-12, s. 48.33. -/
def permitAuthorizationDeemedGranted
    (otherwiseSubjectToLocalAuthorization : Prop) (daysSinceCommissionApplication : Nat) (refusalIndicatedWithinSixtyDays : Bool) : Prop :=
  otherwiseSubjectToLocalAuthorization ∧
    60 ≤ daysSinceCommissionApplication ∧ refusalIndicatedWithinSixtyDays = false

/-- T-12, s. 48.34. -/
def defaultServiceComponents (routes frequency schedule : Prop) : Prop :=
  routes ∧ frequency ∧ schedule

/-- T-12, s. 48.35. -/
def municipalTransitPromotionPower
    (appropriateMeasure otherOrganizedPublicTransitOrSupportForUsersAndOrganizers : Prop) : Prop :=
  appropriateMeasure ∧ otherOrganizedPublicTransitOrSupportForUsersAndOrganizers

/-- T-12, s. 48.36. -/
def municipalBusSubsidyGate
    (resolution busPermitHolder servesTerritoryOrMaintainsRouteThere : Prop) : Prop :=
  resolution ∧ busPermitHolder ∧ servesTerritoryOrMaintainsRouteThere

/-- T-12, s. 48.36.1. -/
def municipalInspectorEligibility
    (municipalEmployeeOrOfficer contractedCarrierEmployee : Prop) : Prop :=
  municipalEmployeeOrOfficer ∨ contractedCarrierEmployee

/-- T-12, s. 48.36.2. -/
def inspectorMayRequireTicket (ticketIssuedUnderMunicipalAuthority : Prop) : Prop :=
  ticketIssuedUnderMunicipalAuthority

/-- T-12, s. 48.36.3. -/
def inspectorMustProduceCertificate (certificateRequested : Prop) : Prop :=
  certificateRequested

end QuebecLaw.TransportAct.Provisions142To188
