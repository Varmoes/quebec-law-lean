namespace QuebecLaw.QuebecCityTransitNetwork.Provisions001To031

/-- R-25.03 s. 1. Identifies tramway and rapid transit components and leaves route facts external.. -/
def networkProjectComponentInScope (statutoryTramwayRoute rapidBusOrMinibusService : Prop) : Prop :=
  statutoryTramwayRoute ∨ rapidBusOrMinibusService

/-- R-25.03 s. 2. Implementation agreement contents. -/
def networkImplementationAgreementsComply
    (ministerAgreementsWithCityAndCDPQInfra assignsResponsibilitiesAndReplacement
      specifiesFinancialResponsibilities specifiesInfrastructureOwnershipAndTransfer : Prop) : Prop
      :=
  ministerAgreementsWithCityAndCDPQInfra ∧ assignsResponsibilitiesAndReplacement ∧
    specifiesFinancialResponsibilities ∧ specifiesInfrastructureOwnershipAndTransfer

/-- R-25.03 s. 3. Responsible body must consult the Société de transport de Québec first when covered approval or authorization is required.. -/
def networkDecisionPriorConsultationRequired
    (governmentApprovalOrAuthorizationRequired treasuryBoardMeasureApprovalOrAuthorizationRequired :
      Prop) : Prop :=
  governmentApprovalOrAuthorizationRequired ∨ treasuryBoardMeasureApprovalOrAuthorizationRequired

/-- R-25.03 s. 4. CDPQ Infra rules govern despite C-65.1. -/
def cdpqInfraContractingRulesApply (contractDerivesFromCDPQInfraResponsibilitiesUnder2 : Prop) : Prop :=
  contractDerivesFromCDPQInfraResponsibilitiesUnder2

/-- R-25.03 s. 5. Mandatory 25% contracting clause and separate optional assembly clause. -/
def networkVehicleAcquisitionCanadaClauseComplies (mustContractQuarterOfValueInCanada : Prop) : Prop :=
  mustContractQuarterOfValueInCanada

/-- R-25.03 s. 6. No city fee or charge for specified certificates and permits.. -/
def networkPermitChargeProhibited
    (liableBodyResponsibleUnder2 necessaryApprovalCertificateBuildingOrOccupancyPermit
      chargeWithinCityAuthority : Prop) : Prop :=
  liableBodyResponsibleUnder2 ∧ necessaryApprovalCertificateBuildingOrOccupancyPermit ∧
    chargeWithinCityAuthority

/-- R-25.03 s. 7. Expropriation power and external statutory conditions.. -/
def quebecCityNetworkExpropriationAuthorized
    (propertyRequiredForConstructionOrOperation citiesAndTownsAct571And572Satisfied : Prop) : Prop
      :=
  propertyRequiredForConstructionOrOperation ∧ citiesAndTownsAct571And572Satisfied

/-- R-25.03 s. 10. Temporary permit restriction with urgent repair exception. -/
def networkExpropriationPermitRestrictionApplies
    (resolutionReceivedOrAdoptedAsApplicable withinSixMonthsOfAdoption propertyCovered urgentRepairs
      : Prop) : Prop :=
  resolutionReceivedOrAdoptedAsApplicable ∧ withinSixMonthsOfAdoption ∧ propertyCovered ∧ ¬ urgentRepairs

/-- R-25.03 s. 12. Agreement and ministerial approval. -/
def networkAssetTransferAgreementComplies
    (cityCDPQInfraAndTransitSocietyAreParties ministerApproved : Prop) : Prop :=
  cityCDPQInfraAndTransitSocietyAreParties ∧ ministerApproved

/-- R-25.03 s. 13. Borrower allocation and separate compensation cap. -/
def transitSocietyMustContractLongTermLoan
    (requiredLongTermLoanForNetworkAssets qualifyingGovernmentSubsidyForPrincipalAndInterest : Prop)
      : Prop :=
  requiredLongTermLoanForNetworkAssets ∧ qualifyingGovernmentSubsidyForPrincipalAndInterest

/-- R-25.03 s. 14. Asset-related succession and loan exclusion. -/
def networkAssetSuccessionApplies
    (rightOrObligationRelatesToTransferredAssets obligationOnTransferorsFinancingLoan : Prop) : Prop
      :=
  rightOrObligationRelatesToTransferredAssets ∧ ¬ obligationOnTransferorsFinancingLoan

/-- R-25.03 s. 15. Servitude without indemnity, termination on dismantling and separate publication trigger. -/
def networkServitudeApplies
    (qualifyingRoadOrImmovable siteRequiredForNetwork servitudeAgreementConcluded networkDismantled
      : Prop) : Prop :=
  qualifyingRoadOrImmovable ∧ siteRequiredForNetwork ∧ servitudeAgreementConcluded ∧ ¬ networkDismantled

/-- R-25.03 s. 22. Railway Act exclusion for the Network.. -/
def railwayActDisappliedToNetwork (isStatutoryNetwork : Prop) : Prop :=
  isStatutoryNetwork

/-- R-25.03 s. 22.1. Two named environmental assessment and government approval exceptions. -/
def networkRouteExemptFromImpactAssessmentAndSection315Approval
    (authorizedRouteExtensionTowardCharlesbourg saintRochToCharlesbourgRoute : Prop) : Prop :=
  authorizedRouteExtensionTowardCharlesbourg ∨ saintRochToCharlesbourgRoute

/-- R-25.03 s. 22.2. Automatic transfer of authorizations and separate applicant substitution. -/
def networkConstructionAuthorizationTransfers
    (relatesToNetworkConstruction bodyResponsibleUnder2 : Prop) : Prop :=
  relatesToNetworkConstruction ∧ bodyResponsibleUnder2

/-- R-25.03 s. 23. Historic deeming from January 1, 2018.. -/
def cityNetworkActDeemedDoneUnderAct (cityActConcerningProject onOrAfterJan1_2018 : Prop) : Prop :=
  cityActConcerningProject ∧ onOrAfterJan1_2018

/-- R-25.03 s. 23.1. City succeeds to rights and obligations of covered decisions.. -/
def citySucceedsToTransitSocietyDecision
    (societyDecisionConcerningProject onOrAfterJan1_2018 : Prop) : Prop :=
  societyDecisionConcerningProject ∧ onOrAfterJan1_2018

/-- R-25.03 s. 24. Information and documentation duty to Minister.. -/
def networkInformationProvisionRequired
    (ministerRequested documentsOrInformationConsideredUseful eligibleBodyOrTransitSociety : Prop) :
      Prop :=
  ministerRequested ∧ documentsOrInformationConsideredUseful ∧ eligibleBodyOrTransitSociety

/-- R-25.03 s. 24.1. Delegation to Mobilité Infra Québec with statutory exclusion and ministerial conditions.. -/
def networkMinisterialPowerDelegableToMobilite
    (powerOrFunctionUnderAct section26AdministrationFunction respectsMinisterConditions : Prop) :
      Prop :=
  powerOrFunctionUnderAct ∧ ¬ section26AdministrationFunction ∧ respectsMinisterConditions

/-- R-25.03 s. 25. Public report within 45 days after each March 30 and September 30 until completion.. -/
def networkProgressReportComplies
    (daysSinceReportingDate : Nat) (workNotCompleted reportPublic statesScheduleAndBudgetStatus :
      Prop) : Prop :=
  workNotCompleted → daysSinceReportingDate ≤ 45 ∧ reportPublic ∧ statesScheduleAndBudgetStatus

/-- R-25.03 s. 26. Responsible Minister.. -/
def networkActAdministrationAssigned (ministerOfTransport : Prop) : Prop :=
  ministerOfTransport

/-- R-25.03 s. 5. A vehicle acquisition contract may require Canadian final assembly. -/
def networkVehicleAssemblyClausePermitted (coveredMassTransitVehicleAcquisition : Prop) :
    Prop :=
  coveredMassTransitVehicleAcquisition

/-- R-25.03 s. 13. Compensation by the Société may not exceed the subsidy principal. -/
def networkAssetFinancingCompensationWithinCap (compensation subsidyPrincipal : Nat) : Prop :=
  compensation ≤ subsidyPrincipal

/-- R-25.03 s. 15. These events activate the mandatory publication rule. -/
def networkServitudePublicationRequired
    (servitudeEstablished roadManagementDevolvesUnderRoadsAct roadPermanentlyClosed
      servientLandDisposedWithoutInclusionInRoadRightOfWay : Prop) : Prop :=
  servitudeEstablished ∧
    (roadManagementDevolvesUnderRoadsAct ∨ roadPermanentlyClosed ∨
      servientLandDisposedWithoutInclusionInRoadRightOfWay)

/-- R-25.03 s. 22.1. Ministerial authorization under Q-2 s. 22 is preserved. -/
def priorEnvironmentalMinisterAuthorizationRequired (activityWithinQ2Section22 : Prop) : Prop :=
  activityWithinQ2Section22

/-- R-25.03 s. 22.2. The ongoing procedure remains, with replacement of the applicant. -/
def networkEnvironmentalApplicationContinuesWithResponsibleBody
    (ongoingAuthorizationProcessUnderQ2 bodyResponsibleUnder2 : Prop) : Prop :=
  ongoingAuthorizationProcessUnderQ2 ∧ bodyResponsibleUnder2

end QuebecLaw.QuebecCityTransitNetwork.Provisions001To031
