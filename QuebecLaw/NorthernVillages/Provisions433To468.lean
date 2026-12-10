namespace QuebecLaw.NorthernVillages.Provisions433To468

/-- V-6.1, s. 358.4. Discretionary permission gate. -/
def regionalMinisterialTenderExceptionAvailable (noApplicableAgreementRequiresPublicTender conditionsMet : Prop) : Prop :=
  noApplicableAgreementRequiresPublicTender ∧ conditionsMet

/-- V-6.1, s. 358.4.1. Submission and form gate. -/
def regionalComplaintSubmissionRouteComplies (electronicallySentToDesignatedPerson tenderComplaint requiredFormUsed : Prop) : Prop :=
  electronicallySentToDesignatedPerson ∧ (tenderComplaint → requiredFormUsed)

/-- V-6.1, s. 358.4.2. Standing, grounds and timeliness. -/
def ongoingRegionalTenderComplaintThreshold (ongoingTender interestedPersonGroupOrRepresentative qualifyingGround timelyFiling : Prop) : Prop :=
  ongoingTender ∧ interestedPersonGroupOrRepresentative ∧ qualifyingGround ∧ timelyFiling

/-- V-6.1, s. 358.4.3. Deadline and whether amendment stems from regulator recommendation. -/
def regionalTenderAmendmentDisclosureComplies (complaintDeadlineIncluded recommendationStatusIndicated : Prop) : Prop :=
  complaintDeadlineIncluded ∧ recommendationStatusIndicated

/-- V-6.1, s. 358.4.4. Electronic decision after complaint deadline and seven-day minimum to final closing. -/
def regionalTenderDecisionTimingComplies (electronicDecision afterComplaintDeadline : Prop) (daysRemainingUntilFinalClosing : Nat) : Prop :=
  electronicDecision ∧ afterComplaintDeadline ∧ 7 ≤ daysRemainingUntilFinalClosing

/-- V-6.1, s. 358.4.5. Sections 358.4.1–358.4.4 apply to classified process. -/
def adaptedRegionalComplaintProcedureApplies (certificationOrQualification : Prop) : Prop :=
  certificationOrQualification

/-- V-6.1, s. 358.5. Exception to ordinary tender rules for government procurement channels. -/
def regionalGovernmentProcurementExceptionApplies (authorizedSourcingChannel procurementAgreementObserved regulationsObserved : Prop) : Prop :=
  authorizedSourcingChannel ∧ procurementAgreementObserved ∧ regulationsObserved

/-- V-6.1, s. 359. Funding condition for binding contract, subject to §286. -/
def regionalWorkContractFundingGate (section286Exception authorizingOrdinanceAppropriatesFunds : Prop) : Prop :=
  section286Exception ∨ authorizingOrdinanceAppropriatesFunds

/-- V-6.1, s. 360. Contractor security for performance, damages, interest and costs. -/
def regionalContractSecurityComplies (councilSatisfied performanceAndDamagesInterestCostsSecured : Prop) : Prop :=
  councilSatisfied ∧ performanceAndDamagesInterestCostsSecured

/-- V-6.1, s. 361. Selected internal management and training powers. -/
def selectedRegionalOperatingPowerAvailable (internalManagement officerTraining : Prop) : Prop :=
  internalManagement ∨ officerTraining

/-- V-6.1, s. 361.1. Prior Ministerial authorization for classified commitments exceeding three years, with exceptions. -/
def longTermRegionalCommitmentAuthorizationRequired (coveredFinancialCommitment professionalFeesOrWorkContract : Prop) (termMonths : Nat) : Prop :=
  coveredFinancialCommitment ∧ ¬ professionalFeesOrWorkContract ∧ 36 < termMonths

/-- V-6.1, s. 362. Regional duty to examine municipal annual returns. -/
def municipalAnnualReturnExaminationRequired (section62Return : Prop) : Prop :=
  section62Return

/-- V-6.1, s. 362.1. Assistance may address any municipal-jurisdiction matter. -/
def northernVillageAssistanceAvailable (northernVillage matterWithinMunicipalJurisdiction : Prop) : Prop :=
  northernVillage ∧ matterWithinMunicipalJurisdiction

/-- V-6.1, s. 363. Selected minimum construction standard authority. -/
def regionalConstructionStandardsAvailable (constructionWithinTerritory : Prop) : Prop :=
  constructionWithinTerritory

/-- V-6.1, s. 364. Regional approval when a covered ordinance is in force. -/
def regionalApprovalOfMunicipalBylawRequired (regionalOrdinanceInForce municipalBylawDealsWithCoveredMatter : Prop) : Prop :=
  regionalOrdinanceInForce ∧ municipalBylawDealsWithCoveredMatter

/-- V-6.1, s. 366. Municipal deeming under S-8. -/
def regionalGovernmentDeemedMunicipalityForHousing (applyingHousingCorporationAct : Prop) : Prop :=
  applyingHousingCorporationAct

/-- V-6.1, s. 367. Selected community broadcast facility ordinance authority. -/
def regionalCommunityBroadcastOrdinanceAvailable (regionalOrIntermunicipalCommunityBroadcastFacility : Prop) : Prop :=
  regionalOrIntermunicipalCommunityBroadcastFacility

/-- V-6.1, s. 368. Uniform signals and minimum road standards. -/
def regionalRoadStandardsPowerAvailable (uniformSignals roadConstructionOrMaintenanceMinimum : Prop) : Prop :=
  uniformSignals ∨ roadConstructionOrMaintenanceMinimum

/-- V-6.1, s. 369. Authority to establish and maintain by ordinance. -/
def regionalPoliceForceMayBeEstablished (establishesByOrdinance withinTerritory : Prop) : Prop :=
  establishesByOrdinance ∧ withinTerritory

/-- V-6.1, s. 370. Police Act municipal deeming when regional force is established and maintained. -/
def policeActMunicipalityDeemingApplies (regionalForceEstablishedAndMaintained : Prop) : Prop :=
  regionalForceEstablishedAndMaintained

/-- V-6.1, s. 371. Duty scope for regional force and special constables under covered municipal and Québec law. -/
def regionalPoliceAdditionalDutyApplies (coveredRegionalForceMemberOrSpecialConstable coveredLegalRule : Prop) : Prop :=
  coveredRegionalForceMemberOrSpecialConstable ∧ coveredLegalRule

/-- V-6.1, s. 372. Exception to specified portions of Police Act §115. -/
def regionalPoliceSection115ExceptionApplies (regionalPoliceMember inuitOrNaskapiBeneficiary : Prop) : Prop :=
  regionalPoliceMember ∧ inuitOrNaskapiBeneficiary

/-- V-6.1, s. 373. Recommendation, appointment and oath gates. -/
def regionalPoliceChiefAppointmentComplies (recommendedByRegionalGovernment appointedByPublicSecurityMinister requiredOathsTakenBeforeMinister : Prop) : Prop :=
  recommendedByRegionalGovernment ∧ appointedByPublicSecurityMinister ∧ requiredOathsTakenBeforeMinister

/-- V-6.1, s. 374. Appointments and approvals for other members. -/
def regionalPoliceMemberAppointmentComplies (appointedByRegionalGovernment ministerApproved oathsTakenBeforeAuthorizedOfficial : Prop) : Prop :=
  appointedByRegionalGovernment ∧ ministerApproved ∧ oathsTakenBeforeAuthorizedOfficial

/-- V-6.1, s. 375. Judicial dismissal route on Ministerial application. -/
def regionalPoliceDismissalJudicialRouteAvailable (publicSecurityMinisterApplied judgeCoveredByPoliceAct107 : Prop) : Prop :=
  publicSecurityMinisterApplied ∧ judgeCoveredByPoliceAct107

/-- V-6.1, s. 376. Regional policing ordinance reach throughout the Territory. -/
def regionalPoliceOrdinanceTerritorialScope (ordinanceUnderPoliceDivision inTerritory : Prop) : Prop :=
  ordinanceUnderPoliceDivision ∧ inTerritory

/-- V-6.1, s. 377. Statutory responsibility for policing division. -/
def responsibleMinisterForRegionalPolice : String :=
  "Minister of Public Security"

/-- V-6.1, s. 378. Regional receipt of municipal training proposals. -/
def regionalVocationalTrainingProposalIntake (municipalVocationalTrainingProposal : Prop) : Prop :=
  municipalVocationalTrainingProposal

/-- V-6.1, s. 379. Archived statutory responsibility for training division. -/
def responsibleMinisterForVocationalTraining : String :=
  "Minister of Employment and Social Solidarity"

/-- V-6.1, s. 380. January-to-December fiscal year. -/
def regionalFiscalYearCalendarBounds : (Nat × Nat) × (Nat × Nat) :=
  ((1, 1), (12, 31))

/-- V-6.1, s. 381. Annual adoption and balance requirement. -/
def regionalAnnualBudgetComplies (preparedAndAdopted annuallyBalanced : Prop) : Prop :=
  preparedAndAdopted ∧ annuallyBalanced

/-- V-6.1, s. 382. Circulation by December 15 for December sends. -/
def regionalDecemberBudgetCirculationComplies (budgetAndRecommendationsSentToAllCouncillors : Prop) (decemberDay : Nat) : Prop :=
  budgetAndRecommendationsSentToAllCouncillors ∧ 1 ≤ decemberDay ∧ decemberDay ≤ 15

/-- V-6.1, s. 383. One-twelfth appropriation fallback trigger. -/
def regionalMonthlyAppropriationDeemingApplies (monthBegins budgetStillUnadopted : Prop) : Prop :=
  monthBegins ∧ budgetStillUnadopted

/-- V-6.1, s. 384. Supplementary budget power during fiscal year. -/
def regionalSupplementaryBudgetAvailable (withinFiscalYear regionalGovernmentDeemsNecessary : Prop) : Prop :=
  withinFiscalYear ∧ regionalGovernmentDeemsNecessary

/-- V-6.1, s. 384.1. Secretary sends adopted budget or supplement to every municipality in territory. -/
def regionalBudgetCopiesRequired (adoptedBudgetOrSupplement municipalityInTerritory : Prop) : Prop :=
  adoptedBudgetOrSupplement ∧ municipalityInTerritory

end QuebecLaw.NorthernVillages.Provisions433To468
