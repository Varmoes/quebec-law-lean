namespace QuebecLaw.CreditAssessment.InitialDesignations

inductive DesignationDecision where
  | pdg0005
  | pdg0006
  deriving DecidableEq

inductive NoticeResponse where
  | observationsSubmitted
  | confirmedNoObservations
  deriving DecidableEq

/-- Dates and local times are recorded as YYYYMMDD and HHMM in the publication. -/
structure BulletinRecord where
  decisionNumber : String
  legalNameInBulletin : String
  response : NoticeResponse
  firstPrintedPage : Nat
  lastPrintedPage : Nat

def bulletinRecord : DesignationDecision → BulletinRecord
  | .pdg0005 => ⟨"2021-PDG-0005", "Trans Union du Canada, inc.", .observationsSubmitted, 660, 661⟩
  | .pdg0006 => ⟨"2021-PDG-0006", "Équifax Canada Co.", .confirmedNoObservations, 661, 662⟩

def statutoryAuthoritySection : Nat := 3
def priorNoticeDate : Nat := 20210122
def observationDaysAllowed : Nat := 10
def decisionDate : Nat := 20210202
def decisionTime : Nat := 830
def bulletinPublicationDate : Nat := 20210204

/-- Each operative order takes effect immediately at the recorded decision time. -/
def initialEffectReached (date time : Nat) : Prop :=
  decisionDate < date ∨ (date = decisionDate ∧ decisionTime ≤ time)

/-- Each historical designation is keyed to the legal name printed in that decision. -/
def originalDesignationRecorded (decision : DesignationDecision) (legalName : String) : Prop :=
  (bulletinRecord decision).legalNameInBulletin = legalName

/-- For these original designations, status at a later time requires separate verification. -/
def operativeAtTimeVerified (decision : DesignationDecision) (legalName : String)
    (date time : Nat) (continuingStatusIndependentlyVerified : Prop) : Prop :=
  originalDesignationRecorded decision legalName ∧ initialEffectReached date time ∧
    continuingStatusIndependentlyVerified

end QuebecLaw.CreditAssessment.InitialDesignations
