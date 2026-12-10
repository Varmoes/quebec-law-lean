import QuebecLaw.LongueuilCharter.Provisions001To041

namespace QuebecLaw.LongueuilCharter.Provisions001To041

example : citySucceedsToPredecessor "Ville de LeMoyne" 20011231 := by
  unfold citySucceedsToPredecessor
  decide

example : ¬ predecessorActContinues True True True False True False := by
  simp [predecessorActContinues]

example : mergerAloneCannotGroundDismissal True 20001115 := by
  simp [mergerAloneCannotGroundDismissal]

example : ¬ mergerAloneCannotGroundDismissal True 20001116 := by
  simp [mergerAloneCannotGroundDismissal]

example : nonboardAgreementTermination True False True False 20021231 := by
  simp [nonboardAgreementTermination]

example : ¬ nonboardAgreementTermination True False True True 20021231 := by
  simp [nonboardAgreementTermination]

example : executiveResignationEffectiveDate True True True 100 103 (some 103) := by
  unfold executiveResignationEffectiveDate
  decide

example : executiveCommitteeQuorum 4 6 := by simp [executiveCommitteeQuorum]
example : ¬ executiveCommitteeQuorum 3 6 := by simp [executiveCommitteeQuorum]

end QuebecLaw.LongueuilCharter.Provisions001To041
