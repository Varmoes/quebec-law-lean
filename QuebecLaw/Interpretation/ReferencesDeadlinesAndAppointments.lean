namespace QuebecLaw.Interpretation

def section46_abbreviatedReferenceSufficient (intelligible : Prop) : Prop := intelligible

def section47_designatedForm {Form : Type} (formsInAnnexes : Nat → Option Form)
    (numberUsedInAct : Nat) : Option Form :=
  formsInAnnexes numberUsedInAct

def section48_variantDoesNotCauseNullity (variantPreservesMeaning : Prop) : Prop :=
  variantPreservesMeaning

def section49_tenseDoesNotDisplaceApplication (otherwiseApplies : Prop) : Prop := otherwiseApplies

def section50_presentTenseAloneEstablishesDeclaratoryOrRetroactiveEffect : Prop := False

inductive LegislativeModal where
  | shall | must | may

inductive LegislativeEffect where
  | imperative | permissive
  deriving DecidableEq

def section51_effectOfModal : LegislativeModal → LegislativeEffect
  | .shall | .must => .imperative
  | .may => .permissive

def section52_extensionRequired (expiresOnHoliday expiresOnSaturday registrationOfRightAtRegistry :
    Prop) : Prop :=
  expiresOnHoliday ∨ (expiresOnSaturday ∧ registrationOfRightAtRegistry)

def section52_nextFollowingWorkingDay (workingDay : Nat → Prop)
    (originalDeadline extendedDeadline : Nat) : Prop :=
  originalDeadline < extendedDeadline ∧ workingDay extendedDeadline ∧
    ∀ date, originalDeadline < date → date < extendedDeadline → ¬ workingDay date

def section53_masculineIncludesBothSexes (contraryIntentEvidentInContext : Prop) : Prop :=
  ¬ contraryIntentEvidentInContext

def section54_singularExtendsToSeveral (sameKind contextPermitsExtension : Prop) : Prop :=
  sameKind ∧ contextPermitsExtension

def section54_pluralExtendsToOne (contextPermitsApplication : Prop) : Prop :=
  contextPermitsApplication

def section55_appointmentPowerIncludesRemoval (hasRightOfAppointment : Prop) : Prop :=
  hasRightOfAppointment

def section55_advanceAppointmentRequirements
    (authorizedByActOrProvision commencementAfterAssent : Prop)
    (appointmentDate commencementDate effectiveDate : Nat) : Prop :=
  authorizedByActOrProvision ∧ commencementAfterAssent ∧
    appointmentDate < commencementDate ∧ commencementDate ≤ appointmentDate + 30 ∧
    effectiveDate = commencementDate

def section55_proclamationOrOrderAppointmentRestriction
    (commencementByProclamationOrOrder : Prop) (proclamationOrOrderDate appointmentDate : Nat) :
    Prop :=
  commencementByProclamationOrOrder → proclamationOrOrderDate ≤ appointmentDate

def section55_regulationsMayBeMadeAndPublishedBeforeCommencement
    (regulationContemplatedByActOrProvision commencementAfterAssent : Prop) : Prop :=
  regulationContemplatedByActOrProvision ∧ commencementAfterAssent

def section55_ministerMayAcceptResignation
    (civilServantOrEmployee ministerHeadsTheirDepartment : Prop) : Prop :=
  civilServantOrEmployee ∧ ministerHeadsTheirDepartment

def section55_1_priorCaseMayBeConcluded
    (exercisedAdjudicativeFunctions appointedToOfficeRequiringExclusiveFunctions
      alreadySeizedOfCaseAtAppointment : Prop) : Prop :=
  exercisedAdjudicativeFunctions ∧ appointedToOfficeRequiringExclusiveFunctions ∧
    alreadySeizedOfCaseAtAppointment

def section55_1_noRemunerationOrAuthorization
    (concludesPriorCaseUnderSection noRemuneration noAuthorizationRequired : Prop) : Prop :=
  concludesPriorCaseUnderSection → noRemuneration ∧ noAuthorizationRequired

end QuebecLaw.Interpretation
