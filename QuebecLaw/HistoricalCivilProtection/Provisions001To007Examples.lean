import QuebecLaw.HistoricalCivilProtection.Provisions001To007

namespace QuebecLaw.HistoricalCivilProtection.Provisions001To007Examples

open QuebecLaw.HistoricalCivilProtection.Provisions001To007

example : historicalScope True 19800831 :=
  ⟨True.intro, by decide⟩

example : ¬ historicalScope True 19800901 :=
  fun scope => (by decide : ¬ 19800901 < 19800901) scope.2

example : ¬ historicalScope False 19800831 :=
  fun scope => scope.1

example : authorizedCoordinatorFunction True 19800831
    .agreementsAndProjectsWithCanadaOrBorderingProvince
    (· = .agreementsAndProjectsWithCanadaOrBorderingProvince) :=
  ⟨⟨True.intro, by decide⟩, rfl⟩

example : ¬ municipalCivilProtectionAgreementPower True 19800831 True False True :=
  fun power => power.2.2.1

example : ¬ civilProtectionPersonalImmunityGate True 19800831 True True False :=
  fun immunity => immunity.2.2.2

end QuebecLaw.HistoricalCivilProtection.Provisions001To007Examples
