import QuebecLaw.LabourStandards.CommissionFunctions

namespace QuebecLaw.LabourStandards

example : CommissionLabourStandardsFunction.enumeratedInSection5 .informPopulation = true :=
  rfl
example : CommissionLabourStandardsFunction.enumeratedInSection5
    .endeavourToResolveDisagreementsAboutActAndRegulations = true := rfl
example : CommissionLabourStandardsFunction.enumeratedInSection5 .other = false := rfl
example : RetirementSavingsObligation.supervisedByCommission (.section47 true) = true := rfl
example : RetirementSavingsObligation.supervisedByCommission (.section47 false) = false := rfl
example : RetirementSavingsObligation.supervisedByCommission .section48 = true := rfl

end QuebecLaw.LabourStandards
