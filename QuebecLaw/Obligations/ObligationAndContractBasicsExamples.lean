import QuebecLaw.Obligations.ObligationAndContractBasics

namespace QuebecLaw.Obligations

example : (Article1371ObligationFacts.mk true true true true).meetsEssentials = true := rfl
example : (Article1371ObligationFacts.mk true true true false).meetsEssentials = false := rfl
example : (Article1371ObligationFacts.mk true true false false).meetsEssentials = true := rfl
example : (Article1371ObligationFacts.mk false true false true).meetsEssentials = false := rfl

example : (Article1372ObligationOrigin.mk .contract .subjectToModalities).hasRecognizedSource =
    true := rfl
example : Article1372ObligationOrigin.hasRecognizedSource
    ⟨.otherActOrFact false, .pureAndSimple⟩ = false := rfl
example : Article1372ObligationOrigin.hasRecognizedSource
    ⟨.otherActOrFact true, .pureAndSimple⟩ = true := rfl

example : Article1373PrestationFacts.meetsRequirements
    ⟨.refrainingFromDoingSomething, true, true, false, false⟩ = true := rfl
example : Article1373PrestationFacts.meetsRequirements
    ⟨.doingSomething, true, true, false, true⟩ = false := rfl
example : Article1373PrestationFacts.meetsRequirements
    ⟨.doingSomething, true, true, true, false⟩ = false := rfl
example : Article1373PrestationFacts.meetsRequirements
    ⟨.doingSomething, false, true, false, false⟩ = false := rfl

example : (Article1374PropertyFacts.mk .future true true).meetsRule = true := rfl
example : (Article1374PropertyFacts.mk .future true false).meetsRule = false := rfl
example : (Article1374PropertyFacts.mk .existing false true).meetsRule = false := rfl

example : article1375MeetsGoodFaithDuty .creation true = true := rfl
example : article1375MeetsGoodFaithDuty .performance false = false := rfl
example : article1375MeetsGoodFaithDuty .extinction false = false := rfl

example : article1376Scope .state false = .obligationsBookApplies := rfl
example : article1376Scope .stateBody true = .obligationsBookAppliesSubjectToOtherRules := rfl
example : article1376Scope .otherPublicLegalPerson false = .obligationsBookApplies := rfl

example : article1377RuleRelation none = .generalRulesApply := rfl
example : article1377RuleRelation (some false) = .titleTwoRuleComplementsGeneralRules := rfl
example : article1377RuleRelation (some true) = .titleTwoRuleDepartsFromGeneralRules := rfl

example : (Article1378ContractFacts.mk true true).meetsContractDefinition = true := rfl
example : (Article1378ContractFacts.mk false true).meetsContractDefinition = false := rfl
example : (Article1378ContractFacts.mk true false).meetsContractDefinition = false := rfl

example : article1379ContractType true false = .adhesion := rfl
example : article1379ContractType true true = .mutualAgreement := rfl
example : article1379ContractType false false = .mutualAgreement := rfl

example : article1380ContractType (.reciprocal true) = some .synallagmatic := rfl
example : article1380ContractType (.reciprocal false) = none := rfl
example : article1380ContractType .onePartyObligatedOtherNotObligated = some .unilateral := rfl
example : article1380ContractType .notClassified = none := rfl

end QuebecLaw.Obligations
