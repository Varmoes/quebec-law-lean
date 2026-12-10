import QuebecLaw.LevisCharter.Provisions121To178

namespace QuebecLaw.LevisCharter.Provisions121To178

example : sectorBusinessTaxAvailable ⟨True⟩ True False True True :=
  ⟨trivial, trivial, id, trivial, trivial⟩

example : ¬ propertyTaxDecreaseWithinLimit ⟨True⟩ False 1 2 := fun h => h.2.1

example : transitionCommitteeMembership ⟨True⟩ 7 True True :=
  ⟨trivial, by decide, by decide, trivial, trivial⟩

example : ¬ transitionCommitteeMembership ⟨True⟩ 8 True True :=
  fun h => (by decide : ¬ 8 ≤ 7) h.2.2.1

example : committeeMeetingHasQuorum ⟨True⟩ 4 7 :=
  ⟨trivial, by decide, by decide⟩

example : ¬ committeeMeetingHasQuorum ⟨True⟩ 3 6 :=
  fun h => (by decide : ¬ 6 < 2 * 3) h.2.2

example : informationMustRemainConfidential ⟨True⟩ True True :=
  ⟨trivial, trivial, trivial⟩

example : longCommitmentRequiresAuthorization ⟨True⟩ True True True :=
  ⟨trivial, trivial, trivial, trivial⟩

example : firstPollingDateMatches ⟨True⟩ 20011104 := ⟨trivial, rfl⟩

example : ¬ taxProvisionEffectiveWithinSunset ⟨True⟩ 20220101 :=
  fun h => (by decide : ¬ 20220101 ≤ 20211231) h.2

example : formerSpecialProvisionRepealed ⟨True⟩ True False False 20020101 :=
  ⟨trivial, trivial, id, id, by decide⟩

end QuebecLaw.LevisCharter.Provisions121To178
