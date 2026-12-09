namespace QuebecLaw.Obligations

inductive Article2093DeathEvent where
  | employeeDied
  | employerDied (circumstancesEntailTermination : Bool)
  deriving Repr, DecidableEq

/-- The employer's death is assessed in context; the employee's death ends the contract. -/
def Article2093DeathEvent.terminatesEmploymentContract (event : Article2093DeathEvent) :
    Bool :=
  match event with
  | .employeeDied => true
  | .employerDied circumstancesEntailTermination => circumstancesEntailTermination

/-- Either party can resiliate unilaterally without prior notice for a serious reason. -/
def article2094AllowsResiliationWithoutPriorNotice (actingPartyToContract seriousReason :
    Bool) : Bool :=
  actingPartyToContract && seriousReason

/-- An art. 2095 bar does not resolve enforceability of a non-compete under other rules. -/
def article2095BarsEmployerInvokingNonCompete (employerResiliatedWithoutSeriousReason
    employerGaveEmployeeSeriousReasonToResiliate : Bool) : Bool :=
  employerResiliatedWithoutSeriousReason || employerGaveEmployeeSeriousReasonToResiliate

def article2096EmploymentCertificateRequired (employmentContractTerminated employeeRequested :
    Bool) : Bool :=
  employmentContractTerminated && employeeRequested

structure Article2096EmploymentCertificateFacts where
  statesNatureOfEmployment : Bool
  statesDurationOfEmployment : Bool
  identifiesBothParties : Bool
  statesOtherInformation : Bool
  deriving Repr

def Article2096EmploymentCertificateFacts.complies
    (facts : Article2096EmploymentCertificateFacts) : Bool :=
  facts.statesNatureOfEmployment && facts.statesDurationOfEmployment &&
    facts.identifiesBothParties && !facts.statesOtherInformation

inductive Article2097EnterpriseEvent where
  | alienation
  | changeInLegalStructure
  | other
  deriving Repr, DecidableEq

inductive Article2097Effect where
  | doesNotTerminateAndBindsSuccessor
  | noConclusionUnderArticle2097
  deriving Repr, DecidableEq

def Article2097EnterpriseEvent.effect (event : Article2097EnterpriseEvent) : Article2097Effect :=
  match event with
  | .alienation | .changeInLegalStructure => .doesNotTerminateAndBindsSuccessor
  | .other => .noConclusionUnderArticle2097

end QuebecLaw.Obligations
