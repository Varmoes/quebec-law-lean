namespace QuebecLaw.MunicipalElections.Provisions801To840

/-- E-2.2, s. 625.1: Offence for breach of specified provisions in leadership campaigns. -/
def MunicipalLeadershipCampaignListedRuleContraventionOffence (breachOfListedApplicableProvision : Prop) : Prop :=
  breachOfListedApplicableProvision

/-- E-2.2, s. 626: Offence for covered reporting default, including covered former actors. -/
def MunicipalElectionRequiredReportDefaultOffence (coveredRepresentativeOrAgent requiredReportOrReturnNotFiledInTime : Prop) : Prop :=
  coveredRepresentativeOrAgent ∧ requiredReportOrReturnNotFiledInTime

/-- E-2.2, s. 626.0.1: Offence for late payment of advance recovery claim. -/
def MunicipalElectionAdvanceRecoveryClaimDefaultOffence (officialRepresentative treasurerMadeSection474Point2Claim notPaidWithinDeadline : Prop) : Prop :=
  officialRepresentative ∧ treasurerMadeSection474Point2Claim ∧ notPaidWithinDeadline

/-- E-2.2, s. 626.1: Offence for failure to transmit required report in time. -/
def MunicipalPrivateIntervenorReturnDefaultOffence (coveredPrivateIntervenorOrRepresentative requiredReportNotTransmittedInTime : Prop) : Prop :=
  coveredPrivateIntervenorOrRepresentative ∧ requiredReportNotTransmittedInTime

/-- E-2.2, s. 627: Offence for auditor late transmission of required report. -/
def MunicipalPartyAuditorReportDefaultOffence (auditor section488ReportNotTransmittedInTime : Prop) : Prop :=
  auditor ∧ section488ReportNotTransmittedInTime

/-- E-2.2, s. 628: Offence for covered failure to transmit detailed expense account. -/
def MunicipalElectionDeputyAccountDefaultOffence (coveredDeputy detailedExpenseAccountNotTransmittedInTime : Prop) : Prop :=
  coveredDeputy ∧ detailedExpenseAccountNotTransmittedInTime

/-- E-2.2, s. 628.1: Untimely transmission of designated records is an offence. -/
def MunicipalElectionRequiredListReturnOrDeclarationDefaultOffence (listedDocumentNotTransmittedInTime : Prop) : Prop :=
  listedDocumentNotTransmittedInTime

/-- E-2.2, s. 629: Agency's required election expense reporting offence. -/
def MunicipalElectionAdvertisingAgencyAccountDefaultOffence (advertisingAgency failsTimelyTransmissionOfRequiredAccountOrDocuments : Prop) : Prop :=
  advertisingAgency ∧ failsTimelyTransmissionOfRequiredAccountOrDocuments

/-- E-2.2, s. 630: Knowing attendance without right at covered body's sitting. -/
def MunicipalSittingAttendanceKnowinglyWithoutRightOffence (attendsListedBodyAsMember knowsRightLostUnderAct : Prop) : Prop :=
  attendsListedBodyAsMember ∧ knowsRightLostUnderAct

/-- E-2.2, s. 631: Offence for listed unauthorized conduct concerning officer badge. -/
def MunicipalElectionOfficerBadgeConductOffence (coveredBadgeConduct illegalAndWithoutRight : Prop) : Prop :=
  coveredBadgeConduct ∧ illegalAndWithoutRight

/-- E-2.2, s. 632: Candidacy despite knowledge of ineligibility. -/
def MunicipalCandidacyKnowinglyIneligibleOffence (offersSelfForCouncilOffice knowsIneligible : Prop) : Prop :=
  offersSelfForCouncilOffice ∧ knowsIneligible

/-- E-2.2, s. 633: Knowing use of false ballot is an offence. -/
def MunicipalFalseBallotUseOffence (usedBallot knowsBallotFalse : Prop) : Prop :=
  usedBallot ∧ knowsBallotFalse

/-- E-2.2, s. 634: Specified conduct by covered electoral official can constitute offence. -/
def MunicipalElectoralOfficialMisconductOffencePartialGate (coveredOfficer engagedInSpecifiedMisconduct : Prop) : Prop :=
  coveredOfficer ∧ engagedInSpecifiedMisconduct

/-- E-2.2, s. 635: Offence for covered actor's breach of section 213. -/
def MunicipalEmployerOrSchoolSection213ContraventionOffence (employerOrEducationalInstitution contravenedSection213 : Prop) : Prop :=
  employerOrEducationalInstitution ∧ contravenedSection213

/-- E-2.2, s. 636: Coercion to commit designated offence or retaliation for refusal. -/
def MunicipalElectionOfficerCoercionOrRetaliationOffence (usedIntimidationThreatOrSanction seeksSection594Offence retaliatesForRefusal : Prop) : Prop :=
  usedIntimidationThreatOrSanction ∧ (seeksSection594Offence ∨ retaliatesForRefusal)

/-- E-2.2, s. 636.1: Offence for violating listed placement provisions. -/
def MunicipalElectionPosterPlacementOffencePartialGate (erectedElectionOrReferendumPosterOrBillboard violatesSections285Point2ThroughPoint5 : Prop) : Prop :=
  erectedElectionOrReferendumPosterOrBillboard ∧ violatesSections285Point2ThroughPoint5

/-- E-2.2, s. 636.2: General contravention offence independent of other chapter offence provisions. -/
def MunicipalElectionGeneralContraventionOffence (contravenesActOrRegulationUnderAct : Prop) : Prop :=
  contravenesActOrRegulationUnderAct

/-- E-2.2, s. 636.3: Attempt offence for listed categories. -/
def MunicipalElectionListedAttemptOffence (attemptsActInDesignatedOffenceCategory : Prop) : Prop :=
  attemptsActInDesignatedOffenceCategory

/-- E-2.2, s. 637: Acts or omissions aiding offences with statutory knowledge. -/
def MunicipalElectionAidingOffenceGate (actOrOmissionAidedOffence knewOrShouldKnowProbableAid : Prop) : Prop :=
  actOrOmissionAidedOffence ∧ knewOrShouldKnowProbableAid

/-- E-2.2, s. 638: Party presumed to have committed relevant offence of listed actor. -/
def MunicipalPoliticalPartyOffencePresumptionApplies (listedPartyActor committedAllowedOrToleratedOffence : Prop) : Prop :=
  listedPartyActor ∧ committedAllowedOrToleratedOffence

/-- E-2.2, s. 639: Fine range in dollars for covered offences, classified by person and conviction. -/
def municipalElectionGeneralListedOffenceFineRange (legalPerson subsequentConviction : Bool) : Nat × Nat :=
  if legalPerson then (if subsequentConviction then (3000, 12000) else (1500, 6000)) else (if subsequentConviction then (1000, 4000) else (500, 2000))

/-- E-2.2, s. 639.1: Statutory fine range for section 588.1 in dollars. -/
def municipalElectionSection588Point1FineRange  : Nat × Nat :=
  ((1000, 10000) : Nat × Nat)

/-- E-2.2, s. 640: Fine range for covered offences in dollars by legal or natural person. -/
def municipalElectionSection640FineRange (legalPerson : Bool) : Nat × Nat :=
  if legalPerson then (3000, 25000) else (1000, 10000)

/-- E-2.2, s. 640.0.1: Fine range for listed offences in dollars. -/
def municipalElectionSection640Point0Point1FineRange  : Nat × Nat :=
  ((5000, 20000) : Nat × Nat)

/-- E-2.2, s. 640.1: Uses same range as section 639 for different listed offences. -/
def municipalElectionSection640Point1FineRange (legalPerson subsequentConviction : Bool) : Nat × Nat :=
  municipalElectionGeneralListedOffenceFineRange legalPerson subsequentConviction

/-- E-2.2, s. 641: Fine range for listed categories in dollars. -/
def municipalElectionSection641FineRange  : Nat × Nat :=
  ((500, 10000) : Nat × Nat)

/-- E-2.2, s. 641.1: Fine ranges by offender and covered repeat conviction within ten years. -/
def municipalElectionSection641Point1FineRange (legalPerson subsequentWithinTenYears : Bool) : Nat × Nat :=
  if legalPerson then (if subsequentWithinTenYears then (50000, 200000) else (10000, 50000)) else (if subsequentWithinTenYears then (10000, 30000) else (5000, 20000))

/-- E-2.2, s. 642: Maximum in dollars, $50 per day for covered reporting offences. -/
def municipalElectionDelayFineCeiling (daysOfDelay : Nat) : Nat :=
  50 * daysOfDelay

/-- E-2.2, s. 643: Aggregate range in dollars applying statutory per-sitting bounds. -/
def municipalElectionUnauthorizedSittingFineRange (sittingsAttendedWithoutRight : Nat) : Nat × Nat :=
  (50 * sittingsAttendedWithoutRight, 500 * sittingsAttendedWithoutRight)

/-- E-2.2, s. 643.1: Section 635 fine ranges in dollars, classified by person and conviction. -/
def municipalElectionSection635FineRange (legalPerson subsequentConviction : Bool) : Nat × Nat :=
  if legalPerson then (if subsequentConviction then (600, 6000) else (300, 3000)) else (if subsequentConviction then (200, 2000) else (100, 1000))

/-- E-2.2, s. 644: Fine range for section 636 in dollars. -/
def municipalElectionSection636FineRange  : Nat × Nat :=
  ((50, 5000) : Nat × Nat)

/-- E-2.2, s. 644.1: Maximum fine in dollars for section 636.2. -/
def municipalElectionGeneralContraventionFineCeiling  : Nat :=
  500

/-- E-2.2, s. 645: Designated offences are corrupt electoral practices. -/
def MunicipalOffenceClassifiedAsCorruptElectoralPractice (offenceWithinDesignatedSubsectionOrQualifiedAttempt : Prop) : Prop :=
  offenceWithinDesignatedSubsectionOrQualifiedAttempt

/-- E-2.2, s. 645.1: Five-year loss of right to partisan work from judgment. -/
def MunicipalCorruptPracticePartisanWorkBarApplies (foundGuiltyOfCorruptPractice : Prop) (yearsFromJudgment : Nat) : Prop :=
  foundGuiltyOfCorruptPractice ∧ yearsFromJudgment < 5

/-- E-2.2, s. 647: Prosecution authority with specific restriction for section 630. -/
def MunicipalChiefElectoralOfficerProceedingsAuthorityGate (offenceUnderTitle isSection630 lossOfRightArisesUnderTitleIChapter13 : Prop) : Prop :=
  offenceUnderTitle ∧ (isSection630 → lossOfRightArisesUnderTitleIChapter13)

end QuebecLaw.MunicipalElections.Provisions801To840
