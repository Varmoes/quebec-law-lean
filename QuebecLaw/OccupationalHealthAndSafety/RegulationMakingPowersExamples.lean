import QuebecLaw.OccupationalHealthAndSafety.RegulationMakingPowers

namespace QuebecLaw.OccupationalHealthAndSafety

example : section223AuthorityParagraph .sexualViolencePreventionAndCessation = ⟨9, [1]⟩ := rfl
example : section223AuthorityParagraph .preventionProgramAndActionPlanProcedure = ⟨17, [1]⟩ :=
  rfl
example : section223AuthorityParagraph .disclosureExemptionInformation = ⟨21, [6, 1]⟩ := rfl
example : section223AuthorityParagraph .labelAndDataSheetContentsOnExemption = ⟨21, [6, 2]⟩ :=
  rfl
example : section223AuthorityParagraph .documentMediaAndTransmission = ⟨40, [1]⟩ := rfl
example : section223RepealedParagraphs = [⟨5, []⟩, ⟨21, [3]⟩, ⟨21, [7]⟩] := rfl
example : section223LabelStandardSubparagraph .labelSubstitution = 'd' := rfl
example : section223DataSheetStandardSubparagraph .formOrAccessibleReproduction = 'b' := rfl
example : section223GeneralBuildingStandardsScope true = false := rfl
example : section223ExemptBuildingStandardsScope true true false = false := rfl
example : section223ExemptBuildingStandardsScope true true true = true := rfl
example : section223SmallEstablishmentPowerApplies 19 = true := rfl
example : section223SmallEstablishmentPowerApplies 20 = false := rfl
example : section223MeasuringDevicePowerApplies false true false = false := rfl
example : section223MayVaryByClass .constructionSites = true := rfl
example : section223MaySpecifyVariableApplicationPeriods false = false := rfl
example : section223ConformityReferencePermitted .homologation true = true := rfl
example : section223_1AuthorityParagraph .designatedBodyProceduralRulesAndContestationPeriod = 4 :=
  rfl
example : section224GovernmentSubmissionRequired true = true := rfl
example : section224GovernmentApprovalPermitted true true = true := rfl
example : section225GovernmentMaySubstitute false = false := rfl
example : section225GovernmentDraftRepublishingRequired true false = false := rfl
example : section225GovernmentDraftRepublishingRequired true true = true := rfl
example : section225DraftNoticeTimingComplies 59 = false := rfl
example : section225DraftNoticeTimingComplies 60 = true := rfl
example : section225EffectiveDate 100 none = 110 := rfl
example : section225EffectiveDate 100 (some 120) = 120 := rfl

end QuebecLaw.OccupationalHealthAndSafety
