namespace QuebecLaw.ConsumerProtection.RegulationAndTransition

inductive PresidentDecisionKind where
  | permitRefusalSuspensionOrCancellation
  | provisionalAdministratorAppointment
  | monetaryAdministrativePenalty
  | presidentOrder
  | other
  deriving DecidableEq

/-- Section 339. The challenger must qualify in the specific category of contested decision. -/
def tribunalContestationAvailable (kind : PresidentDecisionKind)
    (personAffectedInStatutoryCapacity : Prop) (daysFromNotification : Nat) : Prop :=
  kind ≠ .other ∧ personAffectedInStatutoryCapacity ∧ daysFromNotification ≤ 30

inductive TribunalDisposition where
  | confirm | quash | other
  deriving DecidableEq

/-- Section 339, second paragraph. This restriction applies only to the penalty branch. -/
def notBarredByPenaltyDecisionRestriction (kind : PresidentDecisionKind)
    (disposition : TribunalDisposition) : Prop :=
  kind ≠ .monetaryAdministrativePenalty ∨ disposition = .confirm ∨ disposition = .quash

/-- Section 340. Consideration of consumer interests is required when exercising the stay power. -/
def stayConsiderationDutyMet (tribunalExercisingSuspensionPower
    particularConsiderationToConsumers : Prop) : Prop :=
  tribunalExercisingSuspensionPower → particularConsiderationToConsumers

/-- Section 340.1. Interest days are calculated on a normalized timeline after an actual
contestation of the qualifying notice. -/
def contestedNoticeInterestPeriod (qualifiesUnder276_6 : Bool)
    (contestationDay decisionDay : Nat) : Option Nat :=
  if qualifiesUnder276_6 && contestationDay ≤ decisionDay
  then some (decisionDay - contestationDay)
  else none

/-- Section 341. The Tribunal cannot substitute its public-interest assessment for the
president's prior public-interest assessment under the listed sections. -/
def publicInterestSubstitutionProhibited (presidentMadePriorAssessment
    under325_329Or335 tribunalWouldSubstituteAssessment : Prop) : Prop :=
  presidentMadePriorAssessment ∧ under325_329Or335 ∧ tribunalWouldSubstituteAssessment

/-- Section 350. Paragraphs with operative text and no explicit delayed marker in the
archive. An actual exercise of authority requires the particular paragraph's prerequisites. -/
def section350OrdinaryParagraphs : List String :=
  ["a", "b", "c", "c.2", "c.3", "c.4",
   "d", "d.1", "d.2", "d.3", "d.4", "d.5", "d.6", "d.7", "d.8", "d.9", "d.10",
   "d.11", "d.11.1", "d.12", "e", "f", "f.1",
   "g", "g.1", "g.2", "g.3", "g.4", "g.4.1", "g.5", "g.6", "g.7", "g.8", "g.10", "g.11",
   "h", "i", "j", "k", "l", "l.1", "l.2", "n", "o", "p", "q", "r", "t", "u", "v", "w", "x",
   "y", "z", "z.1", "z.2", "z.3", "z.4", "z.5", "z.6", "z.6.1", "z.7", "z.8"]

/-- Section 350 paragraphs c.1, g.9 and g.12 are marked as awaiting commencement.
Verification is paragraph-specific. Repealed paragraphs m and s are absent. -/
def section350ParagraphAvailable (paragraph : String)
    (paragraphCommencementVerified : Bool) : Bool :=
  section350OrdinaryParagraphs.contains paragraph ||
    (paragraphCommencementVerified && ["c.1", "g.9", "g.12"].contains paragraph)

/-- Section 351. Prior Gazette notice must reproduce the proposed text and precede adoption. -/
def draftRegulationAdoptionRequirementsMet (gazetteNoticeIncludesDraft : Prop)
    (priorNoticeDays : Nat) : Prop :=
  gazetteNoticeIncludesDraft ∧ 30 ≤ priorNoticeDays

/-- The published notice date for an unamended regulation or final text publication date for
an amended regulation is provided by the caller. A stated later date delays commencement. -/
def regulationCommencement (requiredGazettePublicationDay : Nat)
    (statedLaterDay : Option Nat) : Nat :=
  max requiredGazettePublicationDay (statedLaterDay.getD requiredGazettePublicationDay)

inductive ResponsibleMinister where
  | generalAdministeringMinister | finance
  deriving DecidableEq

/-- Section 352. The Finance exception is confined to sections 318.5 and 318.6. -/
def responsibleMinister : String → ResponsibleMinister
  | "318.5" | "318.6" => .finance
  | _ => .generalAdministeringMinister

/-- Section 354. A classified reference to former P-40 redirects to P-40.1 or
its equivalent provision. Equivalence is verified separately. -/
def referenceRedirectsToPresentAct (inCoveredInstrument referenceToFormerP40 : Prop) :
    Prop :=
  inCoveredInstrument ∧ referenceToFormerP40

end QuebecLaw.ConsumerProtection.RegulationAndTransition
