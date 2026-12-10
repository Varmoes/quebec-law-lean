import QuebecLaw.AccessAndPrivacy.RequestProcessing

namespace QuebecLaw.AccessAndPrivacy.RequestProcessing

example : referralRequired48 false true = true := by decide
example : referralNoticeSufficient48 true true true true true false = false := by decide
example : referralNoticeSufficient48 true true true true false false = true := by decide
example : initialThirdPartyNotice49 20 true true true = true := by decide
example : initialThirdPartyNotice49 21 true true true = false := by decide
example : collectivePublicationComplete49 [true, false, true] = false := by decide
example : deemedThirdPartyConsent49 true false = true := by decide
example : deemedThirdPartyConsent49 false false = false := by decide
example : thirdPartyDecisionNoticeRequired49 true false = false := by decide
example : writtenDecisionNoticeSufficient49 15 true true false = false := by decide
example : accessDecisionExecutory49 true false = false := by decide
example : decisionExplanationSufficient50 true true true true false = false := by decide
example : writtenDecisionSufficient51 ⟨true, true, false, false, false, false, true⟩ =
    true := by decide
example : deemedDenial52 true false = true := by decide
example : reviewAvailableFromDelay52 false true false = false := by decide
example : preservationRequired52_1 true true = true := by decide
example : protectionResponsibility52_2 true true = true := by decide

end QuebecLaw.AccessAndPrivacy.RequestProcessing
