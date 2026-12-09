import QuebecLaw.Family.AdoptionConsent

namespace QuebecLaw.Family

example : article551ParentalConsentSufficient (.oneParent true) = true := rfl
example : article551ParentalConsentSufficient (.bothParents true false) = false := rfl
example : article551ParentalConsentSufficient (.bothParents true true) = true := rfl
example : article552OtherParentConsentSufficient true .deceased .available true = true := rfl
example : article552OtherParentConsentSufficient true .deprivedOfParentalAuthority .available false =
    false := rfl
example : article552OtherParentConsentSufficient true .deceased .unableToExpressWill true =
    false := rfl
example : article553TutorConsentRequired .deceased .deprivedOfParentalAuthority true = true := rfl
example : article553TutorConsentRequired .deceased .deprivedOfParentalAuthority false = false := rfl
example : article553TutorConsentRequirementMet .unableToExpressWill .deceased true false =
    false := rfl
example : article553TutorConsentRequirementMet .unableToExpressWill .deceased true true =
    true := rfl
example : article554MinorParentMayConsentPersonallyWithoutAuthorization true = true := rfl
example : article555ConsentKindAllowed .general = true := rfl
example : article555ConsentKindAllowed (.special (.collateralRelative 3)) = true := rfl
example : article555ConsentKindAllowed (.special (.collateralRelative 4)) = false := rfl
example : article555ConsentKindAllowed (.special (.spouseOfParent (.deFacto 2))) = false := rfl
example : article555ConsentKindAllowed (.special (.spouseOfParent (.deFacto 3))) = true := rfl
example : article555ConsentKindAllowed
    (.special (.spouseOfCollateralRelative 4 .marriedOrCivilUnion)) = false := rfl
example : article556AuthorityDelegatedByConsent true true false = true := rfl
example : article556AuthorityDelegatedByConsent true true true = false := rfl

end QuebecLaw.Family
