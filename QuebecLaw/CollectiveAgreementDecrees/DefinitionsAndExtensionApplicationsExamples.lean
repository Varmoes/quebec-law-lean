import QuebecLaw.CollectiveAgreementDecrees.DefinitionsAndExtensionApplications

namespace QuebecLaw.CollectiveAgreementDecrees

example : section1DefaultDefinitionsApply true = false := rfl
example : section1AgriculturalExploitation true true = true := rfl
example : section1CertifiedAssociation true false = false := rfl
example : section1EmployersAssociation true true false = false := rfl
example : section1EmployeeAssociation true true true = true := rfl
example : section1Committee true false = false := rfl
example : section1CollectiveAgreement false true false true = false := rfl
example : section1CollectiveAgreement true false false false = true := rfl
example : section1Employer true true = true := rfl
example : section1ProfessionalEmployer true false = false := rfl
example : section1Minister = "Minister of Labour" := rfl
example : section1DecreeWage .pecuniaryCompensationOrBenefit true true = true := rfl
example : section1Employee .artisan .inPartnership = true := rfl
example : section2ExtensionDecreePermitted true .designatedRegionOfQuebec = true := rfl
example : section2ExtensionBinds true true true false = false := rfl
example : section3MayApplyForDecree true = true := rfl
example : section4ApplicationComplies true true false = false := rfl
example : section4SingleDecreeForSeveralAgreementsPermitted true = true := rfl
example : section4_1MinisterMayRequireMaterial true false = false := rfl
example : section4_2ApplicationAdmissible true false = false := rfl
example : section4_2MayDecideInadmissible true true false = false := rfl
example : section5PublicationComplies true true false = false := rfl
example : section5NewspaperNoticeDeadlineComplies true false false 45 = true := rfl
example : section5NewspaperNoticeDeadlineComplies true true false 30 = false := rfl
example : section5NewspaperNoticeDeadlineComplies true true true 30 = true := rfl
example : section6MinisterMayRecommendExtension
    ⟨true, true, true, true, false, true, true, true⟩ = false := rfl
example : section6MinisterMayRecommendExtension
    ⟨true, true, true, true, true, true, true, true⟩ = true := rfl
example : section6_1ProcedureApplies .correctWritingCalculationOrOtherClericalError .section4_2 =
    false := rfl
example : section6_1ProcedureApplies .designateAddOrSubstituteContractingParty .section5 =
    true := rfl
example : section6_1CommitteeBearsNewspaperPublicationAndTranslationCosts = true := rfl
example : section6_2BroaderReviewPermitted .ordinary true true = true := rfl
example : section6_2BroaderRevisionRecommendationPermitted true true false = false := rfl
example : section6_3NonrecommendationNoticeComplies true true false = false := rfl

end QuebecLaw.CollectiveAgreementDecrees
