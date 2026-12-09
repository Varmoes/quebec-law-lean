namespace QuebecLaw.Interpretation

inductive ReservedParliamentaryAction where
  | repealStatute
  | revokeConferredPowerPrivilegeOrAdvantage
  | restrictConferredPowerPrivilegeOrAdvantage
  | modifyConferredPowerPrivilegeOrAdvantage

def section11ParliamentaryPowerReserved
    (_action : ReservedParliamentaryAction) (publicInterestRequires : Bool) : Bool :=
  publicInterestRequires

inductive RepealSaving where
  | exerciseAcquiredRight
  | prosecuteCommittedInfringement
  | imposeIncurredPenalty
  | continueInstitutedProceeding

def section12SavingApplies (_saving : RepealSaving) (actOrAuthorizedRegulationsRepealed : Bool) :
    Bool :=
  actOrAuthorizedRegulationsRepealed

inductive LegislativeTransition where
  | continueOfficeAsAppointedUnderNewProvisions
  | continueLegalPersonUnderNewProvisions
  | continueInstitutedProceedingUnderNewProvisions
  | prosecuteCommittedInfringementUnderNewProvisions
  | completeBegunPrescriptionUnderNewProvisions

def section13TransitionApplies (transition : LegislativeTransition)
    (legislativeProvisionReplacedOrConsolidated newProvisionsApplicable : Bool) : Bool :=
  legislativeProvisionReplacedOrConsolidated &&
    match transition with
    | .continueOfficeAsAppointedUnderNewProvisions | .continueLegalPersonUnderNewProvisions => true
    | _ => newProvisionsApplicable

inductive InstrumentTransition where
  | continuesAndDeemedMadeUnderNewProvisions
  | outsideSaving
  deriving DecidableEq

/-- Assess consistency over the particular part of an instrument at issue. -/
def section13InstrumentTransition
    (madeUnderReplacedOrConsolidatedProvision consistentWithNewProvisions : Bool) :
    InstrumentTransition :=
  if madeUnderReplacedOrConsolidatedProvision && consistentWithNewProvisions then
    .continuesAndDeemedMadeUnderNewProvisions
  else
    .outsideSaving

def section18PublicationComplies
    (reservedAndLaterAssentedToByGovernorGeneralInCouncil publishedInGazette
      subsequentlyPrintedInFirstAnnualCompilationPrintedAfterSignificationOfAssent : Bool) :
    Bool :=
  !reservedAndLaterAssentedToByGovernorGeneralInCouncil ||
    (publishedInGazette &&
      subsequentlyPrintedInFirstAnnualCompilationPrintedAfterSignificationOfAssent)

def section19GazettePublicationExclusivelyFulfilsDuty
    (afterDecember31_1952 statuteRequiresDocumentToBePublishedInStatutes : Bool) : Bool :=
  afterDecember31_1952 && statuteRequiresDocumentToBePublishedInStatutes

end QuebecLaw.Interpretation
