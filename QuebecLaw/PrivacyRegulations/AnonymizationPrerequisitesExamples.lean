import QuebecLaw.PrivacyRegulations.AnonymizationPrerequisites

namespace QuebecLaw.PrivacyRegulations.AnonymizationPrerequisites

example : ¬ organizationInScope True True False .professionalOrder := id

example : organizationInScope True False False .publicBody := trivial

example : Criteria.correlationMet ⟨True, False, True⟩ := id

example : ¬ purposeConforms False True .accessActSection73 := id

example : changedPurposeCompliant False False := id

example : ¬ changedPurposeCompliant True False :=
  fun compliant => compliant trivial

example : preliminaryProcessCompliant True True True True True True :=
  ⟨trivial, trivial, trivial, trivial, trivial, trivial⟩

example : ¬ preliminaryProcessCompliant True False True True True True :=
  fun compliant => compliant.2.1

end QuebecLaw.PrivacyRegulations.AnonymizationPrerequisites
