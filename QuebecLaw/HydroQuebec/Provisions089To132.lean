namespace QuebecLaw.HydroQuebec.Provisions089To132

/-- H-5 s. 20.5. Part-year officer ranking rule. -/
def hydroQuebecPartYearOfficerDisclosureRequired (servedPartOfReportPeriod
    annualizedItemsPlusPaidVariablePayRankInTopFive : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (servedPartOfReportPeriod ∧
    annualizedItemsPlusPaidVariablePayRankInTopFive)

/-- H-5 s. 20.6. Full disclosure in departure report irrespective of payment deferral. -/
def hydroQuebecSeveranceDisclosureComplies (reportCoversOfficerDeparture entireSeveranceDisclosed :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (reportCoversOfficerDeparture → entireSeveranceDisclosed)

/-- H-5 s. 20.7. Corporate governance form and specifications imported. -/
def hydroQuebecManagementReportFormComplies (coveredSection20Point4Or5Items
    includedInPrescribedFormWithAdaptations : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredSection20Point4Or5Items →
    includedInPrescribedFormWithAdaptations)

/-- H-5 s. 21.1. Information duty for company and subsidiaries. -/
def hydroQuebecMinisterInformationRequestComplies (ministerRequiresCompanyOrSubsidiaryInformation
    suppliedByCompany : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (ministerRequiresCompanyOrSubsidiaryInformation → suppliedByCompany)

/-- H-5 s. 21.5. Required joint audit and report. -/
def hydroQuebecAuditAndAnnualReportComply
    (annualJointAuditByAuditorGeneralAndGovernmentAppointedExternalAuditor
    jointReportAccompaniesAnnualManagementReport : Prop) (verifiedArchivedVersionApplies : Prop) : Prop
    :=
  verifiedArchivedVersionApplies ∧
    (annualJointAuditByAuditorGeneralAndGovernmentAppointedExternalAuditor ∧
    jointReportAccompaniesAnnualManagementReport)

/-- H-5 s. 21.6. Four-year hearing interval in whole years. -/
def hydroQuebecParliamentaryHearingIntervalComplies (yearsSincePreviousHearing : Nat)
    (competentCommitteeHearsChiefExecutiveOnAdministrativeManagement : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (yearsSincePreviousHearing ≤ 4 ∧
    competentCommitteeHearsChiefExecutiveOnAdministrativeManagement)

/-- H-5 s. 22. Integrated plan procurement and proposal duties. -/
def hydroQuebecIntegratedSupplyMandateCore (securesTargetSupplyWithinPlanTime
    proposesElectricComponentToMinister : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (securesTargetSupplyWithinPlanTime ∧
    proposesElectricComponentToMinister)

/-- H-5 s. 22.0.0.1. Class share as numerator over positive total consumption. -/
def hydroQuebecHeritageShareRatioCore (classConsumption totalClassConsumption shareNumerator
    shareDenominator : Nat) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (0 < totalClassConsumption ∧ classConsumption ≤ totalClassConsumption
    ∧ shareNumerator = classConsumption ∧ shareDenominator = totalClassConsumption)

/-- H-5 s. 22.0.0.1. Quantity in TWh after applying the statutory exclusions. -/
def hydroQuebecHeritagePoolSupplyDutyComplies (coveredHeritageSupplyTWh : Nat)
    (requiredSupplySecurityAndReliabilityServicesIncluded verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ coveredHeritageSupplyTWh = 165 ∧
    requiredSupplySecurityAndReliabilityServicesIncluded

/-- H-5 s. 22.0.0.2. Zero floor for three-year CPI average in consistent rate units. -/
def hydroQuebecHeritageSupplyInflationRateCore (averageOfThreeAnnualCpiChanges applicableRate : Int)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (applicableRate = max 0 averageOfThreeAnnualCpiChanges)

/-- H-5 s. 22.0.0.3. Authorization of price and conditions agreements. -/
def hydroQuebecExclusiveDistributorSupplyAgreementAuthorized (coveredExclusiveDistributor
    agreementSetsPriceAndConditions governmentAuthorized bothMinistersRecommended : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredExclusiveDistributor ∧ agreementSetsPriceAndConditions ∧
    governmentAuthorized ∧ bothMinistersRecommended)

/-- H-5 s. 22.0.1. Special contract exception. -/
def hydroQuebecSpecialContractDistributionRateAuthority (specialContract
    bothRequiredMinisterialRecommendations governmentFixesRatesAndConditions : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (specialContract ∧ bothRequiredMinisterialRecommendations ∧
    governmentFixesRatesAndConditions)

/-- H-5 s. 23. Application and comparable-market benchmark. -/
def hydroQuebecPublicFastChargingRatesCore (companyApplied publicFastChargingServiceEstablishedByCompany
    regieSetsRatesAndServiceConditionsReflectingComparableMarket : Prop) (verifiedArchivedVersionApplies
    : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (companyApplied ∧ publicFastChargingServiceEstablishedByCompany ∧
    regieSetsRatesAndServiceConditionsReflectingComparableMarket)

/-- H-5 s. 26. Express statutory restriction text. -/
def hydroQuebecDivisionDecisionStatutoryReviewBar (companyDecisionUnderCoveredDivision : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (companyDecisionUnderCoveredDivision)

/-- H-5 s. 27. Ordinary financing authorization. -/
def hydroQuebecBorrowingAndSecurityIssuanceAuthorized (governmentAuthorized
    borrowingOrIssuingNotesOrBonds : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (governmentAuthorized ∧ borrowingOrIssuingNotesOrBonds)

/-- H-5 s. 27.1. Legacy exception to section 3(2), date in YYYYMMDD. -/
def hydroQuebecReplacementInstrumentLegacyExceptionApplies (loanDate : Nat)
    (certificateReplacesQualifyingNegotiableInstrument : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (loanDate < 19781001 ∧
    certificateReplacesQualifyingNegotiableInstrument)

/-- H-5 s. 27.2. Ordinary authorization requirement for other financing. -/
def hydroQuebecOtherFinancingAuthorized (governmentAuthorized financingByOtherMeansOrRelatedContract :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (governmentAuthorized ∧ financingByOtherMeansOrRelatedContract)

/-- H-5 s. 27.3. No separate approval within plan. -/
def hydroQuebecPlanTransactionNeedsNoSeparateAuthorization
    (insideGovernmentAuthorizedBorrowingOrFinancingPlan transactionWithinApprovedLimits : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (insideGovernmentAuthorizedBorrowingOrFinancingPlan ∧
    transactionWithinApprovedLimits)

/-- H-5 s. 27.4. Property acquisition power tied to division. -/
def hydroQuebecFinancingPropertyAcquisitionCore (acquiredForPurposesOfFinancingDivision : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (acquiredForPurposesOfFinancingDivision)

/-- H-5 s. 28. Government guarantee scope. -/
def hydroQuebecGovernmentGuaranteeCore (companyLoanPrincipalAndInterest companyPaymentObligation
    governmentConditionsMet : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ ((companyLoanPrincipalAndInterest ∨ companyPaymentObligation) ∧
    governmentConditionsMet)

/-- H-5 s. 29. Thirty-day notice for covered preparatory work. -/
def hydroQuebecPreparatoryWorkNoticeTimely (daysBeforeWork : Nat)
    (preparatoryWorkForCoveredAcquisitionOrConstruction informedMinister : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (preparatoryWorkForCoveredAcquisitionOrConstruction ∧
    informedMinister ∧ 30 ≤ daysBeforeWork)

/-- H-5 s. 30. Municipal agreement or Régie fallback. -/
def hydroQuebecPublicPlaceInstallationConditionsCore (coveredPublicPlace agreedMunicipalConditionsMet
    noMunicipalAgreement regieFixedConditionsOnApplicationAndConditionsMet : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredPublicPlace ∧ (agreedMunicipalConditionsMet ∨
    (noMunicipalAgreement ∧ regieFixedConditionsOnApplicationAndConditionsMet)))

/-- H-5 s. 31. Apparatus exemption. -/
def hydroQuebecApparatusExemptFromOwnerSeizure (companyPlacedCoveredApparatusInImmovable
    seizureByOrAgainstOwner : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (companyPlacedCoveredApparatusInImmovable ∧ seizureByOrAgainstOwner)

/-- H-5 s. 32. Allocation of State property or waterpower. -/
def hydroQuebecStatePropertyDevelopmentAllocationAvailable (ministerWithinCompetence
    stateDomainImmovableOrWaterpower requiredForCompanyMission developmentPurpose
    ministerialConditionsMet : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (ministerWithinCompetence ∧ stateDomainImmovableOrWaterpower ∧
    requiredForCompanyMission ∧ developmentPurpose ∧ ministerialConditionsMet)

/-- H-5 s. 33. Authority and parliamentary exception. -/
def hydroQuebecCoveredExpropriationAuthorizationCore (governmentAuthorized
    qualifyingExpropriationPurpose parliamentaryAuthorizationRequired parliamentaryAuthorizationGiven :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (governmentAuthorized ∧ qualifyingExpropriationPurpose ∧
    (parliamentaryAuthorizationRequired → parliamentaryAuthorizationGiven))

/-- H-5 s. 34. Whole taking authority when part needed. -/
def hydroQuebecWholeImmovableExpropriationAvailable (portionOnlyRequired
    governmentAuthorizedEntireTaking : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (portionOnlyRequired ∧ governmentAuthorizedEntireTaking)

/-- H-5 s. 35. Timing even before work authorization. -/
def hydroQuebecProspectiveExpropriationTimingAvailable (existingExpropriationPower proposedWork : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (existingExpropriationPower ∧ proposedWork)

/-- H-5 s. 36. Property acquisition near adjoining province. -/
def hydroQuebecBorderPropertyAcquisitionCore (governmentAuthorized
    qualifyingPropertyAcrossOrNearProvincialBoundary : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (governmentAuthorized ∧
    qualifyingPropertyAcrossOrNearProvincialBoundary)

/-- H-5 s. 37. Intergovernmental agreement authority. -/
def hydroQuebecNavigableWaterAgreementAvailable (governmentAuthorized relatesToWorkInNavigableRiver
    agreementWithCanada : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (governmentAuthorized ∧ relatesToWorkInNavigableRiver ∧
    agreementWithCanada)

/-- H-5 s. 38. Scope notwithstanding public use or another non-expropriability rule, with statutory
    exception. -/
def hydroQuebecPublicUseExpropriationOverrideCore (otherwiseWithinActExpropriationPower coveredImmovable
    protectedBy1943ActChapter20 : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (otherwiseWithinActExpropriationPower ∧ coveredImmovable ∧ ¬
    protectedBy1943ActChapter20)

/-- H-5 s. 39. Authorization trigger. -/
def hydroQuebecControllingInterestAcquisitionRequiresAuthorization (acquiresOrHoldsSharesOrInterests
    establishesStatutoryControl : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (acquiresOrHoldsSharesOrInterests ∧ establishesStatutoryControl)

/-- H-5 s. 39.0.1. Financial assistance gate. -/
def hydroQuebecSharedTransportElectrificationAssistanceAuthorized (eligibleRecipient
    fixedEquipmentNecessaryForSharedTransportElectrification governmentAuthorized
    jointlyRecommendedByResponsibleMinisters : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (eligibleRecipient ∧
    fixedEquipmentNecessaryForSharedTransportElectrification ∧ governmentAuthorized ∧
    jointlyRecommendedByResponsibleMinisters)

/-- H-5 s. 39.1. Statutory Phase I object. -/
def jamesBayEnergyCorporationDevelopmentObjectCore (onBehalfOfHydroQuebec forCoveredPhaseOneDevelopment
    : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (onBehalfOfHydroQuebec ∧ forCoveredPhaseOneDevelopment)

end QuebecLaw.HydroQuebec.Provisions089To132
