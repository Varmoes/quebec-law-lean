import QuebecLaw.LegalAid.RepresentationAndReview

namespace QuebecLaw.LegalAid.RepresentationAndReview

example : committeeMemberHoldsOver True False True False := by
  unfold committeeMemberHoldsOver
  decide

example : ¬ committeeMemberHoldsOver True False False False := by
  unfold committeeMemberHoldsOver
  decide

example : signatureBindsCentre False True .employedLegalProfessional := Or.inr trivial

example : ¬ directorGeneralAppointmentConforms True False := by
  unfold directorGeneralAppointmentConforms
  decide

example : ¬ exclusivityRegulationConforms True True False True := by
  unfold exclusivityRegulationConforms
  decide

example : externalAdvocateRequiredForExpertise True False := by
  unfold externalAdvocateRequiredForExpertise
  decide

example : ¬ contributoryApplicationFeeRequired True True := by
  unfold contributoryApplicationFeeRequired
  decide

example : ¬ financialDisclosureRequired True True := by
  unfold financialDisclosureRequired
  decide

example : eligibilityCertificateCount 2 true = 1 := rfl
example : eligibilityCertificateCount 2 false = 2 := rfl
example : urgentCostRoute true false = none := rfl
example : urgentCostRoute false true = some .applicantRepaysUnderDivisionSixOne := rfl
example : urgentCostRoute false false = some .externalProfessionalRecovers := rfl
example : retroactiveAidNetAmount 150 30 = 120 := rfl

end QuebecLaw.LegalAid.RepresentationAndReview
