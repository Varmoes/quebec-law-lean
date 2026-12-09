namespace QuebecLaw.Obligations

def article2168AdultTutorshipRulesApply (scopeUnclear : Bool) : Bool :=
  scopeUnclear

/-- When the interpretation triggers a required notice, consent or authorization,
it is obtained from the Public Curator or the court as applicable. -/
def article2168RequiresCuratorOrCourt (scopeUnclear propertyAdministrationRequirement : Bool) :
    Bool :=
  article2168AdultTutorshipRulesApply scopeUnclear && propertyAdministrationRequirement

def article2169ComplementaryTutorshipPossible (personCareIncomplete propertyCareIncomplete :
    Bool) : Bool :=
  personCareIncomplete || propertyCareIncomplete

inductive ComplementaryTutorshipReportingDirection where
  | mandataryToTutorToPerson
  | tutorToPropertyToMandatary
  deriving Repr, DecidableEq

/-- The selected direction carries reports on request and at least annually,
with an account at the end of the mandate. -/
def article2169ReportingDirection (complementaryTutorship mandataryProtectsPerson : Bool) :
    Option ComplementaryTutorshipReportingDirection :=
  if !complementaryTutorship then none
  else if mandataryProtectsPerson then some .tutorToPropertyToMandatary
  else some .mandataryToTutorToPerson

inductive ProtectionMandateActTiming where
  | beforeHomologation (incapacityNotoriousOrKnownToOtherPartyAtAct : Bool)
  | afterHomologation (mandatorActedAlone incompatible causedInjury : Bool)
  deriving Repr, DecidableEq

/-- Eligibility for annulment or reduction under the two branches of article 2170. -/
def article2170RemedyGround : ProtectionMandateActTiming → Bool
  | .beforeHomologation notoriousOrKnown => notoriousOrKnown
  | .afterHomologation alone incompatible injury => alone && incompatible && injury

inductive ProtectionMandatorObligation where
  | advancesExpensesOrRemuneration
  | expenseInterest
  | dischargeThirdPersonObligations
  | indemnity
  | other
  deriving Repr, DecidableEq

def article2171MayPerformForOwnBenefit
    (obligation : ProtectionMandatorObligation) (mandateStipulatesOtherwise : Bool) : Bool :=
  obligation != .other && !mandateStipulatesOtherwise

def article2172EffectsCease (courtAscertainedRestoredCapacity : Bool) : Bool :=
  courtAscertainedRestoredCapacity

inductive Article2173CapacityProcedureResult where
  | noPresumptionEstablished
  | capacityPresumedAndCessationNoticeRequired
  deriving Repr, DecidableEq

/-- The objection flag concerns objections within the statutory window.
The elapsed-days input must reflect the applicable rules of computation.
The resulting notice is due without delay to the mandator, mandatary and Public Curator. -/
def article2173CapacityProcedure
    (clerkGaveRequiredNotice timelyObjection : Bool) (elapsedDaysSinceNotice : Nat) :
    Article2173CapacityProcedureResult :=
  if clerkGaveRequiredNotice && !timelyObjection && decide (30 ≤ elapsedDaysSinceNotice) then
    .capacityPresumedAndCessationNoticeRequired
  else .noPresumptionEstablished

def article2174RenunciationPrerequisite
    (mandateProvidesReplacement replacementArranged adultTutorshipApplicationMade : Bool) :
    Bool :=
  (mandateProvidesReplacement && replacementArranged) || adultTutorshipApplicationMade

def article2174_1MustNotifyPublicCurator (replacementTookOffice : Bool) : Bool :=
  replacementTookOffice

/-- Application to the court to replace the initial mandatary and obtain that person’s account. -/
def article2174_2MayApplyForReplacementAndAccount
    (isReplacementMandatary mandateUnfaithfullyPerformed otherSeriousReason : Bool) : Bool :=
  isReplacementMandatary && (mandateUnfaithfullyPerformed || otherSeriousReason)

end QuebecLaw.Obligations
