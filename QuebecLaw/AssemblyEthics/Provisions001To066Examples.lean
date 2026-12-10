import QuebecLaw.AssemblyEthics.Provisions001To066

namespace QuebecLaw.AssemblyEthics.Provisions001To066

private def applicable : Applicability := ⟨True⟩

example : paidExternalOfficeIncompatible applicable True True False := by
  simp [paidExternalOfficeIncompatible, applicable]

example : ¬ memberLobbyingProhibited applicable True True := by
  simp [memberLobbyingProhibited, applicable]

example : ¬ unlistedEnterpriseInterestPermission applicable True True True False := by
  simp [unlistedEnterpriseInterestPermission, applicable]

example : electionConflictResolution applicable True True 60 none := by
  simp [electionConflictResolution, applicable]

example : ¬ electionConflictResolution applicable True True 61 none := by
  simp [electionConflictResolution, applicable]

example : electionConflictResolution applicable True True 61 (some 90) := by
  simp [electionConflictResolution, applicable]

example : ¬ retainedGiftDisclosure applicable True 20000 30 True := by
  simp [retainedGiftDisclosure, applicable]

example : retainedGiftDisclosure applicable True 20001 30 True := by
  simp [retainedGiftDisclosure, applicable]

example : ¬ attendanceBreach applicable True True := by
  simp [attendanceBreach, applicable]

example : ¬ formerMinisterCoolingOffProhibition applicable True True False True True := by
  simp [formerMinisterCoolingOffProhibition, applicable]

example : commissionerAppointment applicable True True 120 80 := by
  simp [commissionerAppointment, applicable]

example : ¬ commissionerRemovalThreshold ⟨False⟩ True 120 120 := by
  simp [commissionerRemovalThreshold]

end QuebecLaw.AssemblyEthics.Provisions001To066
