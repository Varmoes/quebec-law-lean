import QuebecLaw.CivilProcedure.RecusationAndIncidentalProceedings

namespace QuebecLaw.CivilProcedure

example : article202ListedGround (.judgeOrSpouseRelatedOrConnectedToPartyOrLawyer 4) = true := rfl
example : article202ListedGround (.judgeOrSpouseRelatedOrConnectedToPartyOrLawyer 5) = false := rfl
example : article203JudgeDisqualified true = true := rfl
example : article204TimingRequirementMet (.noStatement false) = false := rfl
example : article204OralApplicationRequirementsMet true false = false := rfl
example : article205DecisionEffect false = .judgeRemainsSeized := rfl
example : article206MayChangeWithoutPriorCourtAuthorization true false false (.amendment true) =
    false := rfl
example : article207ChangeEffect true false false = .waitForOppositionPeriod := rfl
example : article207ChangeEffect true true false = .submitContestedChangeToCourt := rfl
example : article208CourtMayAuthorizeInformalChange true false = false := rfl
example : article209DecisionTiming true false = some .deferUntilMeritsJudgment := rfl
example : article210OrdinaryConsolidationPermitted true false true = false := rfl
example : article211AppealAnchor true = .dateOfJudgmentEndingProceedingRenderedAtHearing := rfl
example : article212StayContinues true false = false := rfl
example : article213TotalDiscontinuanceEffective true false false true = true := rfl
example : article214RemainingPlaintiffMayContinue true = true := rfl
example : article215TenderDocumentationMet true (.moneyOrSecurity true false) = false := rfl
example : TrustCompanyTenderDepositFacts.article216RequirementsMet ⟨true, true, false, true⟩ =
    false := rfl
example : article217DeclarationMeetsRequirements true true (.mandatary true false) = false := rfl
example : article218Effect false .unanswered true = .acceptanceWithQualificationsPresumed := rfl
example : article218CourtMayRelieveDefault true true = false := rfl
example : article219CourtMayEnterJudgmentAgainstAcquiescingDefendants true false = false := rfl

end QuebecLaw.CivilProcedure
