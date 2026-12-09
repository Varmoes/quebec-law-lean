import QuebecLaw.Obligations.ExtinctionAndRestitution

namespace QuebecLaw.Obligations

example : article1689PresumedRelease .solidaryDebtor true false = .releaseOfAllDebtors := rfl
example : article1689PresumedRelease .debtor true true = .noPresumedRelease := rfl
example : article1690ReleaseExtent 40 = 40 := rfl
example : article1690InsolvencyShareBearer true = .creditor := rfl
example : article1691PriorityOrHypothecRenunciationPresumesDebtRelease = false := rfl

example : article1692OtherSuretyDischarge 45 = 45 := rfl
example : article1692ReleasePaymentCredit false 100 45 = 0 := rfl
example : article1692ReleasePaymentCredit true 100 45 = 45 := by decide

example : (Article1693ImpossibilityFacts.mk true false false false).releasesDebtor =
    true := rfl
example : (Article1693ImpossibilityFacts.mk true true false false).releasesDebtor =
    false := rfl
example : (Article1693ImpossibilityFacts.mk true true true false).releasesDebtor = true := rfl
example : (Article1693ImpossibilityFacts.mk true true true true).releasesDebtor = false := rfl
example : article1694RestitutionTriggered true true = true := rfl
example : article1694RemainingCreditorPerformanceLimit 20 = 20 := rfl

example : article1695AcquisitionRelease 1000 700 400 = 300 := by decide
example : article1695AcquisitionRelease 1000 100 400 = 400 := by decide
example : article1695AcquisitionRelease 1000 1100 400 = 0 := by decide
example : article1695ValueReceivedDischarges true 500 400 25 75 = true := by decide
example : article1695ValueReceivedDischarges false 500 400 25 75 = false := by decide
example : article1695ValueReceivedDischarges true 499 400 25 75 = false := by decide
example : article1696PresumesCreditorAcquired true false = true := rfl
example : article1696PresumesCreditorAcquired false false = false := rfl

example : article1697MaySeekJudicialAcquittance true true = true := rfl
example : article1697JudgmentStandsAsAcquittance true = true := rfl
example : article1698ReleasesSuretiesAndOtherWarrantors true = true := rfl
example : article1699OrdinaryRestitutionApplies (some .receivedWithoutRightOrInError) =
    true := rfl
example : article1699MayAdjustOrRefuseRestitution false = false := rfl
example : article1700Mode false = .inKind := rfl
example : article1700Mode true = .byEquivalenceValuedAtReceipt := rfl

end QuebecLaw.Obligations
