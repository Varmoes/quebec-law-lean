import QuebecLaw.Insurers.InsurerScopeAndAuthorization

namespace QuebecLaw.Insurers.InsurerScopeAndAuthorization

example : insurerActivity False True False := Or.inr (Or.inl trivial)

example : businessCorporationControl 5001 False := Or.inl (by decide)

example : significantInterest 1000 0 := Or.inl (by decide)

example : ¬ otherGroupControl True True True True True True True True True :=
  fun control => control.1 trivial

example : ¬ nonMarineActivitiesInQuebec True True := fun activities => activities.2 trivial

example : marineOrSuretyActivitiesInQuebec False True := Or.inr trivial

example : authorizationCapitalEligibility True True True 0 :=
  ⟨trivial, trivial, Or.inl trivial⟩

example : ¬ authorizationCapitalEligibility True True False 4999999 := by
  intro eligible
  rcases eligible.2.2 with exemption | amount
  · exact exemption
  · exact (by decide : ¬ 5000000 ≤ 4999999) amount

example : ¬ ordinaryAuthorizationExemption False False True False True False := by
  intro exempted
  rcases exempted with fund | warranty | broker | plan
  · exact fund
  · exact warranty
  · exact broker.2.1
  · exact plan

end QuebecLaw.Insurers.InsurerScopeAndAuthorization
