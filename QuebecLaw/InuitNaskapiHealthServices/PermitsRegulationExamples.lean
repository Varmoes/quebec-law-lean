import QuebecLaw.InuitNaskapiHealthServices.PermitsRegulation

namespace QuebecLaw.InuitNaskapiHealthServices.PermitsRegulation

private def rehabilitationOnly : PermitHistory :=
  ⟨False, [⟨True, False⟩]⟩

example : individualRequirements True .frenchExpressWording True False rehabilitationOnly := by
  simp [individualRequirements, convictionGate, rehabilitationOnly]

example : ¬ individualRequirements True .englishExpressWording True False rehabilitationOnly := by
  simp [individualRequirements, convictionGate, rehabilitationOnly]

example : ¬ convictionGate .frenchExpressWording ⟨False, [⟨True, False⟩, ⟨False, False⟩]⟩ := by
  simp [convictionGate]

example : individualCentreRequirements True True False ⟨1000000, True, True⟩ := by
  simp [individualCentreRequirements, centreInsuranceComplies]

example : ¬ individualCentreRequirements True True False ⟨999999, True, True⟩ := by
  simp [individualCentreRequirements, centreInsuranceComplies]

example : centreRenewalRequirements True True True True [⟨False, True, True⟩] := by
  simp [centreRenewalRequirements]

example : ¬ centreRenewalRequirements True True True True [⟨False, True, False⟩] := by
  simp [centreRenewalRequirements]

example : ¬ postingUndertaking False True True := by
  simp [postingUndertaking]

end QuebecLaw.InuitNaskapiHealthServices.PermitsRegulation
