namespace QuebecLaw.CharterRights

inductive PreamblePrinciple where
  | intrinsicRightsAndFreedoms
  | equalWorthDignityAndProtection
  | dignityEqualityAndRightsAsFoundationsOfJusticeLibertyAndPeace
  | frenchAsOfficialCommonAndIntegrationLanguage
  | quebecIntegrationModelDistinctFromCanadianMulticulturalism
  | importanceOfStateLaicity
  | interdependenceOfRightsAndCommonWellBeing
  | collectiveGuaranteeAndProtectionOfRights
  deriving DecidableEq, Repr

def preamblePrinciples : List PreamblePrinciple :=
  [.intrinsicRightsAndFreedoms, .equalWorthDignityAndProtection,
   .dignityEqualityAndRightsAsFoundationsOfJusticeLibertyAndPeace,
   .frenchAsOfficialCommonAndIntegrationLanguage,
   .quebecIntegrationModelDistinctFromCanadianMulticulturalism,
   .importanceOfStateLaicity, .interdependenceOfRightsAndCommonWellBeing,
   .collectiveGuaranteeAndProtectionOfRights]

end QuebecLaw.CharterRights
