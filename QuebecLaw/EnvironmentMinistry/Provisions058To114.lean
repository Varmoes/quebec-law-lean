namespace QuebecLaw.EnvironmentMinistry.Provisions058To114

/-- M-30.001 s. 15.4.38. Financing within ministerial functions and subject to other fund availability.
    -/
def environmentFundMeasureEligible (withinMinisterFunctions
    financingProvidedOrAvailableFromOtherMinisterialFund : Prop) : Prop :=
  withinMinisterFunctions ∧ ¬ financingProvidedOrAvailableFromOtherMinisterialFund

/-- M-30.001 s. 15.4.39. Matching earmarked sums to related measures. -/
def environmentFundEarmarkApplies (creditedForMatterUnder38 measureRelatesToMatter : Prop) : Prop :=
  creditedForMatterUnder38 → measureRelatesToMatter

/-- M-30.001 s. 15.4.40. Environment Quality Act revenue allocation and fund exclusions. -/
def environmentQualityRevenueCreditedToEnvironmentFund (collectedUnderEnvironmentQualityActOrRegulations
    requiredForClimateFund requiredForBlueFund : Prop) : Prop :=
  collectedUnderEnvironmentQualityActOrRegulations ∧ ¬ requiredForClimateFund ∧ ¬ requiredForBlueFund

/-- M-30.001 s. 15.4.41. Earmark for qualifying threatened, vulnerable or potentially designated plants
    and habitats. -/
def plantSpeciesConservationEarmarkComplies (collectedUnderListedProvision
    financingQualifyingConservationOrManagementProject : Prop) : Prop :=
  collectedUnderListedProvision → financingQualifyingConservationOrManagementProject

/-- M-30.001 s. 15.4.41.1. Eligible purposes and 85% geographic earmark. -/
def wetlandsCompensationAllocationComplies (regionalSharePercent : Nat) (coveredContribution
    fromProjectInRegionalCounty wetlandRestorationCreationOrNoNetLossUse
    regionalCountyOrIntegratedWaterManagementZoneUse : Prop) : Prop :=
  coveredContribution → wetlandRestorationCreationOrNoNetLossUse ∧ (fromProjectInRegionalCounty →
    regionalSharePercent = 85 ∧ regionalCountyOrIntegratedWaterManagementZoneUse)

/-- M-30.001 s. 15.4.41.2. Residual materials management earmark. -/
def wasteChargeAllocationComplies (derivedFromPrescribedResidualDisposalCharges
    financesResidualMaterialsManagementMeasure : Prop) : Prop :=
  derivedFromPrescribedResidualDisposalCharges → financesResidualMaterialsManagementMeasure

/-- M-30.001 s. 15.4.41.4. Contaminated soil management earmark. -/
def contaminatedSoilRevenueAllocationComplies (collectedForContaminatedSoilUnderActOrRegulations
    financesContaminatedSoilManagementMeasure : Prop) : Prop :=
  collectedForContaminatedSoilUnderActOrRegulations → financesContaminatedSoilManagementMeasure

/-- M-30.001 s. 15.4.41.5. Reduction and rationalization program earmark. -/
def pesticideRevenueAllocationComplies (collectedUnderPesticidesAct
    financesProgramFosteringReductionAndRationalization : Prop) : Prop :=
  collectedUnderPesticidesAct → financesProgramFosteringReductionAndRationalization

/-- M-30.001 s. 15.4.42. Financial reporting and applicable RCM and integrated water management zone
    identification. -/
def environmentFundAnnualReportComplies (underSeparateHeading expendituresAndInvestmentsByClass
    revenueNatureAndEvolution financedWetlandOrWaterBodyMeasure geographicInformationPresent : Prop) :
    Prop :=
  underSeparateHeading ∧ expendituresAndInvestmentsByClass ∧ revenueNatureAndEvolution ∧
    (financedWetlandOrWaterBodyMeasure → geographicInformationPresent)

/-- M-30.001 s. 15.4.43. Annual Auditor General audit. -/
def environmentFundAnnualAuditComplies (auditedForYear byAuditorGeneral : Prop) : Prop :=
  auditedForYear ∧ byAuditorGeneral

/-- M-30.001 s. 15.4.44. Water-related financing gate. -/
def blueFundMeasureEligible (ministerMayCarryOut
    relatesToWaterProtectionRestorationDevelopmentOrManagement : Prop) : Prop :=
  ministerMayCarryOut ∧ relatesToWaterProtectionRestorationDevelopmentOrManagement

/-- M-30.001 s. 15.4.45. Management standards. -/
def blueFundManagementComplies (ministerManages pursuesSustainableDevelopmentEfficiencyAndTransparency
    considersClimateAdaptation prioritizesResultsConsistentWithGovernmentDirection : Prop) : Prop :=
  ministerManages ∧ pursuesSustainableDevelopmentEfficiencyAndTransparency ∧ considersClimateAdaptation
    ∧ prioritizesResultsConsistentWithGovernmentDirection

/-- M-30.001 s. 15.4.46. Water fee, duty and charge source. -/
def waterFeeRevenueCreditedToBlueFund (revenueFromFeeDutyOrCharge relatedToWaterUseOrManagement : Prop)
    : Prop :=
  revenueFromFeeDutyOrCharge ∧ relatedToWaterUseOrManagement

/-- M-30.001 s. 15.4.46.1. Debit based on instrument and provided sum. -/
def blueFundDebitAuthorized (coveredMinisterOrBody enteredAgreementOrReceivedMandateUnder46Point2
    sumProvidedForInInstrument : Prop) : Prop :=
  coveredMinisterOrBody ∧ enteredAgreementOrReceivedMandateUnder46Point2 ∧ sumProvidedForInInstrument

/-- M-30.001 s. 15.4.46.2. Common publication and amount requirements. -/
def blueFundInstrumentPublicationComplies (madePublic specifiesAuthorizedAmountsForApplicableFiscalYears
    : Prop) : Prop :=
  madePublic ∧ specifiesAuthorizedAmountsForApplicableFiscalYears

/-- M-30.001 s. 15.4.47. Required reporting data. -/
def blueFundAnnualReportComplies (separateHeading listOfFundedMeasures expendituresAndInvestmentsByClass
    chargesByMinistersOrBodiesUnderAgreementOrMandate revenueNatureAndEvolution : Prop) : Prop :=
  separateHeading ∧ listOfFundedMeasures ∧ expendituresAndInvestmentsByClass ∧
    chargesByMinistersOrBodiesUnderAgreementOrMandate ∧ revenueNatureAndEvolution

/-- M-30.001 s. 15.4.48. Annual Auditor General audit. -/
def blueFundAnnualAuditComplies (auditedForYear byAuditorGeneral : Prop) : Prop :=
  auditedForYear ∧ byAuditorGeneral

end QuebecLaw.EnvironmentMinistry.Provisions058To114
