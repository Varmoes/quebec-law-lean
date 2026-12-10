namespace QuebecLaw.PublicTransitAuthorities.Provisions172To228

/-- S-30.01, s. 110. -/
def charitableGiftGate (isCharity : Prop) (valueCents : Nat) : Prop :=
  isCharity ∧ valueCents ≤ 1000000

/-- S-30.01, s. 111. -/
def alienationMustAppearInNotice (alienatedInPriorSixMonths : Prop) (valueCents : Nat) : Prop :=
  alienatedInPriorSixMonths ∧ 1000000 < valueCents

/-- S-30.01, s. 112. -/
def authorityPropertySubjectToEnforcement (authorityProperty authorityObligation : Prop) : Prop :=
  authorityProperty ∧ authorityObligation

/-- S-30.01, s. 113. -/
def revenueUseAuthorized (dischargesMissionObligations operatesEnterprise : Prop) : Prop :=
  dischargesMissionObligations ∨ operatesEnterprise

/-- S-30.01, s. 114. -/
def cityGuaranteesAuthorityObligations
    (authorityJurisdictionIncludesCityTerritoryInWholeOrPart : Prop) : Prop :=
  authorityJurisdictionIncludesCityTerritoryInWholeOrPart

/-- S-30.01, s. 115. -/
def fiscalYearEnd (month day : Nat) : Prop :=
  month = 12 ∧ day = 31

/-- S-30.01, s. 116. -/
def annualBudgetTablingBeforeDeadline (monthDay : Nat) : Prop :=
  monthDay ≤ 1101

/-- S-30.01, s. 117. -/
def treasurerCertificateMayBeRequired
    (nextFiscalYearNecessaryAppropriations statutoryDebtService : Prop) : Prop :=
  nextFiscalYearNecessaryAppropriations ∧ statutoryDebtService

/-- S-30.01, s. 118. -/
def certifiedAppropriationsAdoptionDay (inTreasurerCertificate : Prop) (monthDay : Nat) : Prop :=
  inTreasurerCertificate ∧ monthDay = 101

/-- S-30.01, s. 119. -/
def budgetExpenditureWithinRevenue (expenditures revenues : Nat) : Prop :=
  expenditures ≤ revenues

/-- S-30.01, s. 120. -/
def anticipatedSurplusToPostAsRevenue
    (anticipatedCurrentYearSurplus : Prop) (appropriatedForSpecificPurpose : Bool) : Prop :=
  anticipatedCurrentYearSurplus ∧ appropriatedForSpecificPurpose = false

/-- S-30.01, s. 121. -/
def fixedAssetFundOrdinaryPurpose (nonSubsidizedPortion acquisitionRepairOrRenovation : Prop) : Prop :=
  nonSubsidizedPortion ∧ acquisitionRepairOrRenovation

/-- S-30.01, s. 122. -/
def supplementaryBudgetAdoptionGate (preparedDuringFiscalYear submittedToCityCouncil : Prop) : Prop :=
  preparedDuringFiscalYear ∧ submittedToCityCouncil

/-- S-30.01, s. 122.1. -/
def coownershipBoardAppointmentRequired
    (dividedCoownership : Prop) (authorityRelativeValue totalRelativeValue : Nat) : Prop :=
  dividedCoownership ∧ 0 < totalRelativeValue ∧ totalRelativeValue ≤ 3 * authorityRelativeValue

/-- S-30.01, s. 123. -/
def ordinaryLoanBylawApprovals
    (cityCouncilApproved municipalAffairsMinisterApproved financeMinisterAuthorizedTerms : Prop) : Prop :=
  cityCouncilApproved ∧ municipalAffairsMinisterApproved ∧ financeMinisterAuthorizedTerms

/-- S-30.01, s. 123.1. -/
def subsidyLoanExemptFromMinisterialApproval
    (subsidyPaymentAssured termMatchesPaymentPeriod excessMatchesEligibleFinancingCosts : Prop) (loan subsidy : Nat) : Prop :=
  subsidyPaymentAssured ∧
    termMatchesPaymentPeriod ∧ (loan ≤ subsidy ∨ (10 * (loan - subsidy) ≤ subsidy ∧ excessMatchesEligibleFinancingCosts))

/-- S-30.01, s. 124. -/
def temporaryCapitalLoanFinanceAuthorizationRequired
    (temporaryLoan governmentGrantForCapitalProject : Prop) : Prop :=
  temporaryLoan ∧ governmentGrantForCapitalProject

/-- S-30.01, s. 124.1. -/
def budgetMonitoringBylawRequirement
    (adoptedBudgetControlAndMonitoringBylaw guaranteesAppropriationsAvailability : Prop) : Prop :=
  adoptedBudgetControlAndMonitoringBylaw ∧ guaranteesAppropriationsAvailability

/-- S-30.01, s. 125. -/
def spendingAuthorizationEffectGate (appropriationsAvailableUnderMonitoringBylaw : Prop) : Prop :=
  appropriationsAvailableUnderMonitoringBylaw

/-- S-30.01, s. 126. -/
def motoristContributionShareDue (shareDeterminedUnderTransportAct : Prop) : Prop :=
  shareDeterminedUnderTransportAct

/-- S-30.01, s. 127. -/
def deemedOwnershipForMunicipalTaxation
    (ownershipTransferredUnderExpropriationActInAuthorityFavour : Prop) : Prop :=
  ownershipTransferredUnderExpropriationActInAuthorityFavour

/-- S-30.01, s. 128. -/
def municipalUserFeeCannotBeLevied (feeEstablishedUnderF21 againstTransitAuthority : Prop) : Prop :=
  feeEstablishedUnderF21 ∧ againstTransitAuthority

/-- S-30.01, s. 129. -/
def transferDutiesExcluded (immovableTransferToTransitAuthority : Prop) : Prop :=
  immovableTransferToTransitAuthority

/-- S-30.01, s. 130. -/
def strategicDevelopmentPlanContents (statesObjectivesPrioritiesAndExpectedResults : Prop) : Prop :=
  statesObjectivesPrioritiesAndExpectedResults

/-- S-30.01, s. 130.1. -/
def organizationalStrategicPlanRequired (isLavalLongueuilOrMontrealAuthority : Prop) : Prop :=
  isLavalLongueuilOrMontrealAuthority

/-- S-30.01, s. 131. -/
def strategicPlanTransmissionWithinDeadline (daysAfterAdoption : Nat) : Prop :=
  daysAfterAdoption ≤ 30

/-- S-30.01, s. 132. -/
def capitalPlanHorizon (years : Nat) : Prop :=
  years = 10

/-- S-30.01, s. 133. -/
def capitalExpenditureDetailsRequired (financingMonths : Nat) : Prop :=
  12 < financingMonths

/-- S-30.01, s. 134. -/
def capitalProgramToCityLeadDeadline (monthDay : Nat) : Prop :=
  monthDay ≤ 1031

/-- S-30.01, s. 135. -/
def capitalProgramModificationTransmissionDeadline (daysAfterAdoption : Nat) : Prop :=
  daysAfterAdoption ≤ 30

/-- S-30.01, s. 136. -/
def financialReportTreasurerDuty
    (reportPreparedByTreasurer treasurerCertifiedAccuracy : Prop) : Prop :=
  reportPreparedByTreasurer ∧ treasurerCertifiedAccuracy

/-- S-30.01, s. 137. -/
def auditorTermWithinCeiling (fiscalYears : Nat) : Prop :=
  fiscalYears ≤ 5

/-- S-30.01, s. 138. -/
def financialReportsTabledAtBoardMeeting
    (financialReport auditorReport otherPrescribedDocuments : Prop) : Prop :=
  financialReport ∧ auditorReport ∧ otherPrescribedDocuments

/-- S-30.01, s. 139. -/
def reportTransmissionTimeGate (alreadyTabled : Prop) (monthDay : Nat) : Prop :=
  alreadyTabled ∧ monthDay ≤ 415

/-- S-30.01, s. 139.1. -/
def treasurerMustCorrectMinisterRequiredError
    (errorAfterTransmission ministerRequiresCorrection : Prop) : Prop :=
  errorAfterTransmission ∧ ministerRequiresCorrection

/-- S-30.01, s. 140. -/
def cityInspectorAuthorizationDuty
    (cityAdoptsAuthorityBudget personDesignatedByAuthority : Prop) : Prop :=
  cityAdoptsAuthorityBudget ∧ personDesignatedByAuthority

/-- S-30.01, s. 141. -/
def inspectorMustShowCertificate (certificateRequested : Prop) : Prop :=
  certificateRequested

/-- S-30.01, s. 142. -/
def inspectorLimitedPeaceOfficerGate
    (designatedByPublicSecurityMinister exercisingInspectorFunctions withinSpecifiedHighwayCodeScope : Prop) : Prop :=
  designatedByPublicSecurityMinister ∧
    exercisingInspectorFunctions ∧ withinSpecifiedHighwayCodeScope

/-- S-30.01, s. 144. -/
def passengerConductBylawGate (cityAdoptingBudgetApproved safetyOrConductStandards : Prop) : Prop :=
  cityAdoptingBudgetApproved ∧ safetyOrConductStandards

/-- S-30.01, s. 145. -/
def section144BylawAppliesOutsideTerritory
    (travellingAuthorityVehicle immovablePossessedByAuthority : Prop) : Prop :=
  travellingAuthorityVehicle ∨ immovablePossessedByAuthority

/-- S-30.01, s. 146. -/
def unauthorizedAuthorityIdentifierUse
    (usesNameAcronymEmblemOrLogo : Prop) (authorized : Bool) : Prop :=
  usesNameAcronymEmblemOrLogo ∧ authorized = false

/-- S-30.01, s. 147. -/
def authorityMayProsecute (offenceUnderChapter : Prop) : Prop :=
  offenceUnderChapter

/-- S-30.01, s. 148. -/
def municipalCourtJurisdictionGate (courtInAuthorityArea coveredChapterOffence : Prop) : Prop :=
  courtInAuthorityArea ∧ coveredChapterOffence

/-- S-30.01, s. 149. -/
def fineBelongsToProsecutingAuthority (authorityInstitutedProceedings : Prop) : Prop :=
  authorityInstitutedProceedings

/-- S-30.01, s. 150. -/
def motoristContributionExemptionRegulationGate
    (recommendedByMinister territorialMotoristCategoryNamed : Prop) : Prop :=
  recommendedByMinister ∧ territorialMotoristCategoryNamed

/-- S-30.01, s. 151. -/
def montrealSubwayMissionScope
    (guidedLandTransportSubway withinMontrealMetropolitanCommunity : Prop) : Prop :=
  guidedLandTransportSubway ∧ withinMontrealMetropolitanCommunity

/-- S-30.01, s. 152. -/
def montrealSubwayExpropriationGate
    (withinSTMJurisdiction propertyNecessaryForSubwayEnterprise : Prop) : Prop :=
  withinSTMJurisdiction ∧ propertyNecessaryForSubwayEnterprise

/-- S-30.01, s. 153. -/
def cityDeemedToRefuseProposal (acceptancePeriodExpired : Prop) (acceptedByResolution : Bool) : Prop :=
  acceptancePeriodExpired ∧ acceptedByResolution = false

/-- S-30.01, s. 155. -/
def certifiedResolutionTransmissionDue
    (ordersExpropriationOrPublicPurposeReserveByResolution : Prop) : Prop :=
  ordersExpropriationOrPublicPurposeReserveByResolution

/-- S-30.01, s. 156. -/
def stmSoleOwnershipScope
    (propertyPertainsToSubway withinStatutorilySpecifiedTerritory : Prop) : Prop :=
  propertyPertainsToSubway ∧ withinStatutorilySpecifiedTerritory

/-- S-30.01, s. 157. -/
def subwayPermitChargeExcluded (municipalCharge onSpecifiedSubwayApprovalOrPermit : Prop) : Prop :=
  municipalCharge ∧ onSpecifiedSubwayApprovalOrPermit

/-- S-30.01, s. 158. -/
def subwayCapitalProgramPartRequired (stmProducesCapitalExpenditureProgram : Prop) : Prop :=
  stmProducesCapitalExpenditureProgram

/-- S-30.01, s. 158.1. -/
def subwayLoanRequiresMetropolitanApproval
    (stmSubwayNetworkLoan : Prop) (repaymentYears : Nat) : Prop :=
  stmSubwayNetworkLoan ∧ 5 < repaymentYears

/-- S-30.01, s. 158.2. -/
def montrealExclusiveLoanJurisdiction
    (withinE20001Power loanOrderedBySTMWithinStatutoryScope : Prop) : Prop :=
  withinE20001Power ∧ loanOrderedBySTMWithinStatutoryScope

/-- S-30.01, s. 158.3. -/
def subwayWorksConsultationNoticeTimingGate
    (noticePublishedAndPosted : Prop) (leadTimeDays : Nat) : Prop :=
  noticePublishedAndPosted ∧ 7 ≤ leadTimeDays

end QuebecLaw.PublicTransitAuthorities.Provisions172To228
