import QuebecLaw.AccessAndPrivacy.InformationLifecycle

namespace QuebecLaw.AccessAndPrivacy.InformationLifecycle

example : crossBorderActionCovered False True := Or.inr trivial

example : crossBorderHandlingDutyMet True False True False := by
  intro covered
  rcases covered with release | outsourcing
  · exact release.2 trivial
  · exact outsourcing

example : ¬ crossBorderHandlingDutyMet True True True False :=
  fun compliant => compliant (Or.inr trivial)

example : personalInformationFileRequired True False True :=
  ⟨trivial, Or.inr trivial⟩

example : ¬ keptInformationQualityCompliant True True True False :=
  fun compliant => (compliant trivial).2.2

example : postPurposeDispositionCompliant True False False True True :=
  fun _ => Or.inr ⟨trivial, trivial⟩

example : ¬ postPurposeDispositionCompliant True False False True False := by
  intro compliant
  rcases compliant ⟨trivial, id⟩ with destroyed | anonymized
  · exact destroyed
  · exact anonymized.2

example : ¬ anonymizationCompliant True True False True True :=
  fun compliant => compliant.2.2.1

end QuebecLaw.AccessAndPrivacy.InformationLifecycle
