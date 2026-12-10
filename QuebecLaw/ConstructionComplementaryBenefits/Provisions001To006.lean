namespace QuebecLaw.ConstructionComplementaryBenefits.Provisions001To006

inductive ConstructionAdministratorName where
  | officeDeLaConstructionDuQuebec
  | commissionDeLaConstructionDuQuebec
  deriving DecidableEq

inductive PensionAdministratorName where
  | regieDesRentesDuQuebec
  | retraiteQuebec
  deriving DecidableEq

/-- R-15, s. 1(a) and the note implementing 1986, c. 89, s. 50. -/
def constructionAdministratorName (verifiedApplicableVersion contextRequiresDifferentMeaning : Prop)
    (dateYYYYMMDD : Nat) (name : ConstructionAdministratorName) : Prop :=
  verifiedApplicableVersion ∧ ¬ contextRequiresDifferentMeaning ∧
    name = (if dateYYYYMMDD < 19870101 then .officeDeLaConstructionDuQuebec
      else .commissionDeLaConstructionDuQuebec)

/-- R-15, s. 1(b) and the note implementing 2015, c. 20, s. 61. -/
def pensionAdministratorName (verifiedApplicableVersion contextRequiresDifferentMeaning : Prop)
    (dateYYYYMMDD : Nat) (name : PensionAdministratorName) : Prop :=
  verifiedApplicableVersion ∧ ¬ contextRequiresDifferentMeaning ∧
    name = (if dateYYYYMMDD < 20160101 then .regieDesRentesDuQuebec else .retraiteQuebec)

/-- R-15, s. 2. The construction administrator succeeded the pension administrator by operation of law. -/
def pensionPlanAdministrationSubstitution (verifiedApplicableVersion establishedByConstructionDecree : Prop)
    (dateYYYYMMDD : Nat) : Prop :=
  verifiedApplicableVersion ∧ establishedByConstructionDecree ∧ 19751120 ≤ dateYYYYMMDD

/-- R-15, s. 3. The four classes of assets and contributions assigned to the construction administrator. -/
inductive AdministeredResource where
  | pensionAssetsForEmployeesPreviouslySubjectToConstructionDecree
  | coveredEmployerAndEmployeeContributionsHeldByPensionAdministratorAtSubstitution
  | contributionsToEstablishConstructionPensionPlans
  | complementaryBenefitsAssetsFromCoveredDecreeOrderOrAgreement
  deriving DecidableEq

/-- R-15, s. 3. The resource class is identified by the scope of each statutory paragraph. -/
def constructionAdministratorResourceDuty (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (resource : AdministeredResource)
    (administeredByConstructionAdministrator : AdministeredResource → Prop) : Prop :=
  verifiedApplicableVersion ∧ (19751120 ≤ dateYYYYMMDD → administeredByConstructionAdministrator resource)

/-- R-15, s. 4(a). Covered pending proceedings continue with the substituted party without continuance of suit. -/
def pendingPensionProceedingSubstitution (verifiedApplicableVersion pendingCoveredConstructionPensionCase : Prop)
    (dateYYYYMMDD : Nat) : Prop :=
  verifiedApplicableVersion ∧ pendingCoveredConstructionPensionCase ∧ 19751120 ≤ dateYYYYMMDD

/-- R-15, s. 4(b). Substitution in the designated 7 April 1970 Caisse agreement. -/
def caisseAgreementSubstitution (verifiedApplicableVersion agreementUnderOrderInCouncil1459Of1970 : Prop)
    (dateYYYYMMDD : Nat) : Prop :=
  verifiedApplicableVersion ∧ agreementUnderOrderInCouncil1459Of1970 ∧ 19751120 ≤ dateYYYYMMDD

/-- R-15, s. 5. An entrusted plan continues to be administered whether or not a decree is in force. -/
def entrustedPlanContinuityDuty (verifiedApplicableVersion entrustedComplementaryPlan
    continuesAdministration : Prop) : Prop :=
  verifiedApplicableVersion ∧ (entrustedComplementaryPlan → continuesAdministration)

end QuebecLaw.ConstructionComplementaryBenefits.Provisions001To006
