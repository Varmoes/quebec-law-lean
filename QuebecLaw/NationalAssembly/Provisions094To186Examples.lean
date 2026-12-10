import QuebecLaw.NationalAssembly.Provisions094To186

namespace QuebecLaw.NationalAssembly.Provisions094To186

private def verified : Applicability := ⟨True, True⟩
private def unverified : Applicability := ⟨False, True⟩

example : officeQuorum verified 5 True := by
  simp [officeQuorum, Applicability.verified, verified]
example : ¬ officeQuorum verified 5 False := by
  simp [officeQuorum, Applicability.verified, verified]
example : ¬ officeQuorum unverified 5 True := by
  simp [officeQuorum, Applicability.verified, unverified]
example : nonVotingParticipation verified False True True False := by
  simp [nonVotingParticipation, Applicability.verified, verified]
example : ¬ nonVotingParticipation verified False False True False := by
  simp [nonVotingParticipation, Applicability.verified, verified]
example : bindingAssemblySignature verified False False True True := by
  simp [bindingAssemblySignature, Applicability.verified, verified]
example : ¬ bindingAssemblySignature verified False False True False := by
  simp [bindingAssemblySignature, Applicability.verified, verified]
example : appointRespectCommissioner verified 60 True := by
  simp [appointRespectCommissioner, Applicability.verified, verified]
example : ¬ appointRespectCommissioner verified 61 True := by
  simp [appointRespectCommissioner, Applicability.verified, verified]

end QuebecLaw.NationalAssembly.Provisions094To186
