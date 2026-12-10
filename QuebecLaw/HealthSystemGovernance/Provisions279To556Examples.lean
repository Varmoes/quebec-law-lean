import QuebecLaw.HealthSystemGovernance.Provisions279To556

namespace QuebecLaw.HealthSystemGovernance.Provisions279To556

private def verified (label : String) : Context := ⟨fun provision => provision = label⟩

example : midwifeDecisionNotice (verified "282") True 90 :=
  ⟨rfl, trivial, by decide⟩

example : ¬ midwifeDecisionNotice (verified "282") True 91 :=
  fun h => (by decide : ¬ (91 ≤ (90 : Nat))) h.2.2

example : ¬ midwifeDecisionNotice (verified "281") True 90 :=
  fun h => (by decide : "282" ≠ "281") h.1

example : groupedTwoThirdsConsent (verified "337") 8 12 :=
  ⟨rfl, by decide, by decide, by decide⟩

example : privateWatchdogComposition (verified "347") 5 True True True :=
  ⟨rfl, by decide, trivial, trivial, trivial⟩

example : ¬ regionalAccessCommitteeSize (verified "418") 12 True :=
  fun h => (by decide : ¬ (12 ≤ (11 : Nat))) h.2.2.1

example : delegationEffectiveDate (verified "489") True 15 :=
  ⟨rfl, trivial, rfl⟩

example : ¬ privateAgreementAbsoluteNullity (verified "491") True True True :=
  fun h => h.2.2.2 trivial

example : privateAgreementAuditReportRecipient (verified "502") false False True :=
  ⟨rfl, trivial⟩

example : ¬ privateServiceChapterAdaptation (verified "525") True True 523 :=
  fun h => h.2.2.2.2.2 rfl

example : intermediateResourceNumericalRepresentation (verified "542") True 20 100 :=
  ⟨rfl, trivial, by decide, by decide, by decide⟩

example : ¬ intermediateProvisionalAdministrationTerm (verified "545") True True 181 :=
  fun h => (by decide : ¬ (181 ≤ (180 : Nat))) h.2.2.2

end QuebecLaw.HealthSystemGovernance.Provisions279To556
