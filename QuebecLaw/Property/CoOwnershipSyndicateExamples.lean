import QuebecLaw.Property.CoOwnershipSyndicate

namespace QuebecLaw.Property

example : article1062_declarationBinds 4 4 .signatory := Nat.le_refl _

example : ¬ article1063_useAndEnjoymentPermitted True True False :=
  fun use => use.2.1 trivial

example : article1064_expenseApportionment true .restrictedUseMaintenanceOrOrdinaryRepair =
    .restrictedUseBeneficiaries := rfl

example : article1064_expenseApportionment true .restrictedUseMajorRepairOrReplacement =
    .differentDeclarationApportionment := rfl

example : article1064_1_liabilityInsuranceRequired True True := ⟨trivial, trivial⟩

example : article1065_noticeRequirement True 15 True False .lease :=
  ⟨trivial, Nat.le_refl _, trivial⟩

example : ¬ article1065_noticeRequirement True 16 True False .lease :=
  fun notice => (by decide : ¬ 16 ≤ 15) notice.2.1

example : article1066_interferenceBarred False True := Or.inr trivial

example : article1067_indemnityPayer false = .coOwnersWhoPerformedWork := rfl

example : ¬ article1068_prospectiveRevisionGround True True False True := fun ground => ground.2.2.1

example : ¬ article1068_1_certificateDuties True False False True False :=
  fun duties => (duties trivial).2 trivial

example : ¬ article1068_2_ownerCopyDuty True False := fun duty => duty trivial

example : ¬ article1069_acquirerLiableForAccruedChargesWithInterest True True False :=
  fun liability => liability.2 trivial

example : ¬ article1070_otherPersonalInformationAllowed False := id

example : ¬ article1070_1_coOwnerMayObtainCopies True False := fun permission => permission.2

example : ¬ article1070_1_1_frenchRequired .documentDrawnUpForCoOwner False := id

example : ¬ article1070_2_maintenanceLogRequirements True True True False True :=
  fun requirements => requirements.2.2.2.1

example : article1071_preStudyContribution True 25 5000 := fun _ => rfl

example : ¬ article1071_1_selfInsuranceFundUse False True False True := fun use =>
  use.elim id (fun loss => loss.2.1)

example : ¬ article1072_annualContributionRequirements False True True True True :=
  fun contributions => contributions.1

example : ¬ article1072_1_specialContributionRequiresConsultation True False :=
  fun duty => duty trivial

example : ¬ article1073_prescribedRiskCoveredByOperationOfLaw True True :=
  fun covered => covered.2 trivial

example : ¬ article1074_ownerBreachOpposableToSyndicate := id

example : article1074_1_actionBarred True True .memberOfCoOwnerHousehold := ⟨trivial, trivial⟩

example : ¬ article1074_2_costRecoveryBarred True False True := fun barred => barred.2.2 trivial

example : ¬ article1074_3_syndicateInsurancePrimary True False True := fun primary => primary.2.1

example : ¬ article1075_indemnityUseRequirements True False True True False :=
  fun use => (use.2 trivial).2.2

example : ¬ article1075_1_subrogationBarred .syndicate .coOwner True True False :=
  fun barred => barred.2.2.2.1 trivial

example : article1076_acquiredPrivatePortionEffects True True True := ⟨trivial, trivial, trivial⟩

example : ¬ article1076_1_movableHypothecRequiresPriorGeneralMeetingAuthorization False := id

example : article1077_syndicateLiable True False False True := ⟨trivial, Or.inr (Or.inr trivial)⟩

example : article1078_coOwnerExecutionShare True True 100 2 5 40 :=
  ⟨trivial, trivial, by decide, rfl⟩

example : ¬ article1079_syndicateMaySeekTermination .loanForUse True True False :=
  fun termination => termination.2.2

end QuebecLaw.Property
