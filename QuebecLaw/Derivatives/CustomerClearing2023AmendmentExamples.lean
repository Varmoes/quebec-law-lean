import QuebecLaw.Derivatives.CustomerClearing2023Amendment

namespace QuebecLaw.Derivatives.CustomerClearing2023Amendment

example : localDefinitionAt 20230912 (fun _ => True) .canadianFinancialInstitution :=
  ⟨trivial, by unfold amendmentInForceOn commencementDate; decide⟩

example : ¬ localDefinitionAt 20230913 (fun _ => True) .canadianFinancialInstitution :=
  fun h => h.2 (Nat.le_refl _)

example : localDefinitionAt 20230913 (fun _ => True) (.other "customer") :=
  ⟨trivial, trivial⟩

end QuebecLaw.Derivatives.CustomerClearing2023Amendment
