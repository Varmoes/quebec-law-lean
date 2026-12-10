import QuebecLaw.EeyouIstcheeJamesBay.Provisions079To102

namespace QuebecLaw.EeyouIstcheeJamesBay.Provisions079To102

example : ¬ generalMunicipalSuccessionApplies True True := fun h => h.2 trivial
example : municipalAssetsTransferToRegionalAdministration False False True :=
  Or.inr (Or.inr trivial)
example : substituteFormerCreeAuthorityName True False False := ⟨trivial, id, id⟩
example : ¬ historicalMainOfficeDecisionBlocked True False := fun h => h.2
example : historicalExecutiveSelectionComplies True True 2 2 := fun _ => ⟨trivial, rfl, rfl⟩
example : historicalExecutiveSelectionComplies False False 0 0 := False.elim
example : prescribedHistoricalLocalElectionDate = (2017, 11, 5) := rfl

end QuebecLaw.EeyouIstcheeJamesBay.Provisions079To102
