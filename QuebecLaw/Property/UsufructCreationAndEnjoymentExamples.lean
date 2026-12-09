import QuebecLaw.Property.UsufructCreationAndEnjoyment

open QuebecLaw.Property

example : OwnershipDismemberment.usufruct ≠ .servitude := by decide
example : article1120UsufructElementsMet ⟨true, true, true, true, false⟩ = false := rfl
example : article1121EstablishmentRoute (.judgment false) = false := rfl
example : article1121EstablishmentRoute .will = true := rfl
example : article1122BeneficiariesEligible .successive [true, false] = false := rfl
example : article1122BeneficiariesEligible .successive [true, true] = true := rfl
example : article1123Duration (some 101) false = .fixed 100 := rfl
example : article1123Duration none true = .fixed 30 := rfl
example : article1123Duration none false = .lifetimeCapped 100 := rfl
example : article1124IncludedInUsufruct .naturalAccessionToImmovable = true := rfl
example : article1125MayRequireCessation true false = false := rfl
example : article1125RightContinuesUponAlienation true true = true := rfl
example : article1126UsufructuaryTakesProduce true true .fruits = true := rfl
example : article1126UsufructuaryTakesProduce true true .capital = false := rfl
example : article1127MayDisposeOfConsumable true false = false := rfl
example : article1127RestitutionAtEnd false = .cashValue := rfl
