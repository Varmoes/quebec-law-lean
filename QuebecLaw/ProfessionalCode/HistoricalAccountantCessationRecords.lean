namespace QuebecLaw.ProfessionalCode.HistoricalAccountantCessationRecords

/-- Sections 1.01–1.02 identify the historic order, roles, records and
applicable Interpretation Act. -/
def orderName : String := "Ordre professionnel des comptables généraux accrédités du Québec"
def interpretationActChapter : String := "I-16"

inductive ReceivingRole where
  | transferee
  | provisionalCustodian
  | secretary
  deriving DecidableEq, Repr

inductive Cessation where
  | permanent | temporary
  deriving DecidableEq, Repr

def memberReceivingRole : Cessation → ReceivingRole
  | .permanent => .transferee
  | .temporary => .provisionalCustodian

/-- Section 1.03 allows technical means of keeping regulatory records. -/
def technicalStoragePermitted (satisfiesRecordkeepingRequirements : Prop) : Prop :=
  satisfiesRecordkeepingRequirements

/-- Section 1.04. Collective partnership cessation restores coverage. -/
def appliesToRecords (historicalVersionVerified employerOrPartnershipRecords
    allAccountantPartnersCease : Prop) : Prop :=
  historicalVersionVerified ∧ (¬ employerOrPartnershipRecords ∨ allAccountantPartnersCease)

/-- Section 1.05. The French text expressly covers both transfers and
provisional custody agreements. -/
def custodyAgreementConforms (written sentToSecretary : Prop) : Prop :=
  written ∧ sentToSecretary

/-- Sections 2.01 and 3.01. Section-specific exceptions such as striking
off and death are determined separately. -/
def plannedCessationNoticeConforms (kind : Cessation) (daysBefore : Nat)
    (registeredOrCertified statesCessationDate foundReceiver receiverContactGiven
      resumptionDateGiven noReceiverAndSecretaryCustodyAnnounced : Prop) : Prop :=
  15 ≤ daysBefore ∧ registeredOrCertified ∧ statesCessationDate ∧
    (foundReceiver → receiverContactGiven ∧ (kind = .temporary → resumptionDateGiven)) ∧
    (¬ foundReceiver → noReceiverAndSecretaryCustodyAnnounced)

/-- Sections 2.02 and 3.02. The time origin is the final decision for
permanent striking off, and the applicable appeal deadline or final
decision for temporary striking off. -/
def strikingOffDeadline : Cessation → Nat
  | .permanent => 60
  | .temporary => 15

def custodyAfterStrikingOffDeadline (kind : Cessation) (daysAfterTrigger : Nat)
    (receiverFoundWithinPeriod : Bool) : Option ReceivingRole :=
  if receiverFoundWithinPeriod then some (memberReceivingRole kind)
  else if strikingOffDeadline kind ≤ daysAfterTrigger then some .secretary
  else none

/-- Section 2.03. Upon notice of death the secretary sees that successors
seek a transferee as soon as possible. -/
def deathResponseConforms (secretaryNotified promptlyEnsuresSuccessorsFindTransferee : Prop) :
    Prop :=
  secretaryNotified → promptlyEnsuresSuccessorsFindTransferee

/-- Section 2.04. Written client notice and regional newspaper notice
are cumulative duties. -/
def possessionNoticeConforms (daysFromPossession publicationCount publicationInterval : Nat)
    (writtenClientNoticeComplete frenchDaily englishDailyApplicable englishDaily
      advertisementComplete isTransferee transfereeSentCopy : Prop) : Prop :=
  daysFromPossession ≤ 30 ∧ writtenClientNoticeComplete ∧ publicationCount = 2 ∧
    publicationInterval = 10 ∧ frenchDaily ∧ (englishDailyApplicable → englishDaily) ∧
    advertisementComplete ∧ (isTransferee → transfereeSentCopy)

/-- Sections 2.05–2.08. Selected protections for access, transfer,
preservation and retention. -/
def documentAccessConforms (accessToOwnDocuments copiesAvailable requesterBearsCopyFees : Prop) :
    Prop :=
  accessToOwnDocuments ∧ copiesAvailable ∧ requesterBearsCopyFees

def secretaryMayTransfer (holdsRecords consultedFormerMember : Prop) : Prop :=
  holdsRecords ∧ consultedFormerMember

def safeguardingConforms (holdsRecords necessaryMeasuresTaken : Prop) : Prop :=
  holdsRecords → necessaryMeasuresTaken

def secretaryRetentionConforms (yearsRetained : Nat) (lawfulTransfer : Prop) : Prop :=
  lawfulTransfer ∨ 5 ≤ yearsRetained

/-- Section 3.03 imposes proactive client and file duties on the custodian. -/
def provisionalCustodyConforms (clientsInformed recordsUpdated preservationMeasuresTaken :
    Prop) : Prop :=
  clientsInformed ∧ recordsUpdated ∧ preservationMeasuresTaken

/-- Section 3.04 carries forward the notice rule except for temporary
striking off lasting less than six months. -/
def temporaryNoticeRequired (temporaryStrikingOff : Bool) (months : Nat) : Bool :=
  !(temporaryStrikingOff && decide (months < 6))

/-- Section 3.05 carries over the protections of sections 2.05–2.07
with necessary modifications. -/
def adaptedProtectionSections : List String := ["2.05", "2.06", "2.07"]

/-- Sections 3.06–3.07 govern return and conversion to permanent cessation. -/
def returnConforms (temporaryPeriodEnded immediateReturn : Prop) : Prop :=
  temporaryPeriodEnded → immediateReturn

def permanentRulesRequired (memberNoLongerIntendsToResume : Prop) : Prop :=
  memberNoLongerIntendsToResume

end QuebecLaw.ProfessionalCode.HistoricalAccountantCessationRecords
