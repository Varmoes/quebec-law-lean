import QuebecLaw.TaxationAct.Provisions7041To7240

namespace QuebecLaw.TaxationAct.Provisions7041To7240

private def verifiedEdition : Applicability := ⟨True, True⟩

example : monthlyHighTierPayment verifiedEdition 804 67 5 True :=
  ⟨⟨trivial, trivial⟩, trivial, by decide, by decide, by decide, by decide⟩

example : ¬ monthlyHighTierPayment verifiedEdition 804 67 6 True :=
  fun h => (by decide : ¬ (6 ≤ 5)) h.2.2.2.2.1

example : oneTime2021CreditFormula verifiedEdition 101000 400 True True True :=
  ⟨⟨trivial, trivial⟩, trivial, trivial, trivial, by decide⟩

example : educationAssistanceIncentivePortion verifiedEdition 800 1 2 3500 100 True :=
  ⟨⟨trivial, trivial⟩, trivial, by decide, by decide⟩

example : homeRenovationCredit2014 verifiedEdition 18000 2500 True True :=
  ⟨⟨trivial, trivial⟩, trivial, trivial, by decide⟩

example : ¬ laterEcoRenovationAgreementDates verifiedEdition 20190401 True True :=
  fun h => (by decide : ¬ (20190401 < 20190401)) h.2.2.2.2

example : annualizedQuebecPayroll verifiedEdition 3000 1095 1000 :=
  ⟨⟨trivial, trivial⟩, by decide, by decide⟩

example : ¬ additionalInstalmentInterestThreshold verifiedEdition 90 100 (1 / 10) True False True := by
  intro h
  rcases h.2.2.1 with hCorp | hIndividual
  · exact (by decide : ¬ ((90 : Std.Internal.Rat) < 100 * 9 / 10)) hCorp.2
  · exact hIndividual.1

example : lateReturnPenaltyFormula verifiedEdition 15 1000 170 True :=
  ⟨⟨trivial, trivial⟩, trivial, by decide⟩

end QuebecLaw.TaxationAct.Provisions7041To7240
