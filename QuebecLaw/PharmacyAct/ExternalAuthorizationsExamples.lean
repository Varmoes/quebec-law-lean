import QuebecLaw.PharmacyAct.ExternalAuthorizations

namespace QuebecLaw.PharmacyAct.ExternalAuthorizations

private def applies : Context := ⟨fun _ => True⟩
private def inapplicable : Context := ⟨fun _ => False⟩

example : qualifiesForPermitRoute applies .frenchArchive2026 True True := by
  simp [qualifiesForPermitRoute, applies]

example : ¬ qualifiesForPermitRoute applies .frenchArchive2026 True False := by
  simp [qualifiesForPermitRoute, applies]

example : permitApplicationComplies applies .frenchArchive2026 True True True True True False := by
  simp [permitApplicationComplies, qualifiesForPermitRoute, applies]

example : ¬ permitApplicationComplies applies .frenchTextInEnglishPlaceholder2012
    True True True True True False := by
  simp [permitApplicationComplies, qualifiesForPermitRoute, applies]

example : permitApplicationComplies applies .frenchTextInEnglishPlaceholder2012
    True True True True True True := by
  simp [permitApplicationComplies, qualifiesForPermitRoute, applies]

example : ¬ permitApplicationComplies inapplicable .frenchArchive2026
    True True True True True True := by
  simp [permitApplicationComplies, qualifiesForPermitRoute, inapplicable]

end QuebecLaw.PharmacyAct.ExternalAuthorizations
