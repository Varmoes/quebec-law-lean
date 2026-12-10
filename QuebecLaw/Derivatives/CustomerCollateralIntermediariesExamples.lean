import QuebecLaw.Derivatives.CustomerCollateralIntermediaries

namespace QuebecLaw.Derivatives.CustomerCollateralIntermediaries

example : ¬ quebecScope True False True False False := fun covered => covered.2.2.1 trivial

example : ¬ quebecScope True False False True False :=
  fun covered => covered.2.2.2 trivial

example : segregated False True := Or.inr trivial

example : ¬ originalLocalFinancialInstitutionDefinitionPresent 20230913 :=
  fun present => present.2 (Nat.le_refl 20230913)

example : collateralUseAllowed False True True := Or.inr ⟨trivial, trivial⟩

example : ¬ collateralRepoAllowed True True True True False := fun allowed => allowed.2.2.2.2

example : ¬ indirectDefaultCollateralUseAllowed True True False := fun allowed => allowed.2.2

example : quebecRetentionCompliant True 7 := ⟨trivial, by decide⟩

example : quebecCollateralReportCompliant True True True 10 :=
  fun _ => ⟨trivial, trivial, by decide⟩

example : ¬ quebecCollateralReportCompliant True True True 11 :=
  fun compliant => (by decide : ¬ 11 ≤ 10) (compliant trivial).2.2

end QuebecLaw.Derivatives.CustomerCollateralIntermediaries
