import QuebecLaw.Obligations.PartnershipFormation

namespace QuebecLaw.Obligations

example : (Article2186PartnershipFacts.mk true true true).meetsPartnershipDefinition =
    true := rfl
example : (Article2186PartnershipFacts.mk true true false).meetsPartnershipDefinition =
    false := rfl
example : article2186MeetsAssociationDefinition true false = true := rfl
example : article2186MeetsAssociationDefinition true true = false := rfl

private def contractDate : Std.Time.PlainDate := .ofYearMonthDayClip 2026 11 30
private def indicatedDate : Std.Time.PlainDate := .ofYearMonthDayClip 2026 12 1

example : article2187FormationDate contractDate none = contractDate := rfl
example : article2187FormationDate contractDate (some indicatedDate) = indicatedDate := rfl
example : PartnershipLegalForm.jointStock.recognizedAsLegalPersonUnderArticle2188 =
    true := by decide

example : article2189RegistrationEffect .general true false = some ⟨true, true⟩ := rfl
example : article2189RegistrationEffect .limited false true = some ⟨false, false⟩ := rfl
example : article2189RegistrationEffect .undeclared true true = none := rfl

example : article2191MayCorrectByUpdatingDeclaration .incomplete true true = true := by decide
example : article2191MayCorrectByUpdatingDeclaration .inaccurate true false = false := by decide
example : article2191MayCorrectByUpdatingDeclaration .noneEstablished true true = false :=
  by decide

example : (Article2192CorrectionFacts.mk true true false false false).noBarAsToPerson = true :=
  rfl
example : (Article2192CorrectionFacts.mk true false true true true).noBarAsToPerson = true :=
  rfl
example : (Article2192CorrectionFacts.mk true false true false true).noBarAsToPerson = false :=
  rfl

example : article2193CorrectionEffectiveDate contractDate none = contractDate := rfl
example : article2193CorrectionEffectiveDate contractDate (some indicatedDate) = indicatedDate :=
  rfl
example : article2194UpdateDutyMet true false = false := rfl
example : article2194UpdateDutyMet false false = true := rfl

example : article2195DeclarationEffect true true = ⟨true, true, true⟩ := rfl
example : article2195DeclarationEffect true false = ⟨true, false, true⟩ := rfl
example : article2195DeclarationEffect false true = ⟨false, false, true⟩ := rfl

example : article2196PartnerLiable .partnerOutsideSpecialException .irregular false true =
    true := by decide
example : article2196PartnerLiable .partnerOutsideSpecialException .noneEstablished true true =
    true := by decide
example : article2196PartnerLiable .partnerOutsideSpecialException .irregular false false =
    false := by decide
example : article2196PartnerLiable .specialPartnerOtherwiseNotLiable .irregular true true =
    false := by decide

example : PartnershipLegalForm.limited.mustIndicateFormUnderArticle2197 = true := rfl
example : article2197CourtMayApplyUndeclaredRegime .general true true = true := rfl
example : article2197CourtMayApplyUndeclaredRegime .undeclared true true = false := rfl
example : article2197CourtMayApplyUndeclaredRegime .limited false true = false := rfl

end QuebecLaw.Obligations
