import QuebecLaw.PrivateInternationalLaw.GeneralRules

namespace QuebecLaw.PrivateInternationalLaw

example : article3076SpecialQuebecRuleTakesPrecedence true true = true := rfl
example : article3076SpecialQuebecRuleTakesPrecedence true false = false := rfl
example : article3077TerritorialUnitTreatedAsState false = false := rfl
example : article3077PersonalLegalSystemBasis false = .mostCloselyConnected := rfl
example : article3078LawForCharacterization true = .lawOfPropertySitus := rfl
example : article3078LawForCharacterization false = .forumLegalSystem := rfl
example : article3078MayConsiderForeignLaw true = true := rfl
example : article3079MayGiveEffectToForeignMandatoryProvision true true false = false := rfl
example : article3079MayGiveEffectToForeignMandatoryProvision true true true = true := rfl
example : article3080IncludedInReference .conflictOfLaws = false := rfl
example : article3081ForeignProvisionExcluded true = true := rfl
example : article3082BookTenDesignationDisplaced true false true true = true := rfl
example : article3082BookTenDesignationDisplaced true true true true = false := rfl

end QuebecLaw.PrivateInternationalLaw
