import QuebecLaw.PrivateInternationalLaw.FiliationAndSupport

namespace QuebecLaw.PrivateInternationalLaw

example : FiliationBirthConnectingFactors.article3091CandidateLaws
    ⟨1, 2, [3, 4], [5, 6]⟩ = [1, 2, 3, 4, 5, 6] := rfl
example : FiliationBirthConnectingFactors.article3091MostBeneficialLaws
    ⟨1, 2, [3, 4], [5, 6]⟩ id = [6] := rfl
example : FiliationBirthConnectingFactors.article3091MostBeneficialLaws
    ⟨1, 2, [3], []⟩ (fun law => if law == 1 then 0 else 2) = [2, 3] := rfl
example : article3091FiliationEffectsLaw "child domicile" = "child domicile" := rfl
example : article3092AdoptionApplicableLaws "child domicile" "adopter domicile" =
    ⟨"child domicile", "adopter domicile"⟩ := rfl
example : article3093CustodyLaw "child domicile" = "child domicile" := rfl
example : article3094SupportLaw "creditor domicile" "debtor domicile" false =
    "debtor domicile" := rfl
example : article3094SupportLaw "creditor domicile" "debtor domicile" true =
    "creditor domicile" := rfl
example : article3095ClaimBarred .connectedByMarriageOrCivilUnion true = true := rfl
example : article3095ClaimBarred .other true = false := rfl
example : article3096SpousalSupportLaw (.civilUnionDissolution "dissolution law") =
    some "dissolution law" := rfl
example : article3096SpousalSupportLaw (SpousalSupportRelationshipEvent.other : SpousalSupportRelationshipEvent Nat) =
    none := rfl

end QuebecLaw.PrivateInternationalLaw
