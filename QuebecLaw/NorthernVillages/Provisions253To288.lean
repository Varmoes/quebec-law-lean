namespace QuebecLaw.NorthernVillages.Provisions253To288


/-- Section 218. Authority for tax to fund required regional share subject to section 237. -/
def regionalShareTaxAllowed
    (shareRequiredByRegionalGovernment under237 valuationAreaFrontageOrEqualRatepayerBasis : Prop) : Prop :=
  shareRequiredByRegionalGovernment ∧ under237 ∧ valuationAreaFrontageOrEqualRatepayerBasis

/-- Section 218.1. Annual substitute compensation before property tax for covered buildings and uncharged services. -/
def annualCompensationBylawAllowed
    (noPropertyTaxYet councilBylaw coveredBuilding generalAdministrationOrServiceWithoutSpecificCharge : Prop) : Prop :=
  noPropertyTaxYet ∧ councilBylaw ∧ coveredBuilding ∧ generalAdministrationOrServiceWithoutSpecificCharge

/-- Section 218.2. Two religious immovable exemptions and a nonprofit use helper. -/
def compensationExempt
    (coveredWorshipOrClergyProperty religiousOrCharitableUseConditionsMet : Prop) : Prop :=
  coveredWorshipOrClergyProperty ∨ religiousOrCharitableUseConditionsMet

/-- Section 219. Annual tax instalment option with even payments under by-law. -/
def annualTaxInstalmentCompliant
    (councilBylaw permitsInstalments equalInstalments : Prop) : Prop :=
  councilBylaw ∧ permitsInstalments ∧ equalInstalments

/-- Section 221. Five-percent default, by-law changes, ministerial cap and early payment discount helper. -/
def annualInterestRateAllowed
    (validCouncilBylaw : Prop) (rateBasisPoints : Nat) (ministerMaximum : Option Nat) : Prop :=
  rateBasisPoints = 500 ∨ (validCouncilBylaw ∧ (rateBasisPoints < 500 ∨ (500 < rateBasisPoints ∧ ∃ maximum, ministerMaximum = some maximum ∧ rateBasisPoints ≤ maximum)))

/-- Section 222. Three-year prescription for municipal tax arrears. -/
def taxArrearsPrescribed
    (threeYearPrescriptionAcquired : Prop) : Prop :=
  threeYearPrescriptionAcquired

/-- Section 223. Special roll for subsequent taxes or Council order and incorporation into next general roll. -/
def specialCollectionRollDue
    (newTaxAfterGeneralRoll councilOrderedSpecialRoll : Prop) : Prop :=
  newTaxAfterGeneralRoll ∨ councilOrderedSpecialRoll

/-- Section 224. Both budget adoption and transmission to both authorities precede completion. -/
def collectionRollMayBeCompleted
    (municipalBudgetAdopted transmittedToMinister transmittedToRegionalGovernment : Prop) : Prop :=
  municipalBudgetAdopted ∧ transmittedToMinister ∧ transmittedToRegionalGovernment

/-- Section 225. Sixty-day demand period and default tax payment period subject to section 219. -/
def paymentDemandsSentTimely
    (sentToAllListedPersons : Prop) (daysAfterRollCompletion : Nat) : Prop :=
  sentToAllListedPersons ∧ daysAfterRollCompletion ≤ 60

/-- Section 226. Municipality sues for tax in territorial Court of Québec. -/
def taxActionForumCompliant
    (inMunicipalityName courtOfQuebec territorialJurisdiction : Prop) : Prop :=
  inMunicipalityName ∧ courtOfQuebec ∧ territorialJurisdiction

/-- Section 227. Ordinary borrowing gate, and approval for temporary financing over 90 percent of approved loan. -/
def ordinaryLoanAuthorizationGate
    (councilResolution ministerAuthorized termSetByMinister financeMinisterConditionsMet : Prop) : Prop :=
  councilResolution ∧ ministerAuthorized ∧ termSetByMinister ∧ financeMinisterConditionsMet

/-- Section 227.1. Municipal resolution for specific or durable authorization, subject to repeal of durable authority. -/
def regionalLoanAuthorizationAvailable
    (councilResolution onBehalfAndInMunicipalityName specificLoan ongoingAuthorization ongoingAuthorizationRepealed : Prop) : Prop :=
  councilResolution ∧ onBehalfAndInMunicipalityName ∧ (specificLoan ∨ (ongoingAuthorization ∧ ¬ ongoingAuthorizationRepealed))

/-- Section 228. December appointment, five fiscal year cap and 120-day report. -/
def ordinaryAuditScheduleCompliant
    (appointedAtFirstDecemberSitting : Prop) (termFiscalYears reportDaysAfterYearEnd : Nat) : Prop :=
  appointedAtFirstDecemberSitting ∧ 0 < termFiscalYears ∧ termFiscalYears ≤ 5 ∧ reportDaysAfterYearEnd ≤ 120

/-- Section 229. Fiscal surplus or deficit becomes next year's revenue or expense. -/
def followingYearBudgetEntryRequired
    (surplusOrDeficitForPastYear : Prop) : Prop :=
  surplusOrDeficitForPastYear

/-- Section 230. Elector threshold and literal disjunction in both archived editions; deposit and repayment helpers. -/
def textualSpecialAuditDuty
    (writtenDemand coversOneOrMoreOfLastFiveYears noSameYearAuditUnder230 outsideCommissionAuditMandate : Prop) (electors : Nat) : Prop :=
  writtenDemand ∧ coversOneOrMoreOfLastFiveYears ∧ 5 ≤ electors ∧ (noSameYearAuditUnder230 ∨ outsideCommissionAuditMandate)

/-- Section 231. Five-year prescription from reporting shortage to Council. -/
def secretaryTreasurerClaimPrescribed
    (claimArisesFromAdministration fiveYearsPrescribedFromShortageReportToCouncil : Prop) : Prop :=
  claimArisesFromAdministration ∧ fiveYearsPrescribedFromShortageReportToCouncil

/-- Section 232. Chapter preserves municipality's recourse on security. -/
def securityRecoursePreserved
    (validRecourseUnderSecretaryTreasurerSecurity : Prop) : Prop :=
  validRecourseUnderSecretaryTreasurerSecurity

/-- Section 233. Service on secretary-treasurer at office or domicile. -/
def serviceOnMunicipalityCompliant
    (servedOnSecretaryTreasurer atOfficeOrDomicile : Prop) : Prop :=
  servedOnSecretaryTreasurer ∧ atOfficeOrDomicile

/-- Section 234. Thirty-day standstill for civil money-only judgments. -/
def pecuniaryJudgmentWaitBarsExecution
    (civilJudgmentAgainstMunicipality moneyOnly thirtyDaysExpired : Prop) : Prop :=
  civilJudgmentAgainstMunicipality ∧ moneyOnly ∧ ¬ thirtyDaysExpired

/-- Section 235. Immediate payment following notification and authorization from authorized funds. -/
def judgmentPaymentDue
    (copyNotifiedAtMunicipalOffice councilOrMayorAuthorized availableFundsGovernedBy212 : Prop) : Prop :=
  copyNotifiedAtMunicipalOffice ∧ councilOrMayorAuthorized ∧ availableFundsGovernedBy212

/-- Section 236. Rendering court may grant time needed to levy funds on application. -/
def judgmentCourtMayAllowLevyTime
    (renderedByCourt municipalityApplied courtDeemsTimeNeeded : Prop) : Prop :=
  renderedByCourt ∧ municipalityApplied ∧ courtDeemsTimeNeeded

/-- Section 237. Publication trigger for specified property-tax regimes with express section 178/191 exclusions. -/
def propertyTaxRulesCommencedByNotice
    (coveredPropertyTaxProvision ministerReadinessNoticePublishedForMunicipality : Prop) : Prop :=
  coveredPropertyTaxProvision ∧ ministerReadinessNoticePublishedForMunicipality

/-- Section 238. Default council reference in regional part identifies Kativik council. -/
def regionalPartCouncilMeaning
    (unqualifiedCouncilReferenceInRegionalPart contraryContext : Prop) : Prop :=
  unqualifiedCouncilReferenceInRegionalPart ∧ ¬ contraryContext

/-- Section 239. Constituents of public-interest regional legal person, with three statutory designations. -/
def kativikConstituent
    (territoryInhabitant municipalityWithJurisdictionInTerritory : Prop) : Prop :=
  territoryInhabitant ∨ municipalityWithJurisdictionInTerritory

/-- Section 241. Regional head office or transfer by published ordinance notice within territory. -/
def regionalHeadOfficeCompliant
    (withinTerritory designatedByOrdinance noticePublishedInGazette : Prop) : Prop :=
  withinTerritory ∧ designatedByOrdinance ∧ noticePublishedInGazette

/-- Section 242. Council's residual exercise of regional powers. -/
def regionalCouncilExercisesPowers
    (matterAssignedToExecutiveCommittee : Prop) : Prop :=
  ¬ matterAssignedToExecutiveCommittee

/-- Section 243. Territorial jurisdiction and binding orders for relevant persons. -/
def regionalOrdersBind
    (withinTerritorialJurisdiction orderWithinRegionalPowers : Prop) : Prop :=
  withinTerritorialJurisdiction ∧ orderWithinRegionalPowers

/-- Section 244. Regional Government acting in unorganized or transitional municipal territory and ministerial by-law approval. -/
def regionalGovernmentActsAsMunicipality
    (withinTerritory unorganized newlyConstituted firstElectionMajorityInOffice : Prop) : Prop :=
  withinTerritory ∧ (unorganized ∨ (newlyConstituted ∧ ¬ firstElectionMajorityInOffice))

/-- Section 245. Contract-based disqualification and contemporaneous disclosure exception. -/
def regionalContractDisqualification
    (coveredDirectOrIndirectContract fixedTariffMunicipalServices postedDisclosureInAllRequiredOfficesThroughoutTenure : Prop) : Prop :=
  coveredDirectOrIndirectContract ∧ ¬ fixedTariffMunicipalServices ∧ ¬ postedDisclosureInAllRequiredOfficesThroughoutTenure

/-- Section 246. Continuing eligibility subject to section 251 exception. -/
def regionalOfficeQualified
    (eligible statutoryQualificationsContinuouslyMet section251ExceptionApplies : Prop) : Prop :=
  (eligible ∧ statutoryQualificationsContinuouslyMet) ∨ section251ExceptionApplies

/-- Section 246.1. Disqualification action through adapted municipal elections procedure. -/
def regionalDisqualificationActionAvailable
    (councilMember underAdaptedE22Procedure : Prop) : Prop :=
  councilMember ∧ underAdaptedE22Procedure

/-- Section 247. Regional Council administers affairs save executive jurisdiction. -/
def regionalCouncilAdministers
    (matterAssignedToExecutiveCommittee : Prop) : Prop :=
  ¬ matterAssignedToExecutiveCommittee

/-- Section 248. Study committees advise and report, and report requires Council adoption at regular meeting. -/
def regionalStudyCommitteeReportEffective
    (committeeOfCouncilMembers adoptedAtRegularCouncilMeeting : Prop) : Prop :=
  committeeOfCouncilMembers ∧ adoptedAtRegularCouncilMeeting

/-- Section 249. Ordinances, by-laws, resolutions and other enactments must pass at a Council sitting. -/
def regionalEnactmentPassedProperly
    (regionalCouncilPassedInSitting : Prop) : Prop :=
  regionalCouncilPassedInSitting

/-- Section 218.2(2). Covered property is used without income for immediate religious or
charitable objects, by the owner or gratuitously by another listed entity. -/
def charitableUseExemption (ownedByReligiousInstitutionOrFabrique ownerUses
    otherReligiousInstitutionOrFabriqueUsesFree noIncomePurpose immediateConstitutiveObjects :
    Prop) : Prop :=
  ownedByReligiousInstitutionOrFabrique ∧
    (ownerUses ∨ otherReligiousInstitutionOrFabriqueUsesFree) ∧
    noIncomePurpose ∧ immediateConstitutiveObjects

/-- Section 221. Early payment discount requires a resolution and applies to every
ratepayer satisfying the condition. The supplied ministerial cap exceeds the statutory
default when a valid increase is in effect. -/
def earlyPaymentDiscountAllowed (resolution allQualifyingRatepayersCovered paidBeforeDue : Prop)
    (discountBasisPoints capBasisPoints : Nat) : Prop :=
  resolution ∧ allQualifyingRatepayersCovered ∧ paidBeforeDue ∧
    discountBasisPoints ≤ max 500 capBasisPoints

/-- Section 223. A special roll merges into the next general roll. -/
def specialRollMayRemainSeparate (newGeneralRollPreparationDateReached : Prop) : Prop :=
  ¬ newGeneralRollPreparationDateReached

/-- Section 225. Section 219 can prescribe a different payment period. -/
def taxPaymentPeriodDays (section219Period : Option Nat) : Nat :=
  section219Period.getD 30

/-- Section 227. Approval applies above, rather than at, 90 percent. -/
def temporaryLoanAboveThresholdApproval (loanResolutionExpense priorMinisterApproval : Prop)
    (temporaryAmount authorizedAmount : Nat) : Prop :=
  loanResolutionExpense ∧ 90 * authorizedAmount < 100 * temporaryAmount → priorMinisterApproval

/-- Section 230. A lawful higher ministerial deposit replaces the $100 default. -/
def specialAuditDepositCents (ministerDepositCents : Nat) : Nat :=
  max 10000 ministerDepositCents

def specialAuditRepaymentCompliant (defaultingOfficer fullShortfallAndCostPaid : Prop)
    (daysSinceReportNotification : Nat) : Prop :=
  defaultingOfficer → fullShortfallAndCostPaid ∧ daysSinceReportNotification ≤ 30

inductive RegionalDesignationLanguage where
  | french | inuit | english

/-- Section 239. Statutory designations of the regional government. -/
def kativikDesignation : RegionalDesignationLanguage → String
  | .french => "Administration régionale Kativik"
  | .inuit => "KATIVIK NUNALILIMAT GOVAMANGA"
  | .english => "Kativik Regional Government"

/-- Section 244. Ministerial approval is required for commencement of these by-laws. -/
def regionalMunicipalBylawMayCommence (passedWhenActingAsMunicipality ministerApproved :
    Prop) : Prop :=
  passedWhenActingAsMunicipality ∧ ministerApproved

end QuebecLaw.NorthernVillages.Provisions253To288
