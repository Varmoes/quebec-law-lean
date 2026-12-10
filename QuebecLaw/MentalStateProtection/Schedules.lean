namespace QuebecLaw.MentalStateProtection

def exceptedSections : List Nat := [28, 29, 30, 31, 32, 33, 61]

def scheduleRepealsSection
    (revisedChapterInForce sectionInHistoricalText : Prop)
    (sectionNumber : Nat) : Prop :=
  revisedChapterInForce ∧ sectionInHistoricalText ∧ sectionNumber ∉ exceptedSections

/-- Schedule information document. Time comparisons are supplied by the calendar rules. -/
def reportTimingSatisfied
    (firstReportWithin21Days continuingReportsAtLeastEveryThreeMonths : Prop) : Prop :=
  firstReportWithin21Days ∧ continuingReportsAtLeastEveryThreeMonths

/-- The notice prohibits restrictions on listed protected recipients. -/
inductive ProtectedContact
  | representative | consentDecisionMaker | advocate | publicCurator | administrativeTribunal
  deriving DecidableEq

def contactMayBeRestricted (protectedRecipient : Option ProtectedContact)
    (inPersonsInterest temporary writtenWithReasons : Prop) : Prop :=
  protectedRecipient = none ∧ inPersonsInterest ∧ temporary ∧ writtenWithReasons

def transferConditionsSatisfied (physicianFindsNoSeriousImmediateRisk receivingInstitutionAble : Prop) :
    Prop :=
  physicianFindsNoSeriousImmediateRisk ∧ receivingInstitutionAble

/-- Information document, para. 3. The institution and physician must respect
refusal of other care, subject to the stated judicial and care exceptions. -/
def refusalMustBeRespected
    (refused recurringRequiredExamination courtOrdered emergencyCare personalHygiene : Prop) :
    Prop :=
  refused ∧ ¬ recurringRequiredExamination ∧ ¬ courtOrdered ∧
    ¬ emergencyCare ∧ ¬ personalHygiene

/-- Information document, para. 5(c). The Tribunal may still hear a late filing
when the applicant gives reasons and the Tribunal exercises its discretion. -/
def tribunalFilingMayBeHeard
    (filedWithin60Days reasonsForDelay tribunalAgreesToHear : Prop) : Prop :=
  filedWithin60Days ∨ (reasonsForDelay ∧ tribunalAgreesToHear)

/-- Information document, para. 6. Each ground is independently sufficient. -/
def releaseRequired
    (physicianCertificate reportDeadlineExpiredWithoutReport judgmentPeriodExpired
      tribunalOrderedRelease courtOrderedRelease : Prop) : Prop :=
  physicianCertificate ∨ reportDeadlineExpiredWithoutReport ∨ judgmentPeriodExpired ∨
    tribunalOrderedRelease ∨ courtOrderedRelease

end QuebecLaw.MentalStateProtection
