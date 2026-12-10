import QuebecLaw.AutomobileInsurance.LaterContributionSchedules

namespace QuebecLaw.AutomobileInsurance.LaterContributionSchedules

example : formerContributionRegimeApplies True 20180930 := by
  unfold formerContributionRegimeApplies
  decide

example : ¬ formerContributionRegimeApplies True 20181001 := by
  unfold formerContributionRegimeApplies
  decide

example : section4_3MotorcycleClassification True False "2SAAQQ4X87AA12345" := by
  unfold section4_3MotorcycleClassification
  native_decide

example : ¬ section4_3MotorcycleClassification True False "2SAAQQ5X87AA12345" := by
  unfold section4_3MotorcycleClassification
  native_decide

example : matchingMotorcycleContribution2018 false true = none := rfl
example : matchingMotorcycleContribution2018 true true = some 118754 := rfl
example : scheduleIIOwnerQualifies .quebecGovernment = true := rfl
example : scheduleIIOwnerQualifies .excludedStateEnterpriseOrSubsidiary = false := rfl
example : scheduleIIOwnerQualifies (.foreignGovernment false) = false := rfl
example : axleBand 4 = some .threeOrFour := rfl
example : axleBand 1 = none := rfl
example : truckOrFarmContribution2018 true false .fiveOrMore = some 29994 := rfl
example : truckOrFarmContribution2018 true true .fiveOrMore = some 17633 := rfl
example : scheduleIIITransitAuthorityName .troisRivieres =
    "Société de transport de Trois-Rivières" := rfl
example : transitContribution2018 true true (some .laval) = some 168433 := rfl
example : transitContribution2018 true true none = none := rfl

end QuebecLaw.AutomobileInsurance.LaterContributionSchedules
