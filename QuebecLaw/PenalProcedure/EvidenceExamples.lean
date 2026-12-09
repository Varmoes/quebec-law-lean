import QuebecLaw.PenalProcedure.Evidence

namespace QuebecLaw.PenalProcedure.Evidence

example : ¬ promptWitnessAppearance 25 true True True := by simp [promptWitnessAppearance]

example : promptWitnessAppearance 25 false False True := by simp [promptWitnessAppearance]

example : ¬ reviewNotice 0 True := by simp [reviewNotice]

example : reviewNotice 1 True := by simp [reviewNotice]

example : ¬ ownershipOrLeaseProofRequired 9 True True False := by simp [ownershipOrLeaseProofRequired]

example : ownershipOrLeaseProofRequired 9 True True True := by simp [ownershipOrLeaseProofRequired]

example : ¬ identityArrestLegalGate False True True := by simp [identityArrestLegalGate]

end QuebecLaw.PenalProcedure.Evidence
