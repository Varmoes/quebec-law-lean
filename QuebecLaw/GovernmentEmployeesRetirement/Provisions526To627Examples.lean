import QuebecLaw.GovernmentEmployeesRetirement.Provisions526To627

namespace QuebecLaw.GovernmentEmployeesRetirement.Provisions526To627

private def verified : Applicability := ⟨True⟩

example : legacyFactorEightyPension verified True 12 714 246 :=
  ⟨trivial, trivial, by decide, by decide, by decide⟩

example : ¬ legacyFactorEightyPension verified True 12 707 253 :=
  fun h => (by decide : ¬ 59 * 12 ≤ 707) h.2.2.2.1

example : legacyOneThirdPercentReduction verified True True True 7 700 :=
  ⟨trivial, trivial, trivial, trivial, by decide⟩

example : historicalEmployeeTransferShare verified .en 25 100 :=
  ⟨trivial, by decide⟩

example : ¬ historicalEmployeeTransferShare verified .fr 25 100 :=
  fun h => (by decide : ¬ 100 * 25 = 30 * 100) h.2

example : ¬ participantOffsetPayment verified True True True True 61 100 100 :=
  fun h => (by decide : ¬ 61 ≤ 60) h.2.2.2.2.2.1

example : specialMeasureRegulationSafeguards verified True True 30 12 :=
  ⟨trivial, trivial, trivial, by decide, by decide⟩

example : age71PaymentTiming verified True false 100 120 100 :=
  ⟨trivial, trivial, by decide⟩

example : ¬ age71PaymentTiming verified True true 100 120 100 :=
  fun h => (by decide : ¬ 100 = 120) h.2.2

example : contributionInterestStart verified .qualifyingTransfer 30 10 20 30 :=
  ⟨trivial, rfl⟩

example : ¬ planInformationDisclosureGate verified True True True False False False True :=
  fun h => h.2.2.1.elim (fun hh => hh.2 trivial) (fun hh => hh.1)

example : ¬ pre1991RulesContinue ⟨False⟩ True False :=
  fun h => h.1

end QuebecLaw.GovernmentEmployeesRetirement.Provisions526To627
