import QuebecLaw.Police.NaskapiAndCreePolice

namespace QuebecLaw.Police.NaskapiAndCreePolice

example : naskapiOathAdministrator .director = .mayor := rfl
example : creeRegionalOathAdministrator .director = .creeNationGovernmentChair := rfl
example : ¬ naskapiBylawMaySetStandard .medical True := fun prohibited => prohibited trivial
example : ¬ naskapiAgreementBylawApproved .kativikRegionalGovernment True False :=
  fun approval => approval.2
example : naskapiClassifiedTerritory (.categoryIII false) = false := rfl
example : .abolishOujeBougoumouForce ∈ regionalTransitionEffects true := by
  unfold regionalTransitionEffects
  decide
example : mayExerciseCreeJurisdictionOnWaters ⟨True, True, False, True, 3000, 1500, False⟩ :=
  ⟨trivial, trivial, id, trivial, fun distances => (by decide : ¬ 3000 < 3000) distances.1⟩
example : ¬ mayExerciseCreeJurisdictionOnWaters ⟨True, True, False, True, 4000, 1750, False⟩ :=
  fun authority => authority.2.2.2.2 ⟨by decide, by decide⟩
example : mayExerciseCreeJurisdictionOnWaters ⟨True, True, False, True, 4000, 1750, True⟩ :=
  ⟨trivial, trivial, id, trivial, fun _ => trivial⟩
example : ¬ sharedServicesAgreementMayAlterSureteJurisdiction .radissonAsOf20071114 := id

end QuebecLaw.Police.NaskapiAndCreePolice
