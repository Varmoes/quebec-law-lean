namespace QuebecLaw.AntiCorruption

inductive Section19RequestKind where
  | doNotUndertakeInvestigation
  | suspendInvestigation
  | doNotUndertakeAudit
  | suspendAudit

/-- Day values are chronological ordinals. Supply the two-year anniversary calculated under
the governing calendar rules and any effective withdrawal date. -/
def section19PrescriptionSuspended (_kind : Section19RequestKind)
    (requestedByCommissionerOrAssociate quebecLawPrescription : Bool)
    (day requestDay secondAnniversary : Nat) (withdrawalDay : Option Nat) : Bool :=
  requestedByCommissionerOrAssociate && quebecLawPrescription &&
    decide (requestDay ≤ day ∧ day < min secondAnniversary
      (withdrawalDay.getD secondAnniversary))

inductive AntiCorruptionProtectedActor where
  | actingWithinPermanentAntiCorruptionUnit
  | authorizedAuditor

def section20JudicialProceedingsBarred (_actor : AntiCorruptionProtectedActor)
    (inExerciseOfFunctionsUnderAct goodFaithActOrOmission : Bool) : Bool :=
  inExerciseOfFunctionsUnderAct && goodFaithActOrOmission

inductive AntiCorruptionRemedy where
  | judicialReviewUnderCodeOfCivilProcedure
  | injunction

def section21RemedyBarred (_actor : AntiCorruptionProtectedActor) (_remedy : AntiCorruptionRemedy)
    (inExerciseOfFunctionsUnderAct questionOfJurisdiction : Bool) : Bool :=
  inExerciseOfFunctionsUnderAct && !questionOfJurisdiction

def section21AppealJudgeMaySummarilyAnnul
    (applicationMade decisionOrderOrInjunctionContravenesSection21 : Bool) : Bool :=
  applicationMade && decisionOrderOrInjunctionContravenesSection21

def section22ActivityReportingComplies (reportsInYear longestIntervalInMonths : Nat) : Bool :=
  decide (2 ≤ reportsInYear ∧ longestIntervalInMonths ≤ 8)

def section22MayReportRecommendations (madeUnderSection9Paragraph1Subparagraph4Or5 : Bool) :
    Bool :=
  madeUnderSection9Paragraph1Subparagraph4Or5

def section22MayPublishOtherReport (withinCommissionerAuthority sufficientlyImportant : Bool) :
    Bool :=
  withinCommissionerAuthority && sufficientlyImportant

def section23FiscalYearEnd : Nat × Nat := (3, 31)

def section24AnnualEstimatesComply (submittedToMinister coversNextFiscalYear
    meetsMinisterFormContentAndSchedule : Bool) : Bool :=
  submittedToMinister && coversNextFiscalYear && meetsMinisterFormContentAndSchedule

def section25ReportSubmissionTimely (monthDay : Nat) : Bool := decide (monthDay ≤ 731)

inductive AnnualReportTablingClock where
  | fromReceipt (days : Nat)
  | fromResumption (days : Nat)

def section25TablingTimely (clock : AnnualReportTablingClock) : Bool :=
  match clock with
  | .fromReceipt days | .fromResumption days => decide (days ≤ 30)

inductive Section25DisclosureCountText where
  | french
  | english

structure AnnualManagementReportContents where
  includesReceivedDisclosureCount : Bool
  includesRetainedDisclosureCount : Bool
  includesExaminedDisclosureCount : Bool
  includesAuditReferrals : Bool
  includesInvestigationsRequested : Bool
  includesArrests : Bool
  includesConvictions : Bool
  includesOtherInformationRequiredByMinister : Bool

def section25ReportContentsComply (text : Section25DisclosureCountText)
    (contents : AnnualManagementReportContents) : Bool :=
  let hasSecondDisclosureCount := match text with
    | .french => contents.includesRetainedDisclosureCount
    | .english => contents.includesExaminedDisclosureCount
  contents.includesReceivedDisclosureCount && hasSecondDisclosureCount &&
    contents.includesAuditReferrals && contents.includesInvestigationsRequested &&
    contents.includesArrests && contents.includesConvictions &&
    contents.includesOtherInformationRequiredByMinister

def section25PublicPresentationComplies (publicInNationalCapital : Bool)
    (daysSinceTabling : Nat) : Bool :=
  publicInNationalCapital && decide (daysSinceTabling ≤ 15)

inductive AntiCorruptionDisclosureBasis where
  | wrongdoingCommitted
  | wrongdoingImminent
  | discloserAskedToCommitWrongdoing

def section26MayDiscloseToCommissioner (_basis : AntiCorruptionDisclosureBasis)
    (personBelievesInformationCouldShowBasis : Bool) : Bool :=
  personBelievesInformationCouldShowBasis

inductive AntiCorruptionDisclosureRestriction where
  | publicOrPrivateSectorAccessOrPrivacyLaw
  | otherQuebecCommunicationRestriction
  | loyaltyOrConfidentialityDuty
  | lawyerOrNotaryClientProfessionalSecrecy

def section27OverridesRestriction (qualifyingWrongdoingDisclosure : Bool)
    (restriction : AntiCorruptionDisclosureRestriction) : Bool :=
  qualifyingWrongdoingDisclosure && match restriction with
  | .lawyerOrNotaryClientProfessionalSecrecy => false
  | _ => true

def section28CommissionerMustDesignatePersonnelMemberToExamine (disclosureReceived : Bool) :
    Bool :=
  disclosureReceived

def section29CommissionerMayDeclineAfterExamination
    (examined frivolous outsideCommissionerMission : Bool) : Bool :=
  examined && (frivolous || outsideCommissionerMission)

def section29MustNotifyDiscloser (commissionerDeclinedToProceed : Bool) : Bool :=
  commissionerDeclinedToProceed

inductive AntiCorruptionDisclosureReferral where
  | associateCommissionerForAudits
  | associateCommissionerForInvestigations

def section29MustSendFileToAppropriateAssociateCommissioner
    (_referral : AntiCorruptionDisclosureReferral) (commissionerDecidedToProceed : Bool) : Bool :=
  commissionerDecidedToProceed

inductive PersonInvolvedInAntiCorruptionDisclosure where
  | discloser
  | witness
  | allegedWrongdoer
  | otherPersonInvolved

def section30CommissionerAndAssociatesMustRespectRights
    (_person : PersonInvolvedInAntiCorruptionDisclosure) : Bool :=
  true

def section31CommissionerAndAssociatesMustProtectDiscloserIdentity : Bool := true

def section31IdentityCommunicationException
    (byCommissioner toDirectorOfCriminalAndPenalProsecutions : Bool) : Bool :=
  byCommissioner && toDirectorOfCriminalAndPenalProsecutions

inductive AntiCorruptionProtectedActivity where
  | disclosure
  | cooperationInAudit
  | cooperationInInvestigation

inductive AntiCorruptionReprisalConduct where
  | takesReprisal (againstDiscloserOrCooperator : Bool)
  | threatensReprisal (toDeterDisclosureOrCooperation : Bool)

def section32ConductProhibited (_activity : AntiCorruptionProtectedActivity)
    (conduct : AntiCorruptionReprisalConduct) : Bool :=
  match conduct with
  | .takesReprisal covered | .threatensReprisal covered => covered

inductive PresumedReprisalEmploymentMeasure where
  | demotion
  | suspension
  | termination
  | transfer
  | disciplineOrOtherMeasure (adverselyAffectsEmploymentOrConditions : Bool)

def section33PresumedReprisal (personCoveredBySection32 : Bool)
    (measure : PresumedReprisalEmploymentMeasure) : Bool :=
  personCoveredBySection32 && match measure with
  | .disciplineOrOtherMeasure adverse => adverse
  | _ => true

inductive AntiCorruptionOffender where
  | naturalPerson
  | legalPerson

/-- Minimum and maximum fine in whole dollars. -/
def section34ReprisalOffenceFine (contravenesSection32 : Bool) (offender : AntiCorruptionOffender)
    (subsequentOffence : Bool) : Option (Nat × Nat) :=
  if contravenesSection32 then
    let multiplier := if subsequentOffence then 2 else 1
    match offender with
    | .naturalPerson => some (5000 * multiplier, 30000 * multiplier)
    | .legalPerson => some (15000 * multiplier, 250000 * multiplier)
  else none

inductive AntiCorruptionOffenceParticipation where
  | helpsByAct
  | helpsByOmission
  | inducesByEncouragement
  | inducesByAdvice
  | inducesByConsent
  | inducesByAuthorization
  | inducesByOrder

def section35CommitsSameOffence (_participation : AntiCorruptionOffenceParticipation)
    (helpsOrInducesCommissionOfSection34Offence : Bool) : Bool :=
  helpsOrInducesCommissionOfSection34Offence

end QuebecLaw.AntiCorruption
