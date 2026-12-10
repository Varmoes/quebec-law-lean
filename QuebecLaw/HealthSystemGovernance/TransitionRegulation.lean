namespace QuebecLaw.HealthSystemGovernance.TransitionRegulation

/-- G-1.021, r. 1.1, s. 1. Term limit expressed in whole years. -/
def commissionerTermWithinLimit (years : Nat) : Prop := years ≤ 5

/-- Section 2. The government may provide for early assumption of office when it
makes a qualifying early appointment under Interpretation Act s. 55(3). -/
def mayProvideForEarlyAssumptionOfOffice
    (appointedUnderInterpretationAct55p3 appointmentBeforeSection702 : Prop) : Prop :=
  appointedUnderInterpretationAct55p3 ∧ appointmentBeforeSection702

/-- Section 3, first paragraph. The starting and ending facts refer to the
statutory amalgamation day and replacement or reappointment under ss. 164 or 1504. -/
def executiveContinuesInOffice
    (appointedUnder530_62 inOfficeOnEve onOrAfterAmalgamation
      replacedOrReappointed : Prop) : Prop :=
  appointedUnder530_62 ∧ inOfficeOnEve ∧ onOrAfterAmalgamation ∧ ¬ replacedOrReappointed

/-- Section 3, second paragraph. Preservation concerns the terms fixed by the
order under former s. 400(2), subject to the effect of G-1.021, s. 1505(2). -/
def executivePreservesPriorTerms
    (continuesInOffice termsSetByPriorSection400Order
      section1505p2DisplacesTerms : Prop) : Prop :=
  continuesInOffice ∧ termsSetByPriorSection400Order ∧ ¬ section1505p2DisplacesTerms

inductive PriorTermsReference
  | actSection1503p2
  | regulationSection3p2
  deriving DecidableEq

/-- Section 4. Substitute the regulation's reference when applying s. 1505(2)
to an executive appointed under former s. 530.62. -/
def priorTermsReference (applying1505p2ToExecutiveAppointedUnder530_62 : Bool) :
    PriorTermsReference :=
  if applying1505p2ToExecutiveAppointedUnder530_62 then
    .regulationSection3p2
  else
    .actSection1503p2

end QuebecLaw.HealthSystemGovernance.TransitionRegulation
