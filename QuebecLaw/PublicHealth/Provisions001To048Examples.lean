import QuebecLaw.PublicHealth.Provisions001To048

namespace QuebecLaw.PublicHealth.Provisions001To048

example (law : Applicability) (h : law.verifiedArchivedApplicability) :
    publicHealthAuthority law False False False True False :=
  ⟨h, Or.inr (Or.inr (Or.inr (Or.inl trivial)))⟩

example (law : Applicability) : ¬ collectiveHealthActionGate law True False False := by
  intro gate
  rcases gate.2 trivial with community | group
  · exact community
  · exact group

example (law : Applicability) :
    ¬ surveillancePlanEthicsAndPrivacy law True False True False := by
  intro gate
  exact gate.2.2 (Or.inr trivial)

example (law : Applicability) :
    ¬ surveillanceUseLimitationAgreementGate law True True False True True := by
  intro gate
  rcases gate.2.2.2 with department | other
  · exact department
  · exact other.2 trivial

example (law : Applicability) (h : law.verifiedArchivedApplicability) :
    surveyEthicsOpinion law False True True True :=
  ⟨h, Or.inr ⟨trivial, trivial, trivial⟩⟩

example (law : Applicability) : ¬ surveyEthicsOpinion law False False True True := by
  intro gate
  rcases gate.2 with opinion | exemption
  · exact opinion
  · exact exemption.1

end QuebecLaw.PublicHealth.Provisions001To048
