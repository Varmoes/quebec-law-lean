import QuebecLaw.CivilProcedure.ClassActionNoticesAndJudgments

namespace QuebecLaw.CivilProcedure

example : ClassActionAuthorizationNotice.meetsOrdinaryRequirements
    ⟨true, true, true, true, true, false, true, true, true⟩ = false := rfl
example : classActionAbbreviatedNoticePermitted true = true := rfl
example : classMemberOptedOut false true = true := rfl
example : protectiveClassNoticeContentsCompliant true true false = false := rfl
example : municipalClaimNoticeByOneClassMemberEffectiveForAll true true = true := rfl
example : lapseApplicationNoticeMeetsArticle583 true true 14 = false := by decide
example : classActionLapsePreventedByFiling true true = true := rfl
example : defendantMayRaiseClassActionPreliminaryException true false = false := rfl
example : representativeMayTakeAuthorizedAct .withdrawPleading true false = false := rfl
example : classRepresentativeAdmissionBindsMembers true = false := rfl
example : classMemberMayVoluntarilyInterveneForPlaintiffs true true = true := rfl
example : classActionExaminationAllowed .witnessOutsideCourtsPresence false = false := rfl
example : classActionExaminationAllowed (.pretrialOrMedical false) true = true := rfl
example : courtMayReviseOrAnnulClassAuthorization false true = false := rfl
example : courtMayModifyOrDivideClassOnOwnInitiative true = true := rfl
example : representativeMayWaiveClassStatus true false = false := rfl
example : substituteMayDeclineConfirmationOfPriorAct true true = true := rfl
example : substituteProtectedFromCostsForUnconfirmedPriorAct true true true = false := rfl
example : ClassSettlementNotice.meetsArticle590 ⟨true, true, true, false⟩ = false := rfl
example : classSettlementTenderAcceptanceOrAcquiescenceValid false true = false := rfl
example : classActionJudgmentBindsMember true (classMemberOptedOut false true) = false := rfl
example : finalClassJudgmentNoticeMeetsArticle591 true true false = false := rfl
example : classMonetaryJudgmentSpecifiesRecoveryMode true none = false := rfl
example : classMonetaryJudgmentSpecifiesRecoveryMode true (some .collective) = true := rfl

end QuebecLaw.CivilProcedure
