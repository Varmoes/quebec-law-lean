import QuebecLaw.AccessAndPrivacy.RequestProcedure

namespace QuebecLaw.AccessAndPrivacy.RequestProcedure

example : ¬ requestReceivable False := id

example : identificationAssistanceRequired True True := Or.inr trivial

example : promptTransmissionRequired .technological True True :=
  ⟨trivial, trivial, trivial⟩

example : oralRequestAdviceRequired .oral ∧ ¬ decisionEligibleByFormForReview .oral :=
  ⟨rfl, id⟩

example : receiptNoticeRequired .paper ∧
    ¬ receiptNoticeSatisfiesSection46 ⟨True, True, True, True, False⟩ :=
  ⟨trivial, fun notice => notice.2.2.2.2⟩

example : regularResponsePeriodDays = 20 := rfl

example : extensionMeetsSection47 10 True True True :=
  ⟨trivial, trivial, trivial, by decide⟩

example : ¬ extensionMeetsSection47 11 True True True :=
  fun extension => (by decide : ¬ 11 ≤ maximumExtensionDays) extension.2.2.2

end QuebecLaw.AccessAndPrivacy.RequestProcedure
