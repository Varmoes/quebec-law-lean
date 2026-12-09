import QuebecLaw.ResidentialLease.DwellingRent

namespace QuebecLaw.ResidentialLease

example : article1903InstalmentsComply [800, 800, 700] = true := by decide
example : article1903InstalmentsComply [800, 700, 700] = false := by decide
example : article1903InstalmentsComply [800, 900] = false := by decide
example : article1903DueDayComplies false false = false := rfl
example : article1903DueDayComplies false true = true := rfl
example : article1903RentTermsComply false true false [800, 700] = false := rfl

example : (RentDemands.mk 800 700 800 700 false false false).complyWithArticle1904 = true :=
  by decide
example : (RentDemands.mk 800 700 800 701 false false false).complyWithArticle1904 = false :=
  by decide
example : (RentDemands.mk 800 900 800 801 false false false).complyWithArticle1904 = false :=
  by decide
example : (RentDemands.mk 800 900 801 700 false false false).complyWithArticle1904 = false :=
  by decide
example : (RentDemands.mk 800 900 800 700 true false false).complyWithArticle1904 = false :=
  by decide
example : (RentDemands.mk 800 900 800 700 false true false).complyWithArticle1904 = false :=
  by decide

example : (RentDemands.mk 800 700 800 100 false false true).complyWithArticle1904 = false :=
  by decide

example : article1905ClauseWithoutEffect true = true := rfl
example : article1906AdjustmentClauseWithoutEffect .fixedAtMostTwelveMonths true false false =
    true := rfl
example : article1906AdjustmentClauseWithoutEffect .overTwelveMonths true true false =
    true := rfl
example : article1906AdjustmentClauseWithoutEffect .overTwelveMonths true false true =
    true := rfl
example : article1906AdjustmentClauseWithoutEffect .overTwelveMonths true false false =
    false := rfl

example : article1907MayApplyToPerform true = true := rfl
example : (RentDepositForNonperformance.mk true 9 true true true).checkArticle1907 = false :=
  by decide
example : (RentDepositForNonperformance.mk true 10 true true true).checkArticle1907 = true :=
  by decide
example : (RentDepositForNonperformance.mk true 10 true true false).checkArticle1907 = false :=
  by decide

example : article1908MayDeposit (some (.missingPersonalNoticeAfterChange .immovableAlienation))
    true = true := rfl
example : article1908MayDeposit (some .lessorRefusesRent) false = false := rfl
example : article1908MayDeposit none true = false := rfl

example : (RentDepositIssue.uncertainOrMissingPayee true).article1909ReleaseRequired =
    true := rfl
example : (RentDepositIssue.lessorNonperformance true).article1909ReleaseRequired = true := rfl
example : (RentDepositIssue.lessorNonperformance false).article1909CourtMayPermitContinuation =
    true := rfl
example : article1909MayAuthorizeRemittanceToLessee true = true := rfl

end QuebecLaw.ResidentialLease
