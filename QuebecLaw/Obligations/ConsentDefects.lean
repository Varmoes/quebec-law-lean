namespace QuebecLaw.Obligations

/-- Classified fraudulent conduct can include silence or concealment. -/
inductive FraudConduct where
  | affirmativeConduct
  | silence
  | concealment
  deriving Repr, DecidableEq

structure Article1401FraudFacts where
  fraudulentConduct : Option FraudConduct
  otherPartyCommittedOrKnewOfFraud : Bool
  fraudInducedError : Bool
  withoutErrorWouldNotContractOrWouldUseDifferentTerms : Bool
  deriving Repr

def Article1401FraudFacts.vitiatesConsent (facts : Article1401FraudFacts) : Bool :=
  facts.fraudulentConduct.isSome && facts.otherPartyCommittedOrKnewOfFraud &&
    facts.fraudInducedError && facts.withoutErrorWouldNotContractOrWouldUseDifferentTerms

theorem Article1401FraudFacts.vitiatesConsent_iff (facts : Article1401FraudFacts) :
    facts.vitiatesConsent = true ↔
      facts.fraudulentConduct.isSome = true ∧ facts.otherPartyCommittedOrKnewOfFraud = true ∧
        facts.fraudInducedError = true ∧ facts.withoutErrorWouldNotContractOrWouldUseDifferentTerms = true := by
  simp [vitiatesConsent, and_assoc]

structure Article1402FearFacts where
  seriousApprehendedInjuryToPersonOrProperty : Bool
  violenceOrThreatInducedFear : Bool
  otherPartyUsedOrKnewOfViolenceOrThreat : Bool
  deriving Repr

/-- The assessed harm may concern either contracting party or someone else. -/
def Article1402FearFacts.vitiatesConsent (facts : Article1402FearFacts) : Bool :=
  facts.seriousApprehendedInjuryToPersonOrProperty && facts.violenceOrThreatInducedFear &&
    facts.otherPartyUsedOrKnewOfViolenceOrThreat

inductive FearFromExerciseOfRightOrPower where
  | abusiveExercise
  | threatOfAbusiveExercise
  | other
  deriving Repr, DecidableEq

/-- Classifies the cause of actual fear under art. 1403. -/
def article1403FearVitiatesConsent (cause : FearFromExerciseOfRightOrPower) : Bool :=
  match cause with
  | .abusiveExercise | .threatOfAbusiveExercise => true
  | .other => false

/-- The conditions under which art. 1404 protects a good-faith contract of relief from fear. -/
def article1404GoodFaithProtection (contractAimsToRelieveFearOfSeriousInjury
    otherPartyKnewOfNecessity otherPartyActedInGoodFaith : Bool) : Bool :=
  contractAimsToRelieveFearOfSeriousInjury && otherPartyKnewOfNecessity &&
    otherPartyActedInGoodFaith

inductive LesionPartyStatus where
  | minor
  | adultUnderTutorship
  | adultUnderProtectionMandate
  | other
  deriving Repr, DecidableEq

def LesionPartyStatus.isProtected (status : LesionPartyStatus) : Bool :=
  match status with
  | .minor | .adultUnderTutorship | .adultUnderProtectionMandate => true
  | .other => false

/-- Whether lesion can vitiate this party's consent under art. 1405. -/
def article1405LesionMayVitiateConsent (status : LesionPartyStatus)
    (caseExpresslyProvidedByLaw : Bool) : Bool :=
  status.isProtected || caseExpresslyProvidedByLaw

inductive ExploitationAssessment where
  | provedToHaveCausedDisproportion
  | evidenceUnresolved
  | presumptionRebutted
  deriving Repr, DecidableEq

inductive Article1406LesionAssessment where
  | established
  | exploitationPresumed
  | notEstablished
  deriving Repr, DecidableEq

structure Article1406LesionFacts where
  status : LesionPartyStatus
  seriousDisproportionBetweenPrestations : Bool
  exploitation : ExploitationAssessment
  obligationExcessiveInContext : Bool
  deriving Repr

/--
The contextual excessiveness input reflects the person's patrimonial
situation, advantages gained, and circumstances as a whole.
-/
def Article1406LesionFacts.assess (facts : Article1406LesionFacts) :
    Article1406LesionAssessment :=
  if facts.status.isProtected && facts.obligationExcessiveInContext then .established
  else if facts.seriousDisproportionBetweenPrestations then
    match facts.exploitation with
    | .provedToHaveCausedDisproportion => .established
    | .evidenceUnresolved => .exploitationPresumed
    | .presumptionRebutted => .notEstablished
  else .notEstablished

inductive VitiatedConsentGround where
  | fraudInducedError
  | fear
  | lesion
  | other
  deriving Repr, DecidableEq

inductive Article1407Remedy where
  | annulment
  | annulmentAndDamages
  | maintainContractAndReduceObligationByRecoverableDamages
  deriving Repr, DecidableEq

/-- The ground is already established and damages must otherwise be justified. -/
def article1407PermitsRemedy (ground : VitiatedConsentGround) (remedy : Article1407Remedy) :
    Bool :=
  match ground, remedy with
  | _, .annulment => true
  | .other, _ => false
  | _, _ => true

theorem article1407_annulmentAvailableForVitiatedConsent (ground : VitiatedConsentGround) :
    article1407PermitsRemedy ground .annulment = true := by
  cases ground <;> rfl

end QuebecLaw.Obligations
