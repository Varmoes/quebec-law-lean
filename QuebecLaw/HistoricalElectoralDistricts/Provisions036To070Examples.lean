import QuebecLaw.HistoricalElectoralDistricts.Provisions036To070

namespace QuebecLaw.HistoricalElectoralDistricts.Provisions036To070

private def verified : HistoricalApplicability := ⟨True⟩

example : publishedDivisionListInForce verified True True False :=
  ⟨trivial, trivial, trivial, id⟩

example : ¬ publishedDivisionListInForce verified True True True :=
  fun h => h.2.2.2 trivial

example : generalElectionEnumerationAndPolling verified True True True False
    true false true 6 1 :=
  ⟨trivial, trivial, trivial, trivial, rfl, rfl⟩

example : generalElectionEnumerationAndPolling verified True True False True
    false false false 8 0 :=
  ⟨trivial, trivial, trivial, trivial, rfl, rfl⟩

example : partyConsentRequired True 0 20 100 :=
  ⟨trivial, Or.inr ⟨by decide, by decide, by decide⟩⟩

example : ¬ partyConsentRequired True 11 19 100 := by
  simp [partyConsentRequired]

example : ¬ byElectionRedistributionAllowed (Party := Unit) verified True True True
    (fun _ => True) (fun _ => False) :=
  fun h => h.2.2.2.2 () trivial

example : ¬ annualReportsAndTabling verified True True True True 16 :=
  fun h => (by decide : ¬ 16 ≤ 15) h.2.2.2.2.2

example : ¬ tablingReplacesBudgetApproval ⟨False⟩ True True :=
  fun h => h.1

end QuebecLaw.HistoricalElectoralDistricts.Provisions036To070
