namespace QuebecLaw.SustainableForestDevelopment.Provisions139To207

/-- A-18.1 s. 116. Authority over guarantee payment terms and schedules. -/
def timberGuaranteeDuesRegulationAuthorized (ministerialRegulation paymentTermsOrSchedules : Prop) :
    Prop :=
  ministerialRegulation ∧ paymentTermsOrSchedules

/-- A-18.1 s. 116.1. Covered area events and infrastructure gate. -/
def forestInfrastructureIndemnityEligibility (guaranteeHolder infrastructureUnderMinisterialPlan
    areaWithdrawnForStatuteOrPublicInterest integratedIntoLocalForestOrAuctionZone : Prop) : Prop :=
  guaranteeHolder ∧ infrastructureUnderMinisterialPlan ∧ (areaWithdrawnForStatuteOrPublicInterest ∨
    integratedIntoLocalForestOrAuctionZone)

/-- A-18.1 s. 116.2. Loss and uncovered costs. -/
def forestInfrastructureIndemnityObligation (coveredHolder provedLoss costsNotSubsidizedOrCredited :
    Prop) : Prop :=
  coveredHolder ∧ provedLoss ∧ costsNotSubsidizedOrCredited

/-- A-18.1 s. 116.3. Extension to forestry permit holders on same conditions. -/
def forestInfrastructureIndemnitySubdivisionExtends (holdsPermitToHarvestForProcessingPlant : Prop) :
    Prop :=
  holdsPermitToHarvestForProcessingPlant

/-- A-18.1 s. 117. Québec processing duty with statutory exception. -/
def stateForestTimberProcessingDutyComplies (harvestedInStateForest fullyProcessedInQuebec
    section118ExceptionApplies : Prop) : Prop :=
  harvestedInStateForest → fullyProcessedInQuebec ∨ section118ExceptionApplies

/-- A-18.1 s. 118. Public-interest authorization power. -/
def stateForestTimberOutOfQuebecAuthorizationAvailable (governmentActs
    coveredIncompletelyProcessedTimber appearsContraryToPublicInterestToRefuse : Prop) : Prop :=
  governmentActs ∧ coveredIncompletelyProcessedTimber ∧ appearsContraryToPublicInterestToRefuse

/-- A-18.1 s. 119. Power to identify exempt volumes on revision or change. -/
def forestAllocationExemptionIdentificationAvailable (allowableCutsRevisedOrChanged : Prop) : Prop :=
  allowableCutsRevisedOrChanged

/-- A-18.1 s. 120. Publication duty. -/
def forestAuctionAndTariffPublicationComplies (manual valueAndCostRates tariffRates tariffZones
    conversionFactorsMadePublic : Prop) : Prop :=
  manual ∧ valueAndCostRates ∧ tariffRates ∧ tariffZones ∧ conversionFactorsMadePublic

/-- A-18.1 s. 122. Request power. -/
def forestMinisterDataRequestPermitted (coveredGuaranteePermitPurchaserOrEnterprise
    requiredForSection120Function : Prop) : Prop :=
  coveredGuaranteePermitPurchaserOrEnterprise ∧ requiredForSection120Function

/-- A-18.1 s. 123. Covered public-body disclosure duty. -/
def publicBodyForestDataProductionDuty (publicBodyUnderAccessActSection3
    ministerRequiresForSection120Functions : Prop) : Prop :=
  publicBodyUnderAccessActSection3 ∧ ministerRequiresForSection120Functions

/-- A-18.1 s. 124. Investigation power. -/
def forestMinisterInvestigationPermitted (ministerConsidersNecessaryForSection120Functions : Prop) :
    Prop :=
  ministerConsidersNecessaryForSection120Functions

/-- A-18.1 s. 125.1. Interest trigger. -/
def forestTimberUnpaidBalanceBearsInterest (daysAfterBilling : Nat) (unpaidBalance
    auctionOrAgreementSaleByMinister : Prop) : Prop :=
  unpaidBalance ∧ auctionOrAgreementSaleByMinister ∧ 30 ≤ daysAfterBilling

/-- A-18.1 s. 126. Tariff rulemaking categories. -/
def forestTariffRegulationAuthorized (governmentRegulation
    setsFrequencyOrMethodOrLowValueSpeciesException : Prop) : Prop :=
  governmentRegulation ∧ setsFrequencyOrMethodOrLowValueSpeciesException

/-- A-18.1 s. 127. Ownership categories and purpose. -/
def privateForestTitleApplies (privateOwner qualifyingNativeLandholdingCorporation
    intendedForForestProduction : Prop) : Prop :=
  (privateOwner ∨ qualifyingNativeLandholdingCorporation) ∧ intendedForForestProduction

/-- A-18.1 s. 128. Assistance authority. -/
def privateForestDevelopmentGrantPermitted (ministerGrant sustainablePrivateForestDevelopment
    conditionsMet : Prop) : Prop :=
  ministerGrant ∧ sustainablePrivateForestDevelopment ∧ conditionsMet

/-- A-18.1 s. 129. Forfeiture and repayment trigger. -/
def privateForestGrantRepaymentRequired (withoutEntitlement breachOfConditions usedForDifferentPurposes
    ministerDecidesOtherwise : Prop) : Prop :=
  (withoutEntitlement ∨ breachOfConditions ∨ usedForDifferentPurposes) ∧ ¬ ministerDecidesOtherwise

/-- A-18.1 s. 130. Certification conditions. -/
def forestProducerCertificationConditionsMet (unitOfAssessmentOwner atLeastFourForestHectares
    qualifyingCertifiedPlan requiredAreaRegistrationAndUpdates : Prop) : Prop :=
  unitOfAssessmentOwner ∧ atLeastFourForestHectares ∧ qualifyingCertifiedPlan ∧
    requiredAreaRegistrationAndUpdates

/-- A-18.1 s. 131. Reimbursement prerequisites. -/
def forestProducerTaxReimbursementEligible (certifiedProducer registeredForestArea qualifyingTaxPaid
    certificate appliedUnderTaxAct220Point3 qualifyingEngineerReport reimbursementAlreadyReceived :
    Prop) : Prop :=
  certifiedProducer ∧ registeredForestArea ∧ qualifyingTaxPaid ∧ certificate ∧
    appliedUnderTaxAct220Point3 ∧ qualifyingEngineerReport ∧ ¬ reimbursementAlreadyReceived

/-- A-18.1 s. 132. Certification power for qualifying organizations. -/
def forestProducerOrganizationCertifiable (producerOrganization
    providesMembersWithDevelopmentOrMarketingServices : Prop) : Prop :=
  producerOrganization ∧ providesMembersWithDevelopmentOrMarketingServices

/-- A-18.1 s. 133. Founding initiative and constituent categories. -/
def privateForestAgencyFoundingApplicationAuthorized (municipalInitiativeProper
    certifiedOrganizationsAndPermitHoldersInAssociation : Prop) : Prop :=
  municipalInitiativeProper ∧ certifiedOrganizationsAndPermitHoldersInAssociation

/-- A-18.1 s. 134. Mandatory application particulars and by-laws. -/
def privateForestAgencyApplicationCoreComplete (name territory membersAndCapacity
    namedFirstRepresentatives namedChair proposedBylaws : Prop) : Prop :=
  name ∧ territory ∧ membersAndCapacity ∧ namedFirstRepresentatives ∧ namedChair ∧ proposedBylaws

/-- A-18.1 s. 135. Establishment after validation and approval. -/
def privateForestAgencyEstablishmentAvailable (qualifyingApplication bylawsComplyWith141
    substanceApproved : Prop) : Prop :=
  qualifyingApplication ∧ bylawsComplyWith141 ∧ substanceApproved

/-- A-18.1 s. 136. Non-profit legal personality. -/
def privateForestAgencyNonprofitStatus (isPrivateForestAgency : Prop) : Prop :=
  isPrivateForestAgency

/-- A-18.1 s. 137. Territorial office rule and public notice. -/
def privateForestAgencyHeadOfficeComplies (headOfficeWithinTerritory locationOrChangePublishedInGazette
    : Prop) : Prop :=
  headOfficeWithinTerritory ∧ locationOrChangePublishedInGazette

/-- A-18.1 s. 138. Membership gates. -/
def privateForestAgencyMemberAdmissible (eligibleMunicipality eligibleCertifiedOrganization
    holdsPlantPermit meetsBylaws : Prop) : Prop :=
  (eligibleMunicipality ∨ eligibleCertifiedOrganization ∨ holdsPlantPermit) ∧ meetsBylaws

/-- A-18.1 s. 139. Associate class and restrictions. -/
def privateForestAgencyAssociateClassComplies (createdByBylaws noVoting noAdministration : Prop) : Prop
    :=
  createdByBylaws ∧ noVoting ∧ noAdministration

/-- A-18.1 s. 140. Board makeup and parity. -/
def privateForestAgencyBoardComplies (threeMemberCategoriesRepresented ministerAppointeesRepresented
    fourGroupsEqualVotes : Prop) : Prop :=
  threeMemberCategoriesRepresented ∧ ministerAppointeesRepresented ∧ fourGroupsEqualVotes

/-- A-18.1 s. 141. Ordinary amendment approval route. -/
def privateForestAgencyOrdinaryBylawAmendmentEffective (ratifiedByAssembly
    subsequentlyApprovedByMinister : Prop) : Prop :=
  ratifiedByAssembly ∧ subsequentlyApprovedByMinister

/-- A-18.1 s. 142. Default rulemaking power. -/
def privateForestAgencyMinisterMayEnactBylaw (coveredRequiredChange agencyMissedMinisterDeadline : Prop)
    : Prop :=
  coveredRequiredChange ∧ agencyMissedMinisterDeadline

/-- A-18.1 s. 143. Annual minimum. -/
def privateForestAgencyAnnualAssemblyDutyMet (assembliesInYear : Nat) : Prop :=
  1 ≤ assembliesInYear

/-- A-18.1 s. 144. Rename authority. -/
def privateForestAgencyRenameAuthorized (agencyApplied ministerActs : Prop) : Prop :=
  agencyApplied ∧ ministerActs

/-- A-18.1 s. 145. Application prerequisites. -/
def privateForestAgencyBoundaryExtensionAuthorized (agencyAndMunicipalityApplied
    qualifyingMunicipalInitiative : Prop) : Prop :=
  agencyAndMunicipalityApplied ∧ qualifyingMunicipalInitiative

/-- A-18.1 s. 146. Merger prerequisites. -/
def privateForestAgencyMergerAvailable (interestedAgenciesApplied adjacentTerritories
    applicationParticularsAndBylawsComplete : Prop) : Prop :=
  interestedAgenciesApplied ∧ adjacentTerritories ∧ applicationParticularsAndBylawsComplete

/-- A-18.1 s. 147. Division application contents. -/
def privateForestAgencyDivisionAvailable (agencyApplied requiredNamesDirectorsAndChairs allocationPlan
    bylawsAttached : Prop) : Prop :=
  agencyApplied ∧ requiredNamesDirectorsAndChairs ∧ allocationPlan ∧ bylawsAttached

/-- A-18.1 s. 148. Predecessor plan continuity. -/
def privateForestAgencyPredecessorPlanContinues (formerlyApplicableToTerritory
    amendedOrReplacedBySuccessor : Prop) : Prop :=
  formerlyApplicableToTerritory ∧ ¬ amendedOrReplacedBySuccessor

/-- A-18.1 s. 149. Objects. -/
def privateForestAgencyObjectsMet (promotesSustainablePrivateForestDevelopmentInTerritory : Prop) : Prop
    :=
  promotesSustainablePrivateForestDevelopmentInTerritory

/-- A-18.1 s. 150. Territorial coming-into-force gate. -/
def privateForestAgencyPlanInForceInCounty (territorialCoverage consistentWithCountyPlanObjectives :
    Prop) : Prop :=
  territorialCoverage ∧ consistentWithCountyPlanObjectives

/-- A-18.1 s. 151. Mandatory copy distribution. -/
def privateForestAgencyPlanDistributionComplies (sentCopyToMinister sentCopyToEachCoveredCounty : Prop)
    : Prop :=
  sentCopyToMinister ∧ sentCopyToEachCoveredCounty

/-- A-18.1 s. 152. Positive opinion or statutory silence. -/
def privateForestAgencyPlanDeemedConsistent (countyTimelyAffirmed noOpinionWithinNinetyDays : Prop) :
    Prop :=
  countyTimelyAffirmed ∨ noOpinionWithinNinetyDays

/-- A-18.1 s. 153. Amendment duty after adverse opinion. -/
def privateForestAgencyInconsistencyResponseTimely (daysAfterOpinionReceived : Nat)
    (amendedForConsistency : Prop) : Prop :=
  daysAfterOpinionReceived ≤ 90 ∧ amendedForConsistency

/-- A-18.1 s. 154. Minister-requested revision. -/
def privateForestAgencyMinisterRequestedRevisionComplies (ministerRequests
    revisedUsingInitialPlanProcedure : Prop) : Prop :=
  ministerRequests → revisedUsingInitialPlanProcedure

/-- A-18.1 s. 155. Ninety-day review after county plan commencement. -/
def privateForestAgencyNewCountyPlanReviewTimely (daysAfterApplicableCountyPlanInForce : Nat)
    (reviewedForConsistency : Prop) : Prop :=
  daysAfterApplicableCountyPlanInForce ≤ 90 ∧ reviewedForConsistency

/-- A-18.1 s. 156. Ninety-day response to request following county plan amendment. -/
def privateForestAgencyAmendedCountyPlanResponseTimely (daysAfterCountyRequestReceived : Nat)
    (amendedPlanForConsistency : Prop) : Prop :=
  daysAfterCountyRequestReceived ≤ 90 ∧ amendedPlanForConsistency

/-- A-18.1 s. 157. Legal requirement to include calculation. -/
def privateForestProducerPlanAllowableCutDisclosureRequired (singleBlock atLeastEightHundredHectares :
    Prop) : Prop :=
  singleBlock ∧ atLeastEightHundredHectares

/-- A-18.1 s. 158. Funding for development work. -/
def privateForestAgencyWorkFundingPermitted (withinProgram conditionsMet areaRegisteredUnder130 : Prop)
    : Prop :=
  withinProgram ∧ conditionsMet ∧ areaRegisteredUnder130

/-- A-18.1 s. 159. Required program particulars. -/
def privateForestAgencyFinancialProgramContentsComply (eligibility nature scales limits conditions :
    Prop) : Prop :=
  eligibility ∧ nature ∧ scales ∧ limits ∧ conditions

/-- A-18.1 s. 160. Contribution authority. -/
def privateForestAgencyContributionAcceptancePermitted (contribution
    conditionsCompatibleWithPowersAndDuties : Prop) : Prop :=
  contribution ∧ conditionsCompatibleWithPowersAndDuties

/-- A-18.1 s. 161. Delegation by agreement. -/
def privateForestAgencyDelegationAvailable (underAgreement withinDelegablePowersAndDuties
    agreementConditionsMet : Prop) : Prop :=
  underAgreement ∧ withinDelegablePowersAndDuties ∧ agreementConditionsMet

/-- A-18.1 s. 162. Payment duty. -/
def privateForestAgencyContributionRequired (plantPermit timberAcquiredFromAgencyTerritory : Prop) :
    Prop :=
  plantPermit ∧ timberAcquiredFromAgencyTerritory

/-- A-18.1 s. 163. Declaration, filing and contribution requirements. -/
def privateForestTimberDeclarationAndContributionComply (requiredVolumeDeclared compliesWithAgencyBylaw
    filedOnGovernmentSchedule paidAccordingToScheduleAndVolume : Prop) : Prop :=
  requiredVolumeDeclared ∧ compliesWithAgencyBylaw ∧ filedOnGovernmentSchedule ∧
    paidAccordingToScheduleAndVolume

/-- A-18.1 s. 164. Authorization categories. -/
def privateForestAgencyFinancialAuthorizationRequired (loanOrGuarantee compensatedInvestment
    enterpriseAssetAcquisition otherDefinedCommitment : Prop) : Prop :=
  loanOrGuarantee ∨ compensatedInvestment ∨ enterpriseAssetAcquisition ∨ otherDefinedCommitment

/-- A-18.1 s. 165. March 31 fiscal year-end. -/
def privateForestAgencyFiscalYearClose (month day : Nat) : Prop :=
  month = 3 ∧ day = 31

/-- A-18.1 s. 166. Annual cap, with scope limited to amounts chargeable that year. -/
def privateForestAgencyAnnualCommitmentsWithinFunds (paymentsAndObligationsChargeableThisYear
    fundsAvailableThisYear : Nat) : Prop :=
  paymentsAndObligationsChargeableThisYear ≤ fundsAvailableThisYear

/-- A-18.1 s. 167. Ministerial report and information request authority. -/
def privateForestAgencyReportRequestPermitted (financialSituationReport chapterApplicationInformation :
    Prop) : Prop :=
  financialSituationReport ∨ chapterApplicationInformation

/-- A-18.1 s. 168. Submission requirements and publication duty. -/
def privateForestAgencyAnnualDisclosureComplies (submittedStatementsAndReport onTime requiredInformation
    auditorsReportAttached publishedStatementsAndReport : Prop) : Prop :=
  submittedStatementsAndReport ∧ onTime ∧ requiredInformation ∧ auditorsReportAttached ∧
    publishedStatementsAndReport

/-- A-18.1 s. 169. Program establishment. -/
def privateForestFundingProgramEstablishedCompliantly (governmentRegulation
    establishesProgramForForestProductionUnits : Prop) : Prop :=
  governmentRegulation ∧ establishesProgramForForestProductionUnits

/-- A-18.1 s. 170. Administrator and assistance forms. -/
def privateForestFundingAssistanceFormPermitted (grantedByFinanciereAgricole qualifyingLoan
    qualifyingRepaymentGuarantee : Prop) : Prop :=
  grantedByFinanciereAgricole ∧ (qualifyingLoan ∨ qualifyingRepaymentGuarantee)

/-- A-18.1 s. 171. Application with modifications and section 19 exception. -/
def financiereAgricoleActProvisionImported (appliedToForestryFundingProgram provisionIsSection19 : Prop)
    : Prop :=
  appliedToForestryFundingProgram ∧ ¬ provisionIsSection19

/-- A-18.1 s. 172. Reporting recipient, reference year and date. -/
def privateForestFundingReportTimely (sentByFinanciereAgricole sentToMinister byJune30 forPrecedingYear
    : Prop) : Prop :=
  sentByFinanciereAgricole ∧ sentToMinister ∧ byJune30 ∧ forPrecedingYear

/-- A-18.1 s. 173. Delegated scope. -/
def privateForestRegulationWithinEnumeratedScope (governmentRegulation
    coveredFeeExpenseContributionOrDeclarationSubject : Prop) : Prop :=
  governmentRegulation ∧ coveredFeeExpenseContributionOrDeclarationSubject

/-- A-18.1 s. 174. Permit requirement. -/
def woodProcessingPlantOperatingPermitRequired (plantOfRegulatedCategory : Prop) : Prop :=
  plantOfRegulatedCategory

/-- A-18.1 s. 175. Issuance. -/
def woodProcessingPlantPermitIssuanceComplies (feesPaid prescribedConditionsMet
    requisiteCategoryAndConsumptionClassSpecified : Prop) : Prop :=
  feesPaid ∧ prescribedConditionsMet ∧ requisiteCategoryAndConsumptionClassSpecified

/-- A-18.1 s. 176. Sixty-day written notice. -/
def woodProcessingPlantControlChangeNoticeTimely (daysAfterActOrTransaction : Nat) (coveredControlChange
    ministerNotifiedInWriting : Prop) : Prop :=
  coveredControlChange ∧ ministerNotifiedInWriting ∧ daysAfterActOrTransaction ≤ 60

/-- A-18.1 s. 177. Qualifying source declaration requests. -/
def unprocessedTimberOriginDeclarationRequestPermitted (permitHolderUsingUnprocessedTimber
    traderInUnprocessedTimber : Prop) : Prop :=
  permitHolderUsingUnprocessedTimber ∨ traderInUnprocessedTimber

/-- A-18.1 s. 178. Suspension or cancellation process, including ten days for response and cure and
    notification of decision. -/
def woodProcessingPermitSuspensionProcessCore (observationAndRemedyDays : Nat) (coveredDefault
    requiredPriorNoticeInWriting decisionNotified : Prop) : Prop :=
  coveredDefault ∧ requiredPriorNoticeInWriting ∧ 10 ≤ observationAndRemedyDays ∧ decisionNotified

/-- A-18.1 s. 179. Authorized verifier's identity and credential duty. -/
def woodProcessingVerificationCredentialDutyComplies (credentialRequested identifiesSelf
    showsMinisterSignedCertificate : Prop) : Prop :=
  credentialRequested → identifiesSelf ∧ showsMinisterSignedCertificate

/-- A-18.1 s. 180. Delegated regulatory scope. -/
def woodProcessingRegulatoryScope (governmentRegulation
    coveredPermitPlantConsumptionRegisterOrOffenceSubject : Prop) : Prop :=
  governmentRegulation ∧ coveredPermitPlantConsumptionRegisterOrOffenceSubject

end QuebecLaw.SustainableForestDevelopment.Provisions139To207
