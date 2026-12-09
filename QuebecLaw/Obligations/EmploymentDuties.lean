namespace QuebecLaw.Obligations

structure Article2085EmploymentFacts where
  contractExists : Bool
  employeeUndertakesWorkForLimitedTime : Bool
  employeeWorksForRemuneration : Bool
  underDirectionOrControlOfEmployer : Bool
  deriving Repr

/-- A limited undertaking to work need not have a fixed expiry date. -/
def Article2085EmploymentFacts.meetsEmploymentDefinition (facts : Article2085EmploymentFacts) :
    Bool :=
  facts.contractExists && facts.employeeUndertakesWorkForLimitedTime &&
    facts.employeeWorksForRemuneration && facts.underDirectionOrControlOfEmployer

/-- Article 2086 recognizes both forms of employment term. -/
inductive Article2086EmploymentTerm where
  | fixed
  | indeterminate
  deriving Repr, DecidableEq

structure Article2087EmployerFacts where
  allowsAgreedWorkToBePerformed : Bool
  paysFixedRemuneration : Bool
  takesWorkAppropriateMeasuresForHealthSafetyAndDignity : Bool
  deriving Repr

def Article2087EmployerFacts.meetsDuties (facts : Article2087EmployerFacts) : Bool :=
  facts.allowsAgreedWorkToBePerformed && facts.paysFixedRemuneration &&
    facts.takesWorkAppropriateMeasuresForHealthSafetyAndDignity

theorem Article2087EmployerFacts.meetsDuties_iff (facts : Article2087EmployerFacts) :
    facts.meetsDuties = true ↔ facts.allowsAgreedWorkToBePerformed = true ∧
      facts.paysFixedRemuneration = true ∧ facts.takesWorkAppropriateMeasuresForHealthSafetyAndDignity =
        true := by
  simp [meetsDuties, and_assoc]

structure Article2088EmployeeConduct where
  performsWorkWithPrudenceAndDiligence : Bool
  actsFaithfullyAndHonestly : Bool
  refrainsFromUsingConfidentialInformationObtainedThroughWork : Bool
  deriving Repr

def Article2088EmployeeConduct.meetsDutiesDuringEmployment (facts : Article2088EmployeeConduct) :
    Bool :=
  facts.performsWorkWithPrudenceAndDiligence && facts.actsFaithfullyAndHonestly &&
    facts.refrainsFromUsingConfidentialInformationObtainedThroughWork

/-- The reasonable period after employment ends is assessed against the circumstances. -/
def article2088OrdinaryDutiesContinueAfterTermination (withinReasonablePeriod : Bool) : Bool :=
  withinReasonablePeriod

/-- Confidentiality for work information about others' reputation and privacy continues without limit. -/
def article2088PostEmploymentUseProhibited (confidentialInformationObtainedThroughWork
    withinReasonablePeriodAfterTermination concernsOthersReputationAndPrivacy : Bool) :
    Bool :=
  confidentialInformationObtainedThroughWork &&
    (withinReasonablePeriodAfterTermination || concernsOthersReputationAndPrivacy)

structure Article2089NoncompetitionFacts where
  inWriting : Bool
  inExpressTerms : Bool
  protectsLegitimateEmployerInterests : Bool
  timeLimitConfinedToWhatIsNecessary : Bool
  placeLimitConfinedToWhatIsNecessary : Bool
  workTypeLimitConfinedToWhatIsNecessary : Bool
  deriving Repr

/-- The post-employment competition or participation restriction is classified by the caller. -/
def Article2089NoncompetitionFacts.meetsRequirements (facts : Article2089NoncompetitionFacts) :
    Bool :=
  facts.inWriting && facts.inExpressTerms && facts.protectsLegitimateEmployerInterests &&
    facts.timeLimitConfinedToWhatIsNecessary && facts.placeLimitConfinedToWhatIsNecessary &&
    facts.workTypeLimitConfinedToWhatIsNecessary

def Article2089NoncompetitionFacts.validityEstablished
    (facts : Article2089NoncompetitionFacts) (employerProvedValidity : Bool) : Bool :=
  facts.meetsRequirements && employerProvedValidity

/-- The count is the legally assessed continuation of work after the fixed term expires. -/
def article2090TacitRenewal (term : Article2086EmploymentTerm)
    (daysWorkedAfterExpiry : Nat) (employerObjectedDuringQualifyingContinuation : Bool) :
    Option Article2086EmploymentTerm :=
  if term == .fixed && decide (5 ≤ daysWorkedAfterExpiry) &&
      !employerObjectedDuringQualifyingContinuation then
    some .indeterminate
  else none

theorem article2090_renewsIndeterminately_iff (term : Article2086EmploymentTerm)
    (days : Nat) (objected : Bool) :
    article2090TacitRenewal term days objected = some .indeterminate ↔
      term = .fixed ∧ 5 ≤ days ∧ objected = false := by
  cases term <;> cases objected <;> simp [article2090TacitRenewal]

inductive Article2091NoticeAssessment where
  | compliesWithNoticeRule
  | noticeMissingOrInsufficient
  | outsideIndeterminateTermRule
  deriving Repr, DecidableEq

/--
Either party may terminate an indeterminate-term contract by notice.
Reasonableness takes into account the nature, circumstances and duration of the work.
-/
def article2091NoticeAssessment (term : Article2086EmploymentTerm)
    (noticeGivenToOtherParty reasonableNotice : Bool) : Article2091NoticeAssessment :=
  match term with
  | .fixed => .outsideIndeterminateTermRule
  | .indeterminate =>
    if noticeGivenToOtherParty && reasonableNotice then .compliesWithNoticeRule
    else .noticeMissingOrInsufficient

/-- The protected right concerns proven injury arising from either classified ground. -/
def article2092IndemnityRightNonRenounceable (employeeSufferedResultingInjury insufficientNotice
    abusiveMannerOfResiliation : Bool) : Bool :=
  employeeSufferedResultingInjury && (insufficientNotice || abusiveMannerOfResiliation)

theorem article2092_indemnityRightNonRenounceable_iff (injury insufficient abusive : Bool) :
    article2092IndemnityRightNonRenounceable injury insufficient abusive = true ↔
      injury = true ∧ (insufficient = true ∨ abusive = true) := by
  simp [article2092IndemnityRightNonRenounceable]

end QuebecLaw.Obligations
