import QuebecLaw.CivilProcedure.HagueServiceGeneralClauses

namespace QuebecLaw.CivilProcedure.HagueService

example : article17ExtrajudicialTransmissionAvailable true false true = false := rfl
example : article18OtherAuthorityDesignationAvailable true false = false := rfl
example : article18DirectCentralAuthorityRequestAvailable true = true := rfl
example : article18MultipleCentralAuthoritiesAvailable true = true := rfl
example : article19InternalTransmissionMethodPreserved true true false = false := rfl
example : article20InterStateWaiverAvailable 2 .duplicateCopiesArticle3Paragraph2 = true := rfl
example : article20InterStateWaiverAvailable 3 .other = false := rfl
example : article21MustNotifyDutchForeignMinistry true .article6CertificateAuthority true = true := rfl
example : article21MustNotifyDutchForeignMinistry true .article8And10Opposition false = false := rfl
example : article21NotificationTimingAvailable true = true := rfl
example : article22EarlierArticleReplaced .hague1905 true 7 = true := rfl
example : article22EarlierArticleReplaced .hague1954 true 8 = false := rfl
example : article23EarlierRulePreserved .hague1954 24 true false = false := rfl
example : article23EarlierRulePreserved .hague1905 23 true true = true := rfl
example : article24SupplementaryAgreementApplies true true = false := rfl
example : article25OtherConventionPreserved true true false = true := rfl
example : article26StateMaySign false = false := rfl
example : article26RatificationDepositCompliant true false = false := rfl
example : article27EffectiveDay .thirdRatificationDeposit 10 = 70 := rfl
example : article27EffectiveDay .laterSignatoryRatificationDeposit 11 = 71 := rfl
example : article28AccessionAvailable true false true = false := rfl
example : article28ObjectionBlocksAccession false true = false := rfl
example : article28AccessionEffectiveDate true true 30 = none := rfl
example : article28AccessionEffectiveDate true false 30 = some 30 := rfl
example : article29InitialExtensionEffectiveDate .signature true 50 = some 50 := rfl
example : article29LaterExtensionEffectiveDay 50 = 110 := rfl
example : article30CycleLengthYears = 5 := rfl
example : article30CycleAnchor 40 = 40 := rfl
example : article30DenunciationQualifies true false = false := rfl
example : article30TacitRenewal false = true := rfl
example : article30DenunciationAffects true false true = false := rfl
example : article31DutchForeignMinistryMustNotify .article30Denunciations false true = true := rfl

example : finalClauseAuthenticLanguages = [.english, .french] := rfl
example : finalClauseDepositAndTransmissionCompliant true false = false := rfl

end QuebecLaw.CivilProcedure.HagueService
