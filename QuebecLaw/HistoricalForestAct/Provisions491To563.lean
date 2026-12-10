namespace QuebecLaw.HistoricalForestAct.Provisions491To563

/-- Verify whether this former version governs, including under any applicable A-18.1 saving. -/
structure ArchivedContext where
  applicableVersionVerified : Prop

/-- Section 193. Ordinary 120-day detention, subject to proceedings and release or transfer exceptions. -/
def ordinarySeizureRetentionWithinPeriod (context : ArchivedContext)
    (proceedingsInstituted releaseOrTransferRequired : Prop) (daysFromSeizure : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (¬ releaseOrTransferRequired ∧ (daysFromSeizure ≤ 120 ∨ proceedingsInstituted))

/-- Section 194. Judicial release on application by qualifying claimant. -/
def judgeMayOrderRelease (context : ArchivedContext)
    (entitledApplicant statutoryReleaseRequirementsMet : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (entitledApplicant ∧ statutoryReleaseRequirementsMet)

/-- Section 195. Four release triggers for timber or proceeds. -/
def seizedPropertyMustBeReleased (context : ArchivedContext)
    (employeeFindsNoOffence noProceedingOrEvidenceUse detentionExpired releaseOrderExecutory : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (employeeFindsNoOffence ∨ noProceedingOrEvidenceUse ∨ detentionExpired ∨ releaseOrderExecutory)

/-- Section 195.1. Competence in either specified judicial district. -/
def judgeHasSeizureJurisdiction (context : ArchivedContext)
    (competentInSeizureDistrict competentInOffenceDistrict : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (competentInSeizureDistrict ∨ competentInOffenceDistrict)

/-- Section 196. Transfer of timber or proceeds when no owner or possessor can be found. -/
def unknownOwnerTransferRequired (context : ArchivedContext)
    (ownerOrPossessorUnknownOrUnlocatable : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (ownerOrPossessorUnknownOrUnlocatable)

/-- Section 197. Legal authority subject to designation and the Code of Penal Procedure. -/
def designatedEmployeeSearchPowerApplies (context : ArchivedContext)
    (employeeDesignated objectWithinAct compliesWithCodeOfPenalProcedure : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (employeeDesignated ∧ objectWithinAct ∧ compliesWithCodeOfPenalProcedure)

/-- Section 198. Required reference to s. 189 particulars in minutes. -/
def seizureMinutesRequireSection189Information (context : ArchivedContext)
    (minutesOfSeizure : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (minutesOfSeizure)

/-- Section 198.1. Before expiry of ordinary 120-day period, seek up to 90 days from judge. -/
def specialSeizureExtensionApplicationAllowed (context : ArchivedContext)
    (appliedBefore120DayExpiry : Prop) (requestedDays : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (appliedBefore120DayExpiry ∧ requestedDays ≤ 90)

/-- Section 203. Forfeiture trigger after qualifying guilty plea or finding. -/
def seizedTimberForfeitureTriggered (context : ArchivedContext)
    (seizedUnderChapterII timberCutInContravention guiltyPleaOrFinding : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (seizedUnderChapterII ∧ timberCutInContravention ∧ guiltyPleaOrFinding)

/-- Section 204. Prompt written report to Minister. -/
def employeeMustReportSeizure (context : ArchivedContext)
    (seizureDuringInspectionOrSearch : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (seizureDuringInspectionOrSearch)

/-- Section 205. Employee authorization required for use or removal. -/
def seizedTimberUseOrRemovalProhibited (context : ArchivedContext)
    (seizedOnInspectionOrSearch usedRemovedOrAllowedRemoval employeeAuthorized : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (seizedOnInspectionOrSearch ∧ usedRemovedOrAllowedRemoval ∧ ¬ employeeAuthorized)

/-- Section 208. Permit issuance duty for Category I lands and statutory recipients. -/
def ministerIssuesCategoryOnePermits (context : ArchivedContext)
    (categoryOneLand qualifyingLocalGovernmentOrNaskapiBody : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (categoryOneLand ∧ qualifyingLocalGovernmentOrNaskapiBody)

/-- Section 209. May designated Forest Conservation Month. -/
def forestConservationMonth (context : ArchivedContext)
    (month : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (month = 5)

/-- Section 210. Government power to establish research council. -/
def governmentMayEstablishResearchCouncil (context : ArchivedContext)
    (forStatutoryForestResearchPlanningOrCoordination : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (forStatutoryForestResearchPlanningOrCoordination)

/-- Section 211. Duty to prepare measures encouraging public participation. -/
def ministerMustPrepareParticipationMeasures (context : ArchivedContext)
    (measureFostersParticipationInForestOrientations : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (measureFostersParticipationInForestOrientations)

/-- Section 211.1. Ministerial duty to promote understanding of filed material. -/
def ministerPromotesUnderstandingOfReports (context : ArchivedContext)
    (measureFacilitatesUnderstandingOfRequiredPlansOrReports : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (measureFacilitatesUnderstandingOfRequiredPlansOrReports)

/-- Section 212. First report coverage dates, April 2000 through March 2008. -/
def initialForestStatusReportPeriodMatches (context : ArchivedContext)
    (startDate endDate : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (startDate = 20000401 ∧ endDate = 20080331)

/-- Section 213. Cancels specified timber limits or guarantees from April 1, 1987. -/
def timberLimitOrGuaranteeCancelled (context : ArchivedContext)
    (stateDomainTimberLimit coveredGuaranteeUnderFormerSection93 : Prop) (date : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (19870401 ≤ date ∧ (stateDomainTimberLimit ∨ coveredGuaranteeUnderFormerSection93))

/-- Section 214. Cancels covered T-9 timber supply agreement from April 1, 1987. -/
def formerSection106AgreementCancelled (context : ArchivedContext)
    (agreementUnderFormerSection106 : Prop) (date : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (agreementUnderFormerSection106 ∧ 19870401 ≤ date)

/-- Section 215. Ends other forestry instruments and T-9 ss. 93/106 orders from April 1, 1987. -/
def otherFormerTimberAuthorityWithoutEffect (context : ArchivedContext)
    (coveredTimberSupplyInstrumentOrOrder : Prop) (date : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (coveredTimberSupplyInstrumentOrOrder ∧ 19870401 ≤ date)

/-- Section 216. Extinguishes specified privileges, hypothecs and rights from April 1, 1987. -/
def securedRightExtinguished (context : ArchivedContext)
    (qualifyingRightAffectingTimberLimitGuaranteeOrAgreement : Prop) (date : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (qualifyingRightAffectingTimberLimitGuaranteeOrAgreement ∧ 19870401 ≤ date)

/-- Section 217. Indemnity for qualifying uncompensated holder. -/
def formerLimitHolderEntitledToIndemnity (context : ArchivedContext)
    (limitCancelledUnderFormerSection93 noMinisterialCompensationOnNov13_1986 : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (limitCancelledUnderFormerSection93 ∧ noMinisterialCompensationOnNov13_1986)

/-- Section 218. Residual value basis for eligible permanent works and improvements. -/
def formerLimitCompensationMatchesResidualValue (context : ArchivedContext)
    (residualValue indemnity : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (indemnity = residualValue)

/-- Section 219. Two transitional entitlement routes. -/
def transitionalSupplyAgreementEntitlement (context : ArchivedContext)
    (plantPermitHeldMarch31_1987 cancellationUnder213Or214 formerSection93LimitCancelled plantOperatingMarch31_1987 receivedSupplyGuarantee : Prop) : Prop :=
  context.applicableVersionVerified ∧
    ((plantPermitHeldMarch31_1987 ∧ cancellationUnder213Or214) ∨ (formerSection93LimitCancelled ∧ plantOperatingMarch31_1987 ∧ ¬ receivedSupplyGuarantee))

/-- Section 220. Authority only to extent of Government-authorized shipment; repeal ends agreement. -/
def outsideQuebecPlantAgreementConditionMet (context : ArchivedContext)
    (qualifyingSection219SecondParagraphPlantOutsideQuebec shipmentAuthorizedBySection161Order : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (qualifyingSection219SecondParagraphPlantOutsideQuebec ∧ shipmentAuthorizedBySection161Order)

/-- Section 221. Transitional entitlement for other qualifying permit holders. -/
def otherHistoricPlantEntitledToAgreement (context : ArchivedContext)
    (outsideSections217And219 permitHeldMarch31_1987 processedQualifyingTimberOverFiveYears : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (outsideSections217And219 ∧ permitHeldMarch31_1987 ∧ processedQualifyingTimberOverFiveYears)

/-- Section 222. Historical volumes must be considered in addition to s. 43 criteria. -/
def transitionalVolumeFactorsConsidered (context : ArchivedContext)
    (considersSection43Factors considersApplicableHistoricAverage : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (considersSection43Factors ∧ considersApplicableHistoricAverage)

/-- Section 223. Historical supply location considered with s. 47 criteria. -/
def transitionalUnitLocationFactorsConsidered (context : ArchivedContext)
    (considersSection47Factors considersHistoricSupply : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (considersSection47Factors ∧ considersHistoricSupply)

/-- Section 224. New holder owes residual value for prior qualifying works. -/
def priorWorksCompensationDueFromNewHolder (context : ArchivedContext)
    (unitUnderSection223 eligibleWorksBeforeApril1_1987 doneByPriorEligibleHolder : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (unitUnderSection223 ∧ eligibleWorksBeforeApril1_1987 ∧ doneByPriorEligibleHolder)

/-- Section 225. Cooperative retains former rights in qualifying transition. -/
def loggingCooperativeRightsPreserved (context : ArchivedContext)
    (prescribedRelationshipAtCancellation noPlantPermitOnMarch31_1987 authorizedAgreementOrDesignation : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (prescribedRelationshipAtCancellation ∧ noPlantPermitOnMarch31_1987 ∧ authorizedAgreementOrDesignation)

/-- Section 226. Identifies qualifying auxiliary timber supply agreement. -/
def auxiliarySupplyCommitmentWithinTransition (context : ArchivedContext)
    (inForceMarch31_1987 governmentAuxiliarySupplyAgreement noSupplyAgreementForPlant : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (inForceMarch31_1987 ∧ governmentAuxiliarySupplyAgreement ∧ noSupplyAgreementForPlant)

/-- Section 227. Treats designated Forêt Montmorency lease under successor framework. -/
def montmorencyLeaseTransitionApplies (context : ArchivedContext)
    (specifiedLeaseBetweenQuebecAndUniversiteLaval : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (specifiedLeaseBetweenQuebecAndUniversiteLaval)

/-- Section 228. No ordinary compensation or recourse, subject to qualifying exchange exception. -/
def ordinaryCancellationCompensationBarApplies (context : ArchivedContext)
    (cancellationUnder213To215 qualifyingPropertyExchange : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (cancellationUnder213To215 ∧ ¬ qualifyingPropertyExchange)

/-- Section 229. Thirty-day final written acceptance window. -/
def finalProposalAcceptedTimely (context : ArchivedContext)
    (acceptedAsDrawnInWriting : Prop) (daysFromFinalNotice : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (acceptedAsDrawnInWriting ∧ daysFromFinalNotice ≤ 30)

/-- Section 230. Interim permit eligibility pending agreement. -/
def section219InterimPermitAvailable (context : ArchivedContext)
    (qualifyingSection219Person agreementHasTakenEffect : Prop) (date : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (qualifyingSection219Person ∧ ¬ agreementHasTakenEffect ∧ 19870401 ≤ date)

/-- Section 231. Interim permit to qualifying cooperative. -/
def cooperativeInterimPermitAvailable (context : ArchivedContext)
    (qualifyingSection225Cooperative associatedAgreementHasTakenEffect : Prop) (date : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (qualifyingSection225Cooperative ∧ ¬ associatedAgreementHasTakenEffect ∧ 19870401 ≤ date)

/-- Section 232. Interim timber supply pending first agreement. -/
def section221InterimSupplyAvailable (context : ArchivedContext)
    (qualifyingSection221Person agreementHasTakenEffect : Prop) (date : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (qualifyingSection221Person ∧ ¬ agreementHasTakenEffect ∧ 19870401 ≤ date)

/-- Section 233. Membership and statutory management rules for interim permit holders. -/
def interimPermitHolderHasProtectionAndStandardsDuties (context : ArchivedContext)
    (permitUnderSection230To232 : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (permitUnderSection230To232)

/-- Section 234. Dues under s. 5 for felled and scaled timber under interim permit. -/
def interimPermitDuesArePayable (context : ArchivedContext)
    (permitUnderSection230To232 timberFelledAndScaled : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (permitUnderSection230To232 ∧ timberFelledAndScaled)

/-- Section 235. Creditor notice before July 1, 1987 to renew qualifying right. -/
def renewalNoticeTimely (context : ArchivedContext)
    (eligibleExtinguishedRight notifiedProperRecipient : Prop) (date : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (eligibleExtinguishedRight ∧ notifiedProperRecipient ∧ date < 19870701)

/-- Section 236. Ordinary chapter expiry on April 1, 1990. -/
def ordinaryTransitionChapterExpired (context : ArchivedContext)
    (date : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (19900401 ≤ date)

/-- Section 236.0.1. Two savings extending chapter applicability past ordinary expiry. -/
def chapterContinuesUnderSaving (context : ArchivedContext)
    (proposalSentUnderSection229 thirtyDayPeriodUnexpired agreementUnderSection219Or221 effectiveAfterApril1_1990 agreementNotYetEffective : Prop) : Prop :=
  context.applicableVersionVerified ∧
    ((proposalSentUnderSection229 ∧ thirtyDayPeriodUnexpired) ∨ (agreementUnderSection219Or221 ∧ effectiveAfterApril1_1990 ∧ agreementNotYetEffective))

/-- Section 236.1. Application to forest management on State domain despite specified other rules. -/
def stateForestActivityWithinAct (context : ArchivedContext)
    (forestManagementInStateDomainForests : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (forestManagementInStateDomainForests)

/-- Section 239. Ministerial abatement for qualifying fixed-rate historical payer. -/
def historicalCashDuesAbatementAvailable (context : ArchivedContext)
    (qualifyingFixedRatePayerOnMarch31_1987 notCoveredBySection228SecondParagraph : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (qualifyingFixedRatePayerOnMarch31_1987 ∧ notCoveredBySection228SecondParagraph)

/-- Section 239.1. Historical credit power for eligible exporter during statutory period. -/
def softwoodExportCreditAvailable (context : ArchivedContext)
    (permitHolderExportsSoftwoodSubjectToDuty : Prop) (date : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (permitHolderExportsSoftwoodSubjectToDuty ∧ 19870401 ≤ date ∧ date ≤ 19880401)

/-- Section 255. Exact predecessor T-9 section set directs to corresponding provision. -/
def landsAndForestsReferenceSubstituted (context : ArchivedContext)
    (sectionNumber : Nat) : Prop :=
  context.applicableVersionVerified ∧
    (sectionNumber = 4 ∨ sectionNumber = 5 ∨ sectionNumber = 6 ∨ (66 ≤ sectionNumber ∧ sectionNumber ≤ 168))

/-- Section 256. Continuity of certification and agreement in changed territory. -/
def labourCertificationAndAgreementContinues (context : ArchivedContext)
    (qualifyingCertificationOrCollectiveAgreement loggingTerritoryChangedByFirstAgreementOrPermit : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (qualifyingCertificationOrCollectiveAgreement ∧ loggingTerritoryChangedByFirstAgreementOrPermit)

/-- Section 256.1. Authority to designate officers for enforcement. -/
def ministerialEnforcementDesignationAvailable (context : ArchivedContext)
    (designatedFromOfficers entrustedWithEnforcement : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (designatedFromOfficers ∧ entrustedWithEnforcement)

/-- Section 257. Administration assigned to named Minister. -/
def ministerResponsibleForAct (context : ArchivedContext)
    (actorIsMinisterOfNaturalResourcesAndWildlife : Prop) : Prop :=
  context.applicableVersionVerified ∧
    (actorIsMinisterOfNaturalResourcesAndWildlife)

end QuebecLaw.HistoricalForestAct.Provisions491To563
