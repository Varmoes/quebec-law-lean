import QuebecLaw.ResidentialLease.LowRentalEligibility

namespace QuebecLaw.ResidentialLease

example : (Article1984DwellingFacts.mk true false false false).isLowRentalHousing = true := rfl
example : (Article1984DwellingFacts.mk false true false false).isLowRentalHousing = true := rfl
example : (Article1984DwellingFacts.mk false false true true).isLowRentalHousing = true := rfl
example : (Article1984DwellingFacts.mk false false true true).registerAndListRulesApply =
    false := rfl
example : (Article1984DwellingFacts.mk false false true false).registerAndListRulesApply =
    true := rfl
example : (Article1984DwellingFacts.mk true false false true).registerAndListRulesApply =
    true := rfl
example : (Article1984DwellingFacts.mk false false false false).isLowRentalHousing =
    false := rfl

example : (Article1985AdministrationFacts.mk true true false false).checkDuties = true := rfl
example : (Article1985AdministrationFacts.mk true true true false).checkDuties = false := rfl
example : (Article1985AdministrationFacts.mk false true true true).checkDuties = false := rfl
example : (Article1985AdministrationFacts.mk true true true true).checkDuties = true := rfl

example : Article1986ReviewGround.refusedApplicationEntry.reviewAnchor = .refusal := rfl
example : Article1986ReviewGround.refusedEligibilityListing.reviewAnchor = .refusal := rfl
example : Article1986ReviewGround.removedFromEligibilityList.reviewAnchor = .decision := rfl
example : Article1986ReviewGround.listedInWrongCategoryOrSubcategory.reviewAnchor =
    .decision := rfl
example : Article1986ReviewGround.refusedApplicationEntry.potentialOrder = .enterApplication :=
  rfl
example : Article1986ReviewGround.refusedEligibilityListing.potentialOrder = .listPerson := rfl
example : Article1986ReviewGround.removedFromEligibilityList.potentialOrder = .relistPerson := rfl
example : Article1986ReviewGround.listedInWrongCategoryOrSubcategory.potentialOrder =
    .reclassifyPerson := rfl

example : article1987MayApplyForReview true true true = true := rfl
example : article1987MayApplyForReview false true true = false := rfl
example : article1987MayApplyForReview true true false = false := rfl
example : article1987PotentialHousingOrder true true = none := rfl
example : article1987PotentialHousingOrder false true = some .houseInEntitledCategory := rfl
example : article1987PotentialHousingOrder false false =
    some .allocateNextVacancyInEntitledCategory := rfl
example : article1987MayOrderUrgentEquivalentHousing true true = false := rfl
example : article1987MayOrderUrgentEquivalentHousing false true = true := rfl
example : article1987ExcessRentInCents 69000 47000 = 22000 := by decide
example : article1987ExcessRentInCents 45000 47000 = 0 := by decide

end QuebecLaw.ResidentialLease
