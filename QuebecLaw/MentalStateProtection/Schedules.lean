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

end QuebecLaw.MentalStateProtection
