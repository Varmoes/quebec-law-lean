import QuebecLaw.CharterRights.TrialSocialRightsAndRemedies

namespace QuebecLaw.CharterRights

example : section36FreeInterpreterRight true true true = true := rfl
example : section36FreeInterpreterRight true false false = true := rfl
example : section36FreeInterpreterRight false true false = false := rfl
example : section37ConvictionProhibited false = true := rfl
example : section37_1RetrialProhibited true true false = true := rfl
example : section37_1RetrialProhibited true false true = true := rfl
example : section37_1RetrialProhibited false true true = false := rfl
example : section37_2LesserPunishment true "more severe" "less severe" .gt =
    some "less severe" := rfl
example : section37_2LesserPunishment false "same" "same" .eq = none := rfl
example : section38IncriminatingUseProhibited true true .other = true := rfl
example : section38IncriminatingUseProhibited true true .perjury = false := rfl
example : section38IncriminatingUseProhibited true true .contradictoryTestimony = false := rfl
example : section39ChildCareRight true true false = false := rfl
example : section39_1OriginsRight true = true := rfl
example : section40FreePublicEducationRight false = false := rfl
example : section41ReligiousAndMoralEducationRight true true false = false := rfl
example : section42PrivateSchoolChoiceRight true true = true := rfl
example : section43CulturalLifeAndFrenchParticipationRights true = true := rfl
example : section44InformationRight false = false := rfl
example : section45FinancialAssistanceAndSocialMeasuresRight true true true false = false := rfl
example : section46WorkingConditionsComply true true true true false true = false := rfl
example : section46_1HealthfulEnvironmentAndBiodiversityRight true = true := rfl
example : section47SpousalEqualityRight .civilUnion = true := rfl
example : section47JointDirectionAndEducationRequired .other = false := rfl
example : section48ExploitationProtectionRight false true = true := rfl
example : section48FamilyProtectionAndSecurityRight true false false = false := rfl
example : section49CessationAvailable true = true := rfl
example : section49CompensationAvailable true true false = true := rfl
example : section49CompensationAvailable true false true = true := rfl
example : section49CompensationAvailable false true true = false := rfl
example : section49PunitiveDamagesMayBeAwarded true true = true := rfl
example : section49_1PayEquityActExclusive true = true := rfl
example : section49_1CommissionRecourseAvailable true 9 = true := rfl
example : section49_1CommissionRecourseAvailable true 10 = false := rfl
example : section50InterpretationPermitted false true = false := rfl
example : section50_1EqualGuaranteeComplies false = false := rfl
example : section51InterpretationPermitted true false = false := rfl
example : section51InterpretationPermitted true true = true := rfl

end QuebecLaw.CharterRights
