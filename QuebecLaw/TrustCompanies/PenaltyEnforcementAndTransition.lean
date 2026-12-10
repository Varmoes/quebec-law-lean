namespace QuebecLaw.TrustCompanies.PenaltyEnforcementAndTransition

/-- S-29.02, s. 300. Filing gives enforceability equivalent to a final judgment without appeal. -/
def recoveryDecisionEnforceable (recoveryCertificateFiled finalDecisionCopyFiled statesDebtAmount filedAtCompetentCourt : Prop) : Prop :=
  recoveryCertificateFiled ∧ finalDecisionCopyFiled ∧ statesDebtAmount ∧ filedAtCompetentCourt

/-- S-29.02, s. 301. Recovery charge owed in prescribed cases and conditions. -/
def recoveryChargeDue (prescribedCase prescribedConditionsMet : Prop) : Prop :=
  prescribedCase ∧ prescribedConditionsMet

/-- S-29.02, s. 302. Selected penalty register fields. -/
def penaltyRegisterCoreContents (impositionDate failureDateAndNature legalBasis amount : Prop) : Prop :=
  impositionDate ∧ failureDateAndNature ∧ legalBasis ∧ amount

/-- S-29.02, s. 302.1. Two-million-dollar ceiling on each contravention. -/
def tribunalPenaltyWithinPerContraventionCap (amountDollars : Nat) : Prop :=
  amountDollars ≤ 2000000

/-- S-29.02, s. 302.2. Default minimum and maximum fines. -/
def defaultOffenceFineBounds (isNaturalPerson : Bool) : Nat × Nat :=
  if isNaturalPerson then (2000, 150000) else (3000, 200000)

/-- S-29.02, s. 303. Refusal, neglect, destruction or falsification of a covered auditor declaration. -/
def secretaryDeclarationOffenceGrounds (secretaryOfAuthorizedTrustCompany coveredDeclaration refusedOrNeglectedDelivery destroyedOrFalsified : Prop) : Prop :=
  secretaryOfAuthorizedTrustCompany ∧ coveredDeclaration ∧ (refusedOrNeglectedDelivery ∨ destroyedOrFalsified)

/-- S-29.02, s. 304. Three offence classes concerning requests, auditors and reporting. -/
def auditAndNoticeOffenceGrounds (failedSection38Request unlawfullyRemovedAuditor omittedRequiredAuthorityNotice : Prop) : Prop :=
  failedSection38Request ∨ unlawfullyRemovedAuditor ∨ omittedRequiredAuthorityNotice

/-- S-29.02, s. 305. Five offence classes on capital, identity, authorization and supervision. -/
def authorizationAndSupervisionOffenceGrounds (capitalRuleBreach prohibitedIdentity unauthorizedBusiness knowinglyFalseRegulatorMaterial supervisoryObstructionOrAttempt : Prop) : Prop :=
  capitalRuleBreach ∨ prohibitedIdentity ∨ unauthorizedBusiness ∨ knowinglyFalseRegulatorMaterial ∨ supervisoryObstructionOrAttempt

/-- S-29.02, s. 306. Four principal offence categories. -/
def orderAndFraudOffenceGrounds (orderBreach prohibitedBusinessAfterAuthorizationDecision misleadingClientMaterial knowingOrConstructiveFraudParticipation : Prop) : Prop :=
  orderBreach ∨ prohibitedBusinessAfterAuthorizationDecision ∨ misleadingClientMaterial ∨ knowingOrConstructiveFraudParticipation

/-- S-29.02, s. 307. Designated regulatory offence and section 306 ceiling. -/
def prescribedPenaltyWithinSection306 (prescribedAmongRegulatoryOffences penaltiesWithinSection306 : Prop) : Prop :=
  prescribedAmongRegulatoryOffences ∧ penaltiesWithinSection306

/-- S-29.02, s. 308. Twofold and threefold fine multipliers once the qualifying ordinal is determined. -/
def repeatOffenceFine (baseFine offenceOrdinal : Nat) : Nat :=
  baseFine * (if offenceOrdinal ≤ 1 then 1 else if offenceOrdinal = 2 then 2 else 3)

/-- S-29.02, s. 309. Doubles an applicable natural-person fine bound for director or officer. -/
def directorOrOfficerFine (naturalPersonFine : Nat) : Nat :=
  2 * naturalPersonFine

/-- S-29.02, s. 310. One offence per day of established continuation. -/
def separateContinuingOffences (daysContinued : Nat) : Nat :=
  daysContinued

/-- S-29.02, s. 311. Liability for assistance or inducement. -/
def participationOffenceGrounds (anotherCommittedOffence helpedByActOrOmission inducedCommission : Prop) : Prop :=
  anotherCommittedOffence ∧ (helpedByActOrOmission ∨ inducedCommission)

/-- S-29.02, s. 312. Attribution from a representative or employee subject to due diligence. -/
def offenceAttributedToParty (agentMandataryOrEmployeeCommitted establishedDueDiligence : Prop) : Prop :=
  agentMandataryOrEmployeeCommitted ∧ ¬ establishedDueDiligence

/-- S-29.02, s. 313. Rebuttable offence presumption for directors. -/
def directorOffencePresumed (director coveredEntityOrRepresentativeCommitted establishedDueDiligence : Prop) : Prop :=
  director ∧ coveredEntityOrRepresentativeCommitted ∧ ¬ establishedDueDiligence

/-- S-29.02, s. 314. Reasons required when minimum fine imposed despite aggravation. -/
def minimumFineReasonsRequired (aggravatingFactor imposesMinimumFine : Prop) : Prop :=
  aggravatingFactor ∧ imposesMinimumFine

/-- S-29.02, s. 315. Application with statement and cap based on the benefit realized. -/
def additionalBenefitFineWithinPower (benefit fine : Nat) (prosecutorAppliedWithStatement : Prop) : Prop :=
  prosecutorAppliedWithStatement ∧ fine ≤ benefit

/-- S-29.02, s. 316. Proof prerequisite for considering ability to pay. -/
def abilityToPayMayBeConsidered (fineAboveMinimum determiningPaymentTime proofOfAssetsAndLiabilities : Prop) : Prop :=
  (fineAboveMinimum ∨ determiningPaymentTime) ∧ proofOfAssetsAndLiabilities

/-- S-29.02, s. 317. Both prescriptive limits for initiating proceedings. -/
def prosecutionWithinLimitationPeriods (withinThreeYearsFromInvestigationOpened withinFiveYearsFromOffence : Prop) : Prop :=
  withinThreeYearsFromInvestigationOpened ∧ withinFiveYearsFromOffence

/-- S-29.02, s. 318. Authority’s power to institute proceedings for statutory offences. -/
def authorityMayInstituteProsecution (offenceUnderThisAct : Prop) : Prop :=
  offenceUnderThisAct

/-- S-29.02, s. 319. Remittance where the Authority took charge of prosecution. -/
def fineRemittedToAuthority (authorityTookChargeOfProsecution : Prop) : Prop :=
  authorityTookChargeOfProsecution

/-- S-29.02, s. 320. Authorization transition for predecessor licence holders, except the special restriction case. -/
def predecessorLicenceTransition (heldLicenceJune12_2019 solelyNoNewContractsRestriction : Prop) : Prop :=
  heldLicenceJune12_2019 ∧ ¬ solelyNoNewContractsRestriction

/-- S-29.02, s. 320. A restriction solely against new contracts yields nonfinal revocation. -/
def predecessorLicenceBecomesNonfinalRevocation
    (heldLicenceJune12_2019 solelyNoNewContractsRestriction : Prop) : Prop :=
  heldLicenceJune12_2019 ∧ solelyNoNewContractsRestriction

/-- S-29.02, s. 321. Transfer of a pending predecessor proceeding without a hearing underway. -/
def transitionalProceedingContinuesBeforeFinancialTribunal (priorProceedingUnderPredecessor251 hearingNotBegunJune13_2019 : Prop) : Prop :=
  priorProceedingUnderPredecessor251 ∧ hearingNotBegunJune13_2019

/-- S-29.02, s. 322. Annual Government administration costs borne by the Authority. -/
def administrationCostsBorneByAuthority (governmentIncurredInAdministration governmentDeterminedAnnualCosts : Prop) : Prop :=
  governmentIncurredInAdministration ∧ governmentDeterminedAnnualCosts

/-- S-29.02, s. 324. Substantive replacement of the predecessor trust companies and savings companies statute. -/
def predecessorReplaced (chapterCode : String) : Prop :=
  chapterCode = "S-29.01"

/-- S-29.02, s. 325. Administration assigned to the Authority. -/
def authorityAdministersAct (actorIsAuthority : Prop) : Prop :=
  actorIsAuthority

/-- S-29.02, s. 326. Minister of Finance responsible for carrying out the Act. -/
def ministerCarriesOutAct (actorIsMinisterOfFinance : Prop) : Prop :=
  actorIsMinisterOfFinance

end QuebecLaw.TrustCompanies.PenaltyEnforcementAndTransition
