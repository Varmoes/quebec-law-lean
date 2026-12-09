import QuebecLaw.CivilProcedure.CollocationAndTransitionalReferences

namespace QuebecLaw.CivilProcedure

example : article765ReportNoticeCompliant ⟨true, true, true, true, false⟩ = false := rfl
example : article766SchemeDetailsCompliant ⟨true, true, true, false⟩ = false := rfl
example : article766CollocationOrder.head? = some .bailiffReportCost := rfl
example : article766MustEnterLateAllowedClaimByRank true true = true := rfl
example : article767MustReserveInTrust true true = false := rfl
example : article767ConditionalPaymentRecipient false true true = some .debtor := rfl
example : article767ConditionalPaymentRecipient false false true =
    some .conditionalCreditorsWithInterestObligation := rfl
example : article767InterestDisposition true = .remitToDebtor := rfl
example : article767TermHypothecDue true true = true := rfl
example : article768ProrationRequired true false = false := rfl
example : article768ExpertOpinionRequired true true = true := rfl
example : article768ShareRatio 80 5 20 = some (400, 20) := rfl
example : article769BailiffMayRevise true true = true := rfl
example : article769RevisionFiledAndRenotified true false = false := rfl
example : article770ContestationTimely true 10 = true := rfl
example : article770StayTriggered true .contestedAndSubsequentClaims = true := rfl
example : article771BailiffMustDistributePromptlyAsReported false true = true := rfl
example : article772RequiredDistributionFrequency true = .atLeastMonthly := rfl
example : article773CreditorMayParticipate true true false true = true := rfl
example : article774InterestTerms 15 5 8 = (15, 5) := rfl
example : article774DifferenceClaimBarApplies true true = true := rfl
example : article775ContestAndHoldCompliant true true 16 = false := rfl
example : article775AmountsWithheld true false = true := rfl
example : article776RankOrder.head? = some .executionCosts := rfl
example : article776SupportSpecialPool 11 7 = 4 := rfl
example : article776SupportMinimumMet 4 9 10 = false := rfl
example : article776SupportMinimumMet 4 9 4 = true := rfl
example : article776MarriageOrCivilUnionContractClaimPayable false = false := rfl
example : article776NotifyPayment true = true := rfl
example : article776MayGiveAcquittance true true true false = true := rfl
example : article777MinisterMaySetClerkAdministrationConditions true = true := rfl
example : article778Terminology true .noticeOfExecution .generalWrit = some "avis d’exécution" := rfl
example : article778Terminology false .order .judicialFees = none := rfl
example : article778Terminology false .notice .habeasCorpusWrit = some "habeas corpus order" := rfl
example : article778DeletesTerm .substitutionUnnecessary .generalWrit = true := rfl
example : article778DeletesTerm .order .collectiveActionFrench = false := rfl
example : article782ReferenceReplacement true (some 25) = some 25 := rfl
example : article782ReferenceReplacement false (some 25) = none := rfl

end QuebecLaw.CivilProcedure
