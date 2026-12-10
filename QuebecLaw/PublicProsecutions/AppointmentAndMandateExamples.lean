import QuebecLaw.PublicProsecutions.AppointmentAndMandate

namespace QuebecLaw.PublicProsecutions.AppointmentAndMandate

example : directorAppointmentGate 120 80 10 True True True True := by
  unfold directorAppointmentGate
  decide

example : ¬ directorAppointmentGate 120 79 10 True True True True := by
  unfold directorAppointmentGate
  decide

example : renewedInvitationRequired True 1 := by
  unfold renewedInvitationRequired
  decide

example : ¬ vacancyDesignationAvailable 10 19 True True True := by
  unfold vacancyDesignationAvailable
  decide

example : ¬ ordinaryFunctionDelegationAvailable True True True True := by
  unfold ordinaryFunctionDelegationAvailable
  decide

example : ¬ prosecutionAgreementAvailable .municipalityBodyOrPerson True False := by
  unfold prosecutionAgreementAvailable
  decide

example : cooperationTerminationAvailable True True True (.civil True True) := by
  unfold cooperationTerminationAvailable
  decide

example : ¬ cooperationTerminationAvailable True True True (.civil True False) := by
  unfold cooperationTerminationAvailable
  decide

end QuebecLaw.PublicProsecutions.AppointmentAndMandate
