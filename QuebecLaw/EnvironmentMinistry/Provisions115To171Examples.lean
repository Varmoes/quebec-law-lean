import QuebecLaw.EnvironmentMinistry.Provisions115To171

namespace QuebecLaw.EnvironmentMinistry.Provisions115To171

example : referenceRedirectedByTransition True True false := by
  simp [referenceRedirectedByTransition]

example : ¬ referenceRedirectedByTransition True True true := by
  simp [referenceRedirectedByTransition]

example : ¬ referenceRedirectedByTransition True False false := by
  simp [referenceRedirectedByTransition]

example : redirectedReference .municipalAffairs .deputyMinister = .deputyMinister .municipalAffairs := rfl

example : redirectedReference .environmentAndWildlife .enactment = .enactment "M-30.001" := rfl

example : redirectedReference .municipalAffairs .enactmentProvision =
    .correspondingProvision "M-22.1" := rfl

end QuebecLaw.EnvironmentMinistry.Provisions115To171
