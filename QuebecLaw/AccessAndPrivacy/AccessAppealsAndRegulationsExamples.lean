import QuebecLaw.AccessAndPrivacy.AccessAppealsAndRegulations

namespace QuebecLaw.AccessAndPrivacy.AccessAppealsAndRegulations

example : commissionMayDeclareReviewPerempted .fr True False True := by
  simp [commissionMayDeclareReviewPerempted]
example : ¬ commissionMayDeclareReviewPerempted .en True False True := by
  simp [commissionMayDeclareReviewPerempted]

example : ¬ challengeAvailable True (.interlocutoryAppeal True True False) := by
  simp [challengeAvailable]
example : ¬ leaveApplicationCompliant True True True True 11 := by
  simp [leaveApplicationCompliant]

example : ¬ executionAutomaticallySuspended True True False := by
  simp [executionAutomaticallySuspended]
example : judgeMayStayOversightOrder True False True := by simp [judgeMayStayOversightOrder]

example : procedureForChallenge .oversightOrderContestation = .civilProcedureBookTwo := rfl
example : draftRegulationPublicationCompliant True True True 45 := by
  simp [draftRegulationPublicationCompliant]

end QuebecLaw.AccessAndPrivacy.AccessAppealsAndRegulations
