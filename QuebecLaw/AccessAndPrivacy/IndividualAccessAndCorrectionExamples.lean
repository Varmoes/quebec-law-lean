import QuebecLaw.AccessAndPrivacy.IndividualAccessAndCorrection

namespace QuebecLaw.AccessAndPrivacy.IndividualAccessAndCorrection

example : structuredReleaseRequired84 true true true true false = false := by decide
example : structuredReleaseRequired84 true true true false false = true := by decide
example : authorizedRecipientReleaseRequired84 true true true false false false = false := by decide
example : feeConditions85 20 20 true false = false := by decide
example : feeConditions85 21 20 true true = false := by decide
example : mayRefuseRelease86_1 true true true .memberOrStaffActingInDuties = false := by decide
example : mayRefuseReleaseOrConfirmation87 true true true true = false := by decide
example : anotherPublicBodyMayWithhold87_1 true true true true false = false := by decide
example : mustRefuseRelease88 true true true true true false = false := by decide
example : bereavementReleasePermitted88_0_1 true true true true true = false := by decide
example : mustRefuseRelease88_1 true true false true = false := by decide
example : mustRefuseCorrection89_1 true true false = true := by decide
example : mayRequestCorrection89 true false false false true = true := by decide
example : bodyMustProveNoCorrectionNeeded90 true true = false := by decide
example : freeCorrectionOutput92 true true = some .attestationOfDeletion := by decide
example : mayDemandTransmission93 true true false true = true := by decide

end QuebecLaw.AccessAndPrivacy.IndividualAccessAndCorrection
