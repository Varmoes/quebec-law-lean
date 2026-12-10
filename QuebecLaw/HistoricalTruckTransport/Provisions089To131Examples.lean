import QuebecLaw.HistoricalTruckTransport.Provisions089To131

namespace QuebecLaw.HistoricalTruckTransport.Provisions089To131

example : statementVoidedByTimelyProof ⟨True⟩ True True True 72 :=
  ⟨trivial, trivial, trivial, trivial, by decide⟩

example : ¬ carriageBecomesSubjectOnExclusion ⟨True⟩ True 19880113 19880114 :=
  fun h => (by decide : ¬ 19880113 < 19880113) h.2.2.1

example : legacyPermitContinues ⟨True⟩ True False False 19890630 19890501 :=
  ⟨trivial, trivial, id, id, by decide⟩

example : ¬ legacyPermitContinues ⟨True⟩ True False True 19890630 19900101 :=
  fun h => h.2.2.2.1 trivial

example : pendingPermitApplicationDeemedLicenceApplication ⟨True⟩ True True :=
  ⟨trivial, trivial, trivial⟩

example : commissionMustReviewCompliance ⟨True⟩ 1989 :=
  ⟨trivial, Or.inr (Or.inl rfl)⟩

example : ¬ licenceMayIssueInInitialPeriod ⟨False⟩ True True 19880630 :=
  fun h => h.1

end QuebecLaw.HistoricalTruckTransport.Provisions089To131
