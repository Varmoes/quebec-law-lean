import QuebecLaw.Police.PoliceEthicsHearings

namespace QuebecLaw.Police.PoliceEthicsHearings

example : timelyTabling false 100 30 := by unfold timelyTabling; decide
example : ¬ timelyTabling true 31 0 := by unfold timelyTabling; decide
example : recordedOrPresumedPlea (some (7, .admits)) = .admits := rfl
example : recordedOrPresumedPlea (some (8, .admits)) = .denies := rfl
example : recordedOrPresumedPlea none = .denies := rfl
example : ¬ mayProceedWithoutOfficer True True True False :=
  fun proceeding => proceeding.elim (fun failure => failure.2.2 trivial) id
example : mayProceedWithoutOfficer False False False True := Or.inr trivial
example : ¬ mayAdmitOutsideHearingEvidence False True := fun admitted => admitted.1
example : ¬ tribunalMemberHasInquiryEntitlement .imposeImprisonment True := id
example : ¬ mustReferConviction .finalCanadianDecision True True True :=
  fun referral => referral.2.2 trivial

end QuebecLaw.Police.PoliceEthicsHearings
