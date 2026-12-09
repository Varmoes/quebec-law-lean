namespace QuebecLaw.FrenchLanguage

inductive LanguagePreamblePrinciple where
  | frenchAndQuebecIdentity
  | qualityAndInfluenceOfFrench
  | frenchInGovernmentLawAndDailyLife
  | commonLanguageLearningAndIntegration
  | fairnessAndRespectForEnglishSpeakingInstitutionsAndEthnicMinorities
  | firstNationsAndInuitLanguagesAndCultures
  | quebecResponsibilityWithinLaFrancophonie
  | contributionOfNationalCulturesToInternationalCommunity
  | officialAndCommonStatusWithBalanceOfCollectiveAndIndividualRights
  deriving DecidableEq, Repr

def languagePreamblePrinciples : List LanguagePreamblePrinciple :=
  [.frenchAndQuebecIdentity, .qualityAndInfluenceOfFrench, .frenchInGovernmentLawAndDailyLife,
   .commonLanguageLearningAndIntegration,
   .fairnessAndRespectForEnglishSpeakingInstitutionsAndEthnicMinorities,
   .firstNationsAndInuitLanguagesAndCultures, .quebecResponsibilityWithinLaFrancophonie,
   .contributionOfNationalCulturesToInternationalCommunity,
   .officialAndCommonStatusWithBalanceOfCollectiveAndIndividualRights]

end QuebecLaw.FrenchLanguage
