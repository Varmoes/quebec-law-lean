import QuebecLaw.CivilProcedure.EnforcementAndSeizureExemptions

namespace QuebecLaw.CivilProcedure

example : bailiffFundsHeldInTrustUntilDistribution .seized true = true := rfl
example : enforcementExaminationPermitted true true (.otherPerson true false false) = false :=
  rfl
example : enforcementExaminationArrangementsComply true false true 5 = true := by decide
example : seizureAgainstSuccessionMeetsDebtorDeathDelay true true 9 = false := by decide
example : executionAgainstNowCapablePersonMeetsArticle691 true true true 10 = true := by decide
example : evictionExecutionMeetsArticle692 true true false true 5 = false := by decide
example : abandonedMovableDisposalRoute true false true = some .donateToCharity := rfl
example : article694MovableMayBeExempt (.chosenPersonalObject true) 7001 false = false := by decide
example : article694MovableMayBeExempt .companionAnimal 0 true = true := rfl
example : passengerVehicleExemptFromSeizure true false true false false = false := rfl
example : Article696SecondParagraphProperty.exemptByDefault
    (.qualifyingDeathOrInjuryCompensation true) = false := rfl
example : familyClaimSeizureOfArticle696SecondParagraphPropertyWithinCap true 51 101 = false :=
  by decide
example : exhibitedCulturalPropertyExemptFromSeizure true true true false true = false := rfl
example : weeklySeizureExemptionsApril2026.total 2 = 60831 := rfl
example : seizableIncomeNumerator 100 40 false false = 1800 := rfl
example : seizableIncomeNumerator 100 40 true true = 5000 := rfl
example : selfEmploymentOrForeignEmployerIncomeExemptionsAvailable true false true false =
    false := rfl
example : principalResidenceSeizable .judgmentLegalHypothec 19999 = false := by decide
example : principalResidenceSeizable .other 20000 = true := by decide
example : courtMayReviewBailiffExemptionDecision true true = true := rfl
example : seizureFitsArticle702PropertyClass .immovablePossessedByDebtor = true := rfl
example : seizedFruitsOrProductsOfSoilCountAsMovable = true := rfl
example : movableSeizureMayStart 419 true false false false = false := by decide
example : movableSeizureMayStart 430 true true true false = true := by decide
example : bailiffMayContinueSeizureAfterNine true false = false := rfl

end QuebecLaw.CivilProcedure
