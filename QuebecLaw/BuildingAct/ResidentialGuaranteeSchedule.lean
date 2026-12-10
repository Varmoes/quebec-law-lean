namespace QuebecLaw.BuildingAct.ResidentialGuaranteeSchedule

/-- Schedule II, item 4. The scope of the guarantee and the manager's opinion
    are independently verified. The dispute exception is explicit. -/
def correctiveWorkRequired (verifiedEditionApplies managerConsidersClaimFounded
    correctiveWorkCovered disputeExists : Prop) : Prop :=
  verifiedEditionApplies ∧ managerConsidersClaimFounded ∧ correctiveWorkCovered ∧ ¬ disputeExists

/-- Schedule II, item 6 trigger events. Days use a common verified timeline. -/
structure RegistrationEvents where
  contractSigned : Option Nat
  permitIssued : Option Nat
  workBegan : Option Nat

def RegistrationEvents.occurredDays (events : RegistrationEvents) : List Nat :=
  [events.contractSigned, events.permitIssued, events.workBegan].filterMap id

def registrationTrigger (verifiedEditionApplies : Prop) (events : RegistrationEvents)
    (triggerDay : Nat) : Prop :=
  verifiedEditionApplies ∧ triggerDay ∈ events.occurredDays ∧
    ∀ day ∈ events.occurredDays, triggerDay ≤ day

def registrationAndPremiumGateMet (verifiedEditionApplies correctPremiumPaid
    complianceWithoutDelay : Prop) (events : RegistrationEvents) (triggerDay : Nat) : Prop :=
  registrationTrigger verifiedEditionApplies events triggerDay ∧
    correctPremiumPaid ∧ complianceWithoutDelay

/-- Schedule II, item 8. Each covered payment must be reported on the supplied
    form when paid. Completion and timing are verified for each payment. -/
def partialPaymentReportingComplies (verifiedEditionApplies coveredPartialPayment
    reportedOnSuppliedFormWhenPaid : Prop) : Prop :=
  verifiedEditionApplies ∧ (coveredPartialPayment → reportedOnSuppliedFormWhenPaid)

end QuebecLaw.BuildingAct.ResidentialGuaranteeSchedule
