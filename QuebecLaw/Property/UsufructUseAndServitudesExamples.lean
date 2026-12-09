import QuebecLaw.Property.UsufructUseAndServitudes

namespace QuebecLaw.Property

example : article1169MayRenounce true .total = true := rfl
example : article1169CourtSetsNewObligations .partialRenunciation false = true := rfl
example : article1169NewObligationsFactors ⟨true, true, false⟩ = false := rfl
example : article1170OpposableFrom .total .agreement = false := rfl
example : article1170OpposableFrom .partialRenunciation .judicialApplication = true := rfl
example : article1171MayRequireAnnuity true .successiveUsufructuary = true := rfl
example : article1171CourtDeterminesAnnuity false true = true := rfl
example : article1171AnnuityFactors ⟨true, true, true⟩ = true := rfl
example : article1172UseWithinScope true true false = false := rfl
example : article1173OperationPermitted .assignment .silent true true false = false := rfl
example : article1173OperationPermitted .seizure .permits false false false = true := rfl
example : article1174MayUseCommonFacility true true = true := rfl
example : article1175ProductionRepairAndChargesShare true false 20 = .whole := rfl
example : article1175ProductionRepairAndChargesShare false false 20 = .proportional 20 := rfl
example : article1176AdaptedUsufructRuleApplies true true true false = false := rfl
example : article1176AdaptedUsufructRuleApplies true true true true = true := rfl
example : article1177ServitudeStructure .refrainFromOwnershipActs true false true = false := rfl
example : article1177ExtendsTo true = true := rfl
example : article1178AffirmativeObligationPermitted true false = false := rfl
example : article1179Classification true = .discontinuous := rfl
example : article1180Classification false = .unapparent := rfl
example : article1181Established .possessionAlone true = false := rfl
example : article1181Established .law true = true := rfl
example : article1182ServitudeRemainsAttached .servientLand true = true := rfl
example : article1183WritingRequirementsMet ⟨true, true, false, true⟩ = false := rfl
example : article1184DominantOwnerMayUndertakeAtOwnExpense true true = false := rfl
example : article1184MustRestoreFormerCondition true true = true := rfl
example : article1185ReleasedFromWorks true true (.part false) = false := rfl
example : article1185ReleasedFromWorks true true .entireServientLand = true := rfl
example : article1186DominantChangeBarApplies true = true := rfl
example : article1186ServientChangeBarApplies true = true := rfl
example : article1186ServientOwnerMayRelocate true true false = false := rfl
example : article1187ContinuesForEachDominantPortion true = true := rfl
example : article1187ExerciseAfterDominantDivisionPermitted false true false = false := rfl
example : article1188DominantRightsUnaffectedByServientDivision true = true := rfl
example : article1189RedemptionAvailable true true true = false := rfl
example : article1189CourtFixesPrice false true = true := rfl
example : article1189PriceFactors true true false = false := rfl
example : article1190ExclusionPermitted true 30 = true := rfl
example : article1190ExclusionPermitted true 31 = false := rfl

end QuebecLaw.Property
