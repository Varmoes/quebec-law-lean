import QuebecLaw.FrenchLanguage.EnterpriseNamesAndInstruction

namespace QuebecLaw.FrenchLanguage

example : section63EnterpriseNameCompliant false = false := rfl
example : section64FrenchNamePrerequisiteForJuridicalPersonality true = true := rfl
example : section65HistoricalNameChangeRequired true true = false := rfl
example : section65ChangeDeadline = (1980, 12, 31) := rfl
example : section66Rules63Through65Apply true = true := rfl
example : section67SpecificElementPermitted .expressionFromAnotherLanguage true = true := rfl
example : section68NonFrenchNameUsePermitted (.accompaniedVersion false) = false := rfl
example : section68NonFrenchNameUsePermitted .textOrDocumentDraftedExclusivelyInOtherLanguage =
    true := rfl
example : section68NonFrenchNameUsePermitted (.publicSignsPostersOrCommercialAdvertising true) =
    true := rfl
example : section68_1SignCompliant true true false = false := rfl
example : section70LegacyHealthOrSocialServiceNamePermitted true true false = false := rfl
example : section71EthnicGroupOrganizationNamePermitted true false true true = false := rfl
example : section72RuleApplies .secondary (.subsidizedAccreditedPrivateInstitution false) = false := rfl
example : section72InstructionCompliant true false false true = true := rfl
example : section73MayReceiveEnglishInstruction true (.canadianParentEducatedInEnglish true false) =
    false := rfl
example : section73MayReceiveEnglishInstruction true (.applicantChildsEducation false true true) =
    false := rfl
example : section73MayReceiveEnglishInstruction true (.siblingOfQualifyingChild true) = true := rfl
example : section73MayReceiveEnglishInstruction false (.siblingOfQualifyingChild true) = false := rfl
example : section73_1GovernmentMaySetFramework .casesOrConditionsForPresumptionOrDeeming false =
    false := rfl
example : section73_1DesignatedPersonMustApplyFramework true true true = true := rfl

end QuebecLaw.FrenchLanguage
