namespace QuebecLaw.HighwaySafety.SwissAndAustrianLicenceExchange

inductive Agreement where
  | swiss
  | austrian
  deriving DecidableEq

/-- Publisher dates in the archive. The Swiss agreement's diplomatic commencement
must be verified separately under its schedule, clause 3.7. -/
def publisherDate : Agreement → Nat
  | .swiss => 20120901
  | .austrian => 20130601

/-- C-24.2, r. 15.1, s. 1. The date specified for effect in Québec. -/
def austrianOrderEffectDate : Nat := 20130601

/-- Schedule clause 3.8 in both instruments. The input is elapsed days from
sending an effective written notice, whose validity must be established separately. -/
def endsByNotice (validWrittenNoticeSent : Prop) (elapsedDays : Nat) : Prop :=
  validWrittenNoticeSent ∧ 90 ≤ elapsedDays

structure ApplicationContext where
  applicableArchivedVersionVerified : Prop
  internalFormalitiesAndAgreedDateSatisfied : Prop
  terminationEffective : Prop

def applies (context : ApplicationContext) : Prop :=
  context.applicableArchivedVersionVerified ∧
    context.internalFormalitiesAndAgreedDateSatisfied ∧ ¬ context.terminationEffective

/-- C-24.2, r. 15, ss. 1–2, and r. 15.1, s. 2. -/
def codeAppliesUnderAgreement
    (context : ApplicationContext) (issuedByAgreementPartner : Prop) : Prop :=
  applies context ∧ issuedByAgreementPartner

/-- Schedule clause 1.1. Licence validity as at exchange. -/
def licenceValid (expired revoked suspended cancelled restrictedAgainstIntendedUse : Prop) :
    Prop :=
  ¬ expired ∧ ¬ revoked ∧ ¬ suspended ∧ ¬ cancelled ∧ ¬ restrictedAgainstIntendedUse

inductive QuebecClass where
  | class5
  | probationary5
  | class6A
  | class6B
  | class6C

inductive PartnerCategory where
  | categoryB
  | categoryA
  | categoryA1
  deriving DecidableEq

/-- Schedule clause 2.1. Class mappings for a Québec licence presented abroad. -/
def outboundClass : Agreement → QuebecClass → Option PartnerCategory
  | _, .class5 | _, .probationary5 => some .categoryB
  | .swiss, .class6A | .swiss, .class6B => some .categoryA
  | .swiss, .class6C => some .categoryA1
  | .austrian, _ => none

/-- Schedule clause 2.1. Distinct examination-document requirements. -/
def outboundSpecialRequirement
    (agreement : Agreement) (ageYears : Nat) (eyeTestCompleted austrianHealthForm : Prop) : Prop :=
  match agreement with
  | .swiss => eyeTestCompleted
  | .austrian => 18 ≤ ageYears ∧ austrianHealthForm

/-- Schedule clause 2.1. Date, documentation and fee inputs require verified facts. -/
def qualifiesForOutboundExchange
    (context : ApplicationContext) (agreement : Agreement) (source : QuebecClass)
    (destination : PartnerCategory) (ageYears : Nat)
    (withinTwelveMonths valid identityDocuments feesPaid eyeTestCompleted austrianHealthForm :
      Prop) : Prop :=
  applies context ∧ outboundClass agreement source = some destination ∧
    withinTwelveMonths ∧ valid ∧ identityDocuments ∧ feesPaid ∧
    outboundSpecialRequirement agreement ageYears eyeTestCompleted austrianHealthForm

/-- Schedule clause 2.2. The agreement specifies when a probationary licence is issued. -/
def requiresProbationaryClass5 (ageYears experienceMonths : Nat) : Prop :=
  ageYears < 25 ∧ experienceMonths < 24

/-- Schedule clause 2.2. Both agreements recognize a valid incoming Category B licence. -/
def qualifiesForQuebecExchange
    (context : ApplicationContext) (source : PartnerCategory)
    (withinTwelveMonths valid identityDocuments feesPaid bodilyInjuryContributionPaid : Prop) :
    Prop :=
  applies context ∧ source = .categoryB ∧ withinTwelveMonths ∧ valid ∧ identityDocuments ∧
    feesPaid ∧ bodilyInjuryContributionPaid

/-- Schedule clauses 2.3–2.7. Shared duties for an exchange under either agreement. -/
def exchangeProcessingComplies
    (equivalentConditionsTranscribed specimenProvided identityAndValidityVerified
     recognizedRecordedExperience originalReturned : Prop) : Prop :=
  equivalentConditionsTranscribed ∧ specimenProvided ∧ identityAndValidityVerified ∧
    recognizedRecordedExperience ∧ originalReturned

/-- Schedule clause 3.1. Both instruments require communicating model changes.
The Austrian instrument also addresses changes and additional requirements for its health form. -/
def changeCommunicationComplies
    (agreement : Agreement) (licenceModelChanged modelNoticeSent healthFormOrRequirementChanged
     healthFormNoticeSent : Prop) : Prop :=
  (licenceModelChanged → modelNoticeSent) ∧
    (agreement = .austrian → healthFormOrRequirementChanged → healthFormNoticeSent)

inductive DeliveryMethod where
  | inPerson
  | courier
  | prepaidRegisteredMail
  | fax

/-- Schedule clause 3.6. Deemed delivery requires the written communication to be
addressed under the applicable notice arrangement and actually delivered or sent. -/
def communicationDeemedSent (_method : DeliveryMethod)
    (written correctAddress deliveredOrSent : Prop) : Prop :=
  written ∧ correctAddress ∧ deliveredOrSent

end QuebecLaw.HighwaySafety.SwissAndAustrianLicenceExchange
