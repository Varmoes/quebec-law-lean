namespace QuebecLaw.CourtsOfJustice.PresidingJusticePowers

/-- The 21 listed principal powers, in the order of Schedule V point 1. -/
inductive PrincipalPower where
  | federalJusticePower
  | consentCommittal
  | summaryGuiltyPleaDisposition
  | indictablePleaOnly
  | penalProceedingAuthorization
  | penalProceedingTrial
  | penalAppearanceAndRemand
  | remotePenalAppearance
  | arrestWarrant
  | quebecInvestigativeAuthorization
  | youthProtectionAuthorization
  | seizedPropertyDisposition
  | specifiedTwoJusticeAuthority
  | mentalConditionAssessment
  | youthTemporaryDetention
  | penalWitnessWarrant
  | penalWitnessReleaseDetentionOrCosts
  | increasedPenalSecurity
  | penalSecurityReview
  | penalCertificatesAndSummons
  | intimateImagesOrder

/-- All point 1 powers are exercisable concurrently with Court of Québec judges.
The applicable source legislation still determines whether a matter qualifies. -/
def concurrentPrincipalPowerAvailable
    (_ : PrincipalPower) (presidingJustice authorizedUnderApplicableLaw : Prop) : Prop :=
  presidingJustice ∧ authorizedUnderApplicableLaw

inductive CoveredSummaryStatute where
  | criminalCode | controlledDrugsAndSubstancesAct | foodAndDrugsAct | cannabisAct

/-- Point 1, first item. Preliminary-inquiry evidence and section 548 rulings
are excluded, as are the specified contested Part XXVII trial powers. -/
def federalJusticePowerAvailable (federalStatuteConfers preliminaryInquiryEvidence
    section548DischargeOrCommittal coveredPartXXVIITrialOrEvidenceOnNotGuiltyPlea : Prop) :
    Prop :=
  federalStatuteConfers ∧ ¬ preliminaryInquiryEvidence ∧ ¬ section548DischargeOrCommittal ∧
    ¬ coveredPartXXVIITrialOrEvidenceOnNotGuiltyPlea

/-- Point 1, second item. Section 549 committal is a separate power with both consents
and the statutory no-evidence condition. -/
def consentCommittalAvailable (accusedConsents prosecutorConsents noEvidenceTakenOrRecorded
    hasCriminalJurisdiction : Prop) : Prop :=
  accusedConsents ∧ prosecutorConsents ∧ noEvidenceTakenOrRecorded ∧ hasCriminalJurisdiction

/-- Point 1, third item. A guilty plea and Part XXVII proceeding in one of the
four listed federal Acts support the section 801(2) disposition. -/
def summaryGuiltyPleaDispositionAvailable (_ : CoveredSummaryStatute)
    (underPartXXVII guiltyPlea : Prop) : Prop :=
  underPartXXVII ∧ guiltyPlea

/-- Point 1, fourth item. The section 669.1 authority is limited to taking a plea. -/
def indictablePleaOnlyPowerAvailable (indictableOffenceUnderProvincialCourtJudge
    solelyTakesPlea evidenceHearingStarted : Prop) : Prop :=
  indictableOffenceUnderProvincialCourtJudge ∧ solelyTakesPlea ∧ ¬ evidenceHearingStarted

/-- Point 1, sixth item. Penal trials can concern Québec offences or federal offences
to which the Code of Penal Procedure applies. -/
def penalTrialAvailable (quebecStatutoryOffence federalOffenceUnderQuebecPenalProcedure : Prop) :
    Prop :=
  quebecStatutoryOffence ∨ federalOffenceUnderQuebecPenalProcedure

/-- Point 1, tenth item. Québec investigative authorizations must be assigned
to a justice of the peace or judge of the Court of Québec under Québec law. -/
def quebecInvestigativeAuthorityAvailable (authorityUnderQuebecLaw
    assignedToJusticeOfPeaceOrCourtOfQuebecJudge : Prop) : Prop :=
  authorityUnderQuebecLaw ∧ assignedToJusticeOfPeaceOrCourtOfQuebecJudge

/-- Point 1, eleventh item. Scope of the Youth Protection Act authorization. -/
def youthProtectionAuthorizationAvailable (sections35_2Or35_3ConditionsMet
    situationReportedToDirector securityOrDevelopmentInPossibleDanger : Prop) : Prop :=
  sections35_2Or35_3ConditionsMet ∧
    (situationReportedToDirector ∨ securityOrDevelopmentInPossibleDanger)

/-- Point 1, thirteenth item. The specified two-justice authorizations and reference. -/
inductive SpecifiedTwoJusticeAuthority where
  | criminalCode487_01
  | criminalCode487_05
  | firearmsAct74

/-- Point 2. Incidental and complementary powers are subject to schedule exclusions. -/
def incidentalPowerAvailable (connectedToListedPrincipalPower excludedBySchedule : Prop) :
    Prop :=
  connectedToListedPrincipalPower ∧ ¬ excludedBySchedule

/-- Point 3. Suppletory authority covers administrative justices' conferred powers. -/
def suppletoryPowerAvailable (conferredOnAdministrativeJustice : Prop) : Prop :=
  conferredOnAdministrativeJustice

end QuebecLaw.CourtsOfJustice.PresidingJusticePowers
