import QuebecLaw.MunicipalElections.Provisions121To160

namespace QuebecLaw.MunicipalElections.Provisions121To160

example : ¬ pollRunnerAppointmentAllowed True True True True := by
  simp [pollRunnerAppointmentAllowed]
example : ¬ electionNoticeCompliant True True True 43 := by simp [electionNoticeCompliant]
example : ¬ emptyElectorAddressListTransmissionDue 19981020 True := by
  simp [emptyElectorAddressListTransmissionDue]
example : emptyElectorAddressListTransmissionDue 19981021 True := by
  simp [emptyElectorAddressListTransmissionDue]
example : ¬ pollingSubdivisionSizeCompliant 501 := by simp [pollingSubdivisionSizeCompliant]
example : freeElectorListCopyCap .councillorInUndividedMunicipality = 2 := rfl
example : ¬ electorListRevisionCompliant True False False False True True := by
  simp [electorListRevisionCompliant]
example : partyOutranksForRevisionAppointments 2 91 2 90 := by
  simp [partyOutranksForRevisionAppointments]
example : ¬ revisionBoardCopiesCompliant True True True False True := by
  simp [revisionBoardCopiesCompliant]
example : revisionCastingVoteAvailable True True False True := by
  simp [revisionCastingVoteAvailable]
example : ¬ personalRevisionNoticesCompliant True True True True 4 := by
  simp [personalRevisionNoticesCompliant]

end QuebecLaw.MunicipalElections.Provisions121To160
