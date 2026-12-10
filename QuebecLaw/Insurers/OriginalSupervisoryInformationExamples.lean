import QuebecLaw.Insurers.OriginalSupervisoryInformation

namespace QuebecLaw.Insurers.OriginalSupervisoryInformation

example : originalVersionApplies 20200611 True := ⟨Nat.le_refl _, trivial⟩

example : ¬ originalVersionApplies 20200610 True := by
  simp [originalVersionApplies, commencementDate]

example : listedInformationConfidential
    ⟨True, .federationReportUnder442, False, False, False, True, False, False⟩ :=
  ⟨trivial, trivial⟩

example : ¬ supervisoryInformationMayBeUsedAsEvidence True True True False False := by
  simp [supervisoryInformationMayBeUsedAsEvidence]

example : supervisoryInformationMayBeUsedAsEvidence True True True False True :=
  ⟨trivial, trivial, trivial, Or.inr trivial⟩

end QuebecLaw.Insurers.OriginalSupervisoryInformation
