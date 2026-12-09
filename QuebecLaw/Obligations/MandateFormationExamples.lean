import QuebecLaw.Obligations.MandateFormation

namespace QuebecLaw.Obligations

example : (Article2130MandateFacts.mk true true true).meetsMandateDefinition = true := rfl
example : (Article2130MandateFacts.mk true true false).meetsMandateDefinition = false := rfl
example : Article2130PowerOfAttorneyObject.writingEvidencingRepresentationPower.bearsDesignation =
    true := rfl

example : article2131ObjectAllowed true .administerAllOrPartOfPatrimony = true := rfl
example : article2131ObjectAllowed false .personalProtection = false := rfl
example : article2131ObjectAllowed true .other = false := rfl

example : Article2132Acceptance.tacitInferredFromSilence.established = true := rfl
example : Article2132Acceptance.notEstablished.established = false := rfl

example : article2133Presumption true false = .presumedGratuitous := rfl
example : article2133Presumption true true = .presumedOnerous := rfl
example : article2133Presumption false false = .noPresumptionUnderArticle2133 := rfl

example : article2134RemunerationBasis true (some .usage) = some .usage := rfl
example : article2134RemunerationBasis false (some .contract) = none := rfl

example : (Article2135PowerFacts.mk .allMandatorsAffairs true false false).actWithinPower =
    true := rfl
example : (Article2135PowerFacts.mk .allMandatorsAffairs false false false).actWithinPower =
    false := rfl
example : (Article2135PowerFacts.mk .allMandatorsAffairs false false true).actWithinPower =
    true := rfl
example : (Article2135PowerFacts.mk (.particularMatter false) true true false).actWithinPower =
    false := rfl

example : (Article2136PowerFacts.mk false false true true true).actWithinPower = true := rfl
example : (Article2136PowerFacts.mk false false true false true).actWithinPower = false := rfl
example : (Article2136PowerFacts.mk false true false false false).actWithinPower = false := rfl

example : article2137ExpressMentionUnnecessary true true true = true := rfl
example : article2137ExpressMentionUnnecessary false true true = false := rfl

end QuebecLaw.Obligations
