namespace QuebecLaw.MedicalAct.PerfusionistAuthorization

/-- M-9, r. 3, s. 1. Verified historical scope requires a covered setting and a qualifying order. -/
def withinRegulationScope
    (applicableEdition coveredInstitution coveredInterhospitalTransport
      individualOrder collectiveOrder : Prop) : Prop :=
  applicableEdition ∧ (coveredInstitution ∨ coveredInterhospitalTransport) ∧
    (individualOrder ∨ collectiveOrder)

/-- Section 2. The legacy qualification branch requires practice on the specified date. -/
def qualifiesUnderLegacyBranch (practisedOnApril30_2003 : Prop) : Prop :=
  practisedOnApril30_2003

/-- Section 3. Membership in the listed activity class is verified separately. -/
def authorizedListedActivity
    (withinScope qualifyingPerfusionist listedActivity : Prop) : Prop :=
  withinScope ∧ qualifyingPerfusionist ∧ listedActivity

/-- Section 4. This gate models the supervision requirement expressly stated in the
French first paragraph. The English first paragraph lacks the corresponding phrase. -/
def studentMeetsFrenchTextGate
    (withinScope dulyEnrolled requiredForProgram supervisorPresent : Prop) : Prop :=
  withinScope ∧ dulyEnrolled ∧ requiredForProgram ∧ supervisorPresent

/-- Section 4, second paragraph. The permissible supervisor classes for the training route. -/
def trainingSupervisorQualifies
    (perfusionist cardiovascularAndThoracicSurgeon cardiacSurgeon : Prop) : Prop :=
  perfusionist ∨ cardiovascularAndThoracicSurgeon ∨ cardiacSurgeon

/-- Section 5 gives a textual end date. The archived replacement notice separately
gives March 29, 2012 as the date on which the replacement took effect. -/
def textualEndDate : Nat × Nat × Nat := (2013, 4, 1)

end QuebecLaw.MedicalAct.PerfusionistAuthorization
