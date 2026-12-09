import QuebecLaw.LabourCode.PublicServiceEssentialServices

namespace QuebecLaw.LabourCode

example : ¬ section111_15_1_partyMayRequest True False .determineServicesAndManner :=
  fun request => request.2

example : ¬ section111_15_1_requestNotificationDuty True False :=
  fun duty => duty trivial

example : ¬ section111_15_1_postRequestDuties True True True False :=
  fun duty => (duty trivial).2 trivial

example : section111_15_2_tribunalMayDesignateFacilitator True True False :=
  ⟨trivial, Or.inl trivial⟩

example : ¬ section111_15_2_tribunalMayModifyDecision True False :=
  fun modification => modification.2

example : section111_15_3_derogationProhibited .publicServiceActSection69Agreement True :=
  trivial

example : section111_15_3_derogationProhibited .tribunalSection111_15_2Decision True :=
  trivial

end QuebecLaw.LabourCode
