namespace QuebecLaw.NursesAct.Regulation1

structure Context where
  sectionApplies : Nat → Prop

/-- Section 1 confines this delegation to the activity designated by the regulation
    and persons acting for Héma-Québec. -/
def delegatedScope (c : Context) (actsForHemaQuebec designatedActivity : Prop) : Prop :=
  c.sectionApplies 1 ∧ actsForHemaQuebec ∧ designatedActivity

/-- Section 2 defines legal conditions of delegation at a blood donor clinic. -/
def authorizedClinicActivity (c : Context)
    (actsForHemaQuebec designatedActivity validHemaQuebecAttestation
      inBloodDonorClinic nurseOnSiteAndTimelyAvailable : Prop) : Prop :=
  c.sectionApplies 2 ∧ actsForHemaQuebec ∧ designatedActivity ∧
    validHemaQuebecAttestation ∧ inBloodDonorClinic ∧ nurseOnSiteAndTimelyAvailable

end QuebecLaw.NursesAct.Regulation1
