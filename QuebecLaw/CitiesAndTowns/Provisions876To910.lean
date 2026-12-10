namespace QuebecLaw.CitiesAndTowns.Provisions876To910


/-- Section 468.49. Dissolution application after three months without renewal or replacement, a further three-month filing window, and 30-day Gazette notice. -/
def boardDissolutionApplicationDue
    (constitutingAgreementTerminated noMaintainingAgreementWithinThreeMonths : Prop) : Prop :=
  constitutingAgreementTerminated ∧ noMaintainingAgreementWithinThreeMonths

/-- Section 468.50. Board deemed municipality for Civil Code sound investments. -/
def boardDeemedMunicipalityForSoundInvestments
    (intermunicipalManagementBoard : Prop) : Prop :=
  intermunicipalManagementBoard

/-- Section 468.51. April 15 adapted report deadline and transmission to each municipality. -/
def boardFinancialReportsCompliant
    (sentByApril15 transmittedToAllMunicipalitiesWithinJurisdiction : Prop) : Prop :=
  sentByApril15 ∧ transmittedToAllMunicipalitiesWithinJurisdiction

/-- Section 468.51.1. Specific board capital program approvals and certified transmission by October 31. -/
def boardTransitCapitalProgramCompliant
    (coveredBoard programApprovedByEachMunicipality certifiedProgramAndResolutionsSentToTransportMinister byOctober31BeforeFirstFiscalYear : Prop) : Prop :=
  coveredBoard ∧ programApprovedByEachMunicipality ∧ certifiedProgramAndResolutionsSentToTransportMinister ∧ byOctober31BeforeFirstFiscalYear

/-- Section 468.52. Board-municipality service or delegation agreement limited to unexpired term. -/
def boardMunicipalityAgreementCompliant
    (serviceProvisionOrMunicipalDelegation adaptedAgreementRequirementsMet : Prop) (agreementTerm remainingConstitutingTerm : Nat) : Prop :=
  serviceProvisionOrMunicipalDelegation ∧ adaptedAgreementRequirementsMet ∧ agreementTerm ≤ remainingConstitutingTerm

/-- Section 468.52.1. Delegation authorization and shortest remaining constituting term. -/
def interboardAgreementCompliant
    (servicesOrPartialDelegation delegatesJurisdiction authorizationInConstitutingAgreement allMunicipalitiesAuthorized : Prop) (term firstRemaining secondRemaining : Nat) : Prop :=
  servicesOrPartialDelegation ∧ (delegatesJurisdiction → authorizationInConstitutingAgreement ∨ allMunicipalitiesAuthorized) ∧ term ≤ min firstRemaining secondRemaining

/-- Section 468.53. Conciliation request and notices to party and board where applicable. -/
def implementationConciliationRequestCompliant
    (municipalPartiesDisagreeOnImplementation partyAppliedToMinister notifiedOtherParty boardExists boardNotified : Prop) : Prop :=
  municipalPartiesDisagreeOnImplementation ∧ partyAppliedToMinister ∧ notifiedOtherParty ∧ (boardExists → boardNotified)

/-- Section 469. Equitable arbitration after failed conciliation, hearing and report. -/
def implementationArbitrationAvailable
    (conciliationFailed partyRequested otherPartyNotified boardExists boardNotified heardConcernedMunicipalities boardHeard consideredConciliationReport : Prop) : Prop :=
  conciliationFailed ∧ partyRequested ∧ otherPartyNotified ∧ (boardExists → boardNotified ∧ boardHeard) ∧ heardConcernedMunicipalities ∧ consideredConciliationReport

/-- Section 469.1. Joining conditions, approvals and 30-day circulation before submission. -/
def municipalityJoiningEffective
    (agreementPermitsJoining councilResolution termsMet allApprovalsObtained noticeToAllPartiesProvided : Prop) (daysBeforeApprovalSubmission : Nat) : Prop :=
  agreementPermitsJoining ∧ councilResolution ∧ termsMet ∧ allApprovalsObtained ∧ noticeToAllPartiesProvided ∧ 30 ≤ daysBeforeApprovalSubmission

/-- Section 469.2. Ministerial referral of renewal dispute, applying Division III.1 of C-35. -/
def renewalMediationReferralAllowed
    (coveredIntermunicipalAgreement partiesDisagreeOnRenewal referredToCommission : Prop) : Prop :=
  coveredIntermunicipalAgreement ∧ partiesDisagreeOnRenewal ∧ referredToCommission

/-- Section 469.3. Commission transmits report and agreement if any. -/
def mediationReportTransmittedCompliantly
    (reportSentToMinister agreementReached agreementCopySent : Prop) : Prop :=
  reportSentToMinister ∧ (agreementReached → agreementCopySent)

/-- Section 469.4. Minister renews all or part by order to protect essential service. -/
def essentialServiceRenewalOrderAvailable
    (mediationEnded noAgreement ministerConsidersEssentialServiceJeopardized : Prop) : Prop :=
  mediationEnded ∧ noAgreement ∧ ministerConsidersEssentialServiceJeopardized

/-- Section 469.5. Contracting mandates under sections 14 or 17 excluded from subdivision. -/
def intermunicipalSubdivisionExcludedForMandate
    (mandateUnderC6501Section14Or17 : Prop) : Prop :=
  mandateUnderC6501Section14Or17

/-- Section 470. Council by-law may prescribe guarantees for qualifying requested works. -/
def securityForRequestedMunicipalWorksAvailable
    (councilBylaw worksOrderedAtPersonRequest connectedToNewStructureOnLand : Prop) : Prop :=
  councilBylaw ∧ worksOrderedAtPersonRequest ∧ connectedToNewStructureOnLand

/-- Section 471.1. Twinning agreements with another municipality in Québec or elsewhere. -/
def municipalTwinningAgreementAuthorized
    (councilBylaw otherMunicipality conditionsSetByCouncilMet : Prop) : Prop :=
  councilBylaw ∧ otherMunicipality ∧ conditionsSetByCouncilMet

/-- Section 472. Municipal census and socioeconomic statistics by by-law. -/
def municipalCensusBylawWithinPower
    (municipalInhabitants censusOfPopulationAndSocialEconomicConditions : Prop) : Prop :=
  municipalInhabitants ∧ censusOfPopulationAndSocialEconomicConditions

/-- Section 473. Three-year program, deadline and election extension, annual phases and financing information. -/
def capitalProgramAdoptionCompliant
    (councilResolution coversNextThreeFiscalYears dividedIntoAnnualPhases requiredProjectInformationIncluded generalElectionYear adoptedByDecember31 adoptedByJanuary31Following : Prop) : Prop :=
  councilResolution ∧ coversNextThreeFiscalYears ∧ dividedIntoAnnualPhases ∧ requiredProjectInformationIncluded ∧ (adoptedByDecember31 ∨ (generalElectionYear ∧ adoptedByJanuary31Following))

/-- Section 474. Budget balance, ordinary election and ministerial deadlines, Laval carve-out and interim monthly appropriation. -/
def municipalBudgetAdoptionCompliant
    (laval afterOrOnNovember15 withinDecember31 generalElectionYear withinJanuary31Following validMinisterialExtensionMet : Prop) (revenues expenditures : Nat) : Prop :=
  expenditures ≤ revenues ∧ (¬ laval → afterOrOnNovember15 ∧ (withinDecember31 ∨ (generalElectionYear ∧ withinJanuary31Following) ∨ validMinisterialExtensionMet))

/-- Section 468.49. The application follows the initial three-month renewal window. -/
def dissolutionApplicationTimingCompliant (withinFollowingThreeMonths gazetteNoticePublished :
    Prop) (gazetteLeadDays : Nat) : Prop :=
  withinFollowingThreeMonths ∧ gazetteNoticePublished ∧ 30 ≤ gazetteLeadDays

/-- Section 468.49. Exceptional continuance, where the mediation referral power
was not exercised, remains bounded by the original agreement's duration. -/
def exceptionalBoardContinuanceAvailable (ministerUsed469Two interestedPersonShowsExceptional
    taxpayersBetterServed : Prop) (extensionTerm originalTerm : Nat) : Prop :=
  ¬ ministerUsed469Two ∧ interestedPersonShowsExceptional ∧ taxpayersBetterServed ∧
    extensionTerm ≤ originalTerm

/-- Section 474(3). At the start of each month before adoption, one-twelfth of
each prior appropriation is deemed adopted. -/
def interimBudgetAppropriationDeemedAdopted (startOfMonth budgetStillUnadopted : Prop)
    (priorAppropriation monthlyAppropriation : Nat) : Prop :=
  startOfMonth ∧ budgetStillUnadopted ∧ 12 * monthlyAppropriation = priorAppropriation

end QuebecLaw.CitiesAndTowns.Provisions876To910
