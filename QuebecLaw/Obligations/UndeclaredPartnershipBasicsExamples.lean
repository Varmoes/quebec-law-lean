import QuebecLaw.Obligations.UndeclaredPartnershipBasics

namespace QuebecLaw.Obligations

example : article2250RecognizedFormationBasis .mereIndivision = false := rfl
example : article2250RecognizedFormationBasis .factsClearlyIndicatingIntent = true := rfl
example : article2251InternalRegime false = .adaptedGeneralPartnershipRules := rfl
example : article2252ContributorRetainsOwnershipAgainstThirdPersons true = true := rfl
example : article2252IndivisionBetweenPartners false false true = true := rfl
example : article2253PartnerBoundToThirdPerson false false = false := rfl
example : article2253PartnerBoundToThirdPerson false true = true := rfl
example : article2254DebtAllocation true false = .equalShares := rfl
example : article2254DebtAllocation true true = .solidary := rfl
example : article2255ClauseInopposableToThirdPersons true = true := rfl
example : article2256MayExerciseContractRight true = true := rfl
example : article2256ThirdPersonBoundToAnotherPartner false = false := rfl
example : article2257MaySueSubset true = true := rfl
example : article2257MaySueRemainingOnSameCause true = true := rfl
example : article2257WritingDoesNotBarOpposability true false = false := rfl

end QuebecLaw.Obligations
