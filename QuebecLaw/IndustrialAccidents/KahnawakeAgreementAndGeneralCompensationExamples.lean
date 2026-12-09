import QuebecLaw.IndustrialAccidents.KahnawakeAgreementAndGeneralCompensation

namespace QuebecLaw.IndustrialAccidents

example : kahnawakeSpecialPlanAgreementQualifies true true true false = false := by decide
example : kahnawakeAgreementOverridesContraryAct true true true = false := by decide
example : kahnawakeImplementationRegulationAuthorized true false = false := by decide
example : kahnawakeAgreementTablingTimely (.resumptionWhenAssemblyNotSitting 30) = true := by decide
example : kahnawakeAgreementTablingTimely (.signatureWhenAssemblySitting 31) = false := by decide
example : kahnawakeAgreementWebsitePostingCompliant true true true true false = false := by decide
example : kahnawakeAgreementWebsitePostingCompliant true true true false false = true := by decide
example : kahnawakeAdministrativeAgreementAuthorized true true = true := by decide
example : grossAndWilfulNegligenceExcludesEmploymentInjury true false false = false := by decide
example : grossAndWilfulNegligenceExcludesEmploymentInjury true true false = true := by decide
example : grossAndWilfulNegligenceExcludesEmploymentInjury true true true = false := by decide

end QuebecLaw.IndustrialAccidents
