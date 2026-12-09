import QuebecLaw.FrenchLanguage.EducationPolicyAdoption

namespace QuebecLaw.FrenchLanguage

example : ¬ section88_1_policyRequired True True False :=
  fun requirement => requirement.elim (fun college => college.2 trivial) id

example : ¬ section88_1_policyRequirements True True True False :=
  fun requirements => requirements.2.2 trivial

example : ¬ section88_1_1_enforcementAndConsultation True False :=
  fun duties => duties.2

end QuebecLaw.FrenchLanguage
