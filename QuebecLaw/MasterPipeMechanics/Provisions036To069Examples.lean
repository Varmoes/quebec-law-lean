import QuebecLaw.MasterPipeMechanics.Provisions036To069

namespace QuebecLaw.MasterPipeMechanics.Provisions036To069Examples

open QuebecLaw.MasterPipeMechanics.Provisions036To069

example : ¬ corporationAdministratorAppointmentGate False True :=
  fun appointment => appointment.1

example : unqualifiedMasterPipeMechanicFineRange True False True False false 15000 :=
  ⟨True.intro, id, Or.inl True.intro, by decide, by decide⟩

example : ¬ masterTradeOfficerPresumptionGate True True True True :=
  fun presumption => presumption.2.2.2 True.intro

example : ¬ masterTradeProsecutionTimeGate True True False :=
  fun timeGate => timeGate.2.2

example : bidDepositoryPenaltyRecoveryGate True True True True True 399 (399 / 20) :=
  ⟨True.intro, True.intro, True.intro, True.intro, True.intro, by decide⟩

example : bidDepositoryActionVenueAndDeadline True False True False True :=
  ⟨True.intro, Or.inr (Or.inl True.intro), True.intro⟩

end QuebecLaw.MasterPipeMechanics.Provisions036To069Examples
