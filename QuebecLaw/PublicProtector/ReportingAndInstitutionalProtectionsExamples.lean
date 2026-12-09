import QuebecLaw.PublicProtector.ReportingAndInstitutionalProtections

namespace QuebecLaw.PublicProtector.ReportingAndInstitutionalProtections

example : ¬ mayNotifyGovernmentInWriting True False := fun permitted => permitted.2
example : mayCommentPublicly .ongoingIntervention False True := trivial
example : ¬ mayCommentPublicly .ongoingIntervention True False := id
example : timelyAssemblyTabling false 100 3 := by unfold timelyAssemblyTabling; decide
example : ¬ proceedingsBarredForOfficialAct .employee True True False :=
  fun barred => barred.2.2
example : fineForRecidivism true disclosureOrSection22Fine = ⟨10000, 60000⟩ := rfl
example : compulsionBarred .deputyPublicProtector .documentProduction False True := trivial
example : publicationCivilActionBarred .wholeReport True True False :=
  ⟨trivial, trivial, trivial⟩
example : ¬ publicationCivilActionBarred .summary True True False := fun barred => barred.2.2

end QuebecLaw.PublicProtector.ReportingAndInstitutionalProtections
