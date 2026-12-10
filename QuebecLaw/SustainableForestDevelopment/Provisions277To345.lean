namespace QuebecLaw.SustainableForestDevelopment.Provisions277To345

/-- A-18.1, s. 240. Section-specific fine bounds for covered seedling or section 206 offences. -/
def seedlingOffenceFineWithinOrdinaryBounds (dollars : Nat) : Prop :=
  200 ≤ dollars ∧ dollars ≤ 5000

/-- A-18.1, s. 241. Offence gate for use or removal of seized timber without authorization. -/
def seizedTimberUnauthorizedUseOffenceGate (timberSeizedInCoveredProcess usedRemovedOrAllowedRemoval custodianAuthorized : Prop) : Prop :=
  timberSeizedInCoveredProcess ∧ usedRemovedOrAllowedRemoval ∧ ¬ custodianAuthorized

/-- A-18.1, s. 242. Fine range for knowingly false or misleading required filing. -/
def requiredFalseFilingFineWithinBounds (dollars : Nat) : Prop :=
  5000 ≤ dollars ∧ dollars ≤ 25000

/-- A-18.1, s. 243. Official obstruction branch of offence. -/
def officialObstructionOffenceGate (coveredOfficialExercisingFunctions hindersOrRefusesOrderOrAssistance : Prop) : Prop :=
  coveredOfficialExercisingFunctions ∧ hindersOrRefusesOrderOrAssistance

/-- A-18.1, s. 244. Three prescribed regulatory fine ranges. -/
def specifiedRegulatoryFineWithinTier (tier dollars : Nat) : Prop :=
  if tier = 1 then 200 ≤ dollars ∧ dollars ≤ 1000 else if tier = 2 then 500 ≤ dollars ∧ dollars ≤ 2000 else tier = 3 ∧ 1000 ≤ dollars ∧ dollars ≤ 5000

/-- A-18.1, s. 245. Per-tree bounds when applicable regulation or pilot project uses that unit. -/
def perTreeRegulatoryOrPilotFineWithinBounds (dollarsPerTree : Nat) : Prop :=
  10 ≤ dollarsPerTree ∧ dollarsPerTree ≤ 450

/-- A-18.1, s. 246. Per-tree bounds for covered plan or sugar-bush permit breaches. -/
def perTreePlanOrSugarBushFineWithinBounds (dollarsPerTree : Nat) : Prop :=
  20 ≤ dollarsPerTree ∧ dollarsPerTree ≤ 900

/-- A-18.1, s. 247. Subsequent-conviction doubling except under section 237. -/
def repeatConvictionDoublingApplies (subsequentConviction fineUnderSection237 : Prop) : Prop :=
  subsequentConviction ∧ ¬ fineUnderSection237

/-- A-18.1, s. 248. Chapter minimum fine of $300. -/
def chapterFineMinimumSatisfied (dollars : Nat) : Prop :=
  300 ≤ dollars

/-- A-18.1, s. 249. Three statutory fine assessment factors. -/
def fineAssessmentFactorsConsidered (gravityOfDamage fragilityOfEnvironmentOrResources monetaryGainOrOtherAdvantage : Prop) : Prop :=
  gravityOfDamage ∧ fragilityOfEnvironmentOrResources ∧ monetaryGainOrOtherAdvantage

/-- A-18.1, s. 250. Repair order needs notice or defendant’s presence. -/
def repairOrderNoticeGate (priorNoticeSentToDefendant defendantBeforeJudge : Prop) : Prop :=
  priorNoticeSentToDefendant ∨ defendantBeforeJudge

/-- A-18.1, s. 251. Covered manager or principal may be liable for prevention failure or participation. -/
def managerOrPrincipalOffenceGate (coveredRole failedReasonablePreventionSteps orderedAuthorizedConsentedOrParticipated : Prop) : Prop :=
  coveredRole ∧ (failedReasonablePreventionSteps ∨ orderedAuthorizedConsentedOrParticipated)

/-- A-18.1, s. 252. Parties liable for assistance, advice, encouragement or incitement. -/
def offencePartyGate (underlyingOffence aids advisesEncouragesOrIncites : Prop) : Prop :=
  underlyingOffence ∧ (aids ∨ advisesEncouragesOrIncites)

/-- A-18.1, s. 253. Statement of costs presented after five days’ notice. -/
def costRecoveryPresentationNoticeSatisfied (daysNotice : Nat) (statementPresentedToCourtOfQuebecJudge : Prop) : Prop :=
  5 ≤ daysNotice ∧ statementPresentedToCourtOfQuebecJudge

/-- A-18.1, s. 254. Section 242 two years from opening the investigation coupled with five-year outer limit. -/
def falseStatementProceedingTimely (withinTwoYearsAfterInvestigationOpened withinFiveYearsAfterOffence : Prop) : Prop :=
  withinTwoYearsAfterInvestigationOpened ∧ withinFiveYearsAfterOffence

/-- A-18.1, s. 254.1. Five-year pilot maximum and two-year authorized extension. -/
def pilotDurationWithinLimits (originalYears extensionYears : Nat) (ministerFindsNecessary governmentAuthorizesExtension : Prop) : Prop :=
  originalYears ≤ 5 ∧ extensionYears ≤ 2 ∧ (0 < extensionYears → ministerFindsNecessary ∧ governmentAuthorizesExtension)

end QuebecLaw.SustainableForestDevelopment.Provisions277To345
