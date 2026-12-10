import QuebecLaw.QuebecSalesTax.Provisions1661To1800

namespace QuebecLaw.QuebecSalesTax.Provisions1661To1800

example : smallInstalmentBaseDeemedNil True 2999 0 := by unfold smallInstalmentBaseDeemedNil; decide
example : ¬ smallInstalmentBaseDeemedNil True 2999 2999 := by unfold smallInstalmentBaseDeemedNil; decide
example : baseInsurancePremiumTaxRate True True 1000 90 := by unfold baseInsurancePremiumTaxRate; decide
example : ¬ baseInsurancePremiumTaxRate True False 1000 90 := by unfold baseInsurancePremiumTaxRate; decide
example : wholeCentInsuranceTaxRoundUp True 121 10 13 := by unfold wholeCentInsuranceTaxRoundUp; decide
example : accommodationTaxFractionAtLeastHalfCent True 10 5 10 11 := by unfold accommodationTaxFractionAtLeastHalfCent; decide
example : retailNewTireDutyAmount True 6223 8382 450 := by unfold retailNewTireDutyAmount; decide
example : retailNewTireDutyAmount True 6223 8383 600 := by unfold retailNewTireDutyAmount; decide
example : ¬ retailNewTireDutyAmount True 6224 8383 600 := by unfold retailNewTireDutyAmount; decide
example : ¬ retailNewTireDutyAmount False 6223 8382 450 := by unfold retailNewTireDutyAmount; decide

end QuebecLaw.QuebecSalesTax.Provisions1661To1800
