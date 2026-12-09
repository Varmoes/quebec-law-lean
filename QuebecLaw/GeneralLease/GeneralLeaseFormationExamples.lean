import QuebecLaw.GeneralLease.GeneralLeaseFormation

namespace QuebecLaw.GeneralLease

example : Article1851ContractFacts.meetsLeaseDefinition
    ⟨true, .movable, .fixed, true, true⟩ = true := rfl
example : Article1851ContractFacts.meetsLeaseDefinition
    ⟨true, .immovable, .indeterminate, true, false⟩ = false := rfl

example : article1852PublicationRule ⟨true, false, false⟩ .overOneYear =
    .required := rfl
example : article1852PublicationRule ⟨true, false, false⟩ (.atMostOneYear true) =
    .required := rfl
example : article1852PublicationRule ⟨true, false, false⟩ (.atMostOneYear false) =
    .permitted := rfl
example : article1852PublicationRule ⟨false, true, true⟩ .overOneYear = .permitted := rfl
example : article1852PublicationRule ⟨true, true, true⟩ .overOneYear = .required := rfl
example : article1852PublicationRule ⟨false, true, false⟩ .overOneYear = .required := rfl
example : article1852PublicationRule ⟨false, false, false⟩ .overOneYear = .permitted := rfl
example : article1852PublicationRule ⟨true, false, false⟩ .indeterminate =
    .indeterminateDurationNeedsAssessment := rfl
example : article1852OpposableFromLeaseDateUnderSevenDayRule .required (some 7) =
    true := by decide
example : article1852OpposableFromLeaseDateUnderSevenDayRule .required (some 8) =
    false := by decide

example : article1853Presumption .movable true = .loanForUse := rfl
example : article1853Presumption .immovable true = .indeterminateLeaseFromOccupancyAtRentalValue :=
  rfl
example : article1853Presumption .immovable false = .noPresumptionUnderArticle1853 := rfl

example : (Article1854LessorPerformance.mk true true true true).checkArticle1854 = true := rfl
example : (Article1854LessorPerformance.mk true true true false).checkArticle1854 = false := rfl

example : article1855LesseeComplies true false = false := rfl
example : article1855LesseeComplies true true = true := rfl

example : article1856BarsChange true false true = true := rfl
example : article1856BarsChange false true true = false := rfl

example : article1857MayExercise .immovable .visitByProspectiveLesseeOrAcquirer true =
    true := by decide
example : article1857MayExercise .movable .visitByProspectiveLesseeOrAcquirer true =
    false := by decide
example : article1857MayExercise .movable .carryOutWork false = false := rfl

example : article1858WarrantyApplies true = true := rfl
example : article1858NoticePrerequisiteMet true false = false := rfl
example : article1858NoticePrerequisiteMet true true = true := rfl

example : article1859ReparationRule .alsoLesseeOfProperty = .mayBeRequired := rfl
example : article1859ReparationRule .givenUseOrAccessByLessee = .mayBeRequired := rfl
example : article1859ReparationRule .otherThirdPerson = .notRequiredUnderArticle1859 := rfl
example : article1859PreservesOtherRemedies true = true := rfl

end QuebecLaw.GeneralLease
