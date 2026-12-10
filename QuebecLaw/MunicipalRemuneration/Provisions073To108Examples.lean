import QuebecLaw.MunicipalRemuneration.Provisions073To108

namespace QuebecLaw.MunicipalRemuneration.Provisions073To108

example : section12PerInhabitantMillidollars 1989 5000 = some 687 := by decide

example : section12PerInhabitantMillidollars 1989 5001 = some 617 := by decide

example : section12PerInhabitantMillidollars 1990 5001 = none := by decide

example : transitionalAnnualRemunerationCeilingDollars .quebecUrbanCommunityExecutiveChair
    false = some 79195 := by decide

example : transitionalAnnualRemunerationCeilingDollars .montrealMayor true = none := by decide

example : ¬ legacyPayOrAllowanceProtectionApplies 2000 2000 True True := by
  simp [legacyPayOrAllowanceProtectionApplies]

end QuebecLaw.MunicipalRemuneration.Provisions073To108
