namespace QuebecLaw.Jurors.SheriffSummonsForms

/-- The approval form records the source, scope, verification and signature. -/
structure ElectorListApproval (Place District Date Signature : Type) where
  courthouse : Place
  receiptDate : Date
  district : District
  approvalCity : Place
  approvalDate : Date
  sheriffSignature : Signature
  receivedFromChiefElectoralOfficer : Prop
  coversPermanentListForSpecifiedPollingSubdivisions : Prop
  summaryCheckConfirmsElectionAct402 : Prop

def approvalAttestationComplete {Place District Date Signature : Type}
    (approval : ElectorListApproval Place District Date Signature) : Prop :=
  approval.receivedFromChiefElectoralOfficer ∧
    approval.coversPermanentListForSpecifiedPollingSubdivisions ∧
    approval.summaryCheckConfirmsElectionAct402

/-- The schedule displays this panel template twice. Its six headings describe
    the same fields in both renderings. -/
def panelHeadings : List String :=
  ["Numéro de candidat-juré", "Nom du candidat-juré", "Signifiée", "Exempté", "Renvoyé", "Notes"]

structure JurorPanelRow (CandidateNumber Name Note : Type) where
  candidateNumber : CandidateNumber
  candidateName : Name
  served : Bool
  exempted : Bool
  deferred : Bool
  notes : List Note

structure JurorPanel (District Term PanelNumber CandidateNumber Name Note : Type) where
  district : District
  term : Term
  year : Nat
  panelNumber : PanelNumber
  entries : List (JurorPanelRow CandidateNumber Name Note)

structure AnnualDrawing (Place Date Officer Number : Type) where
  courthouseCity : Place
  date : Date
  sheriffOrDeputy : Officer
  superiorCourtClerkOrDeputyPresent : Officer
  drawnNumbers : List Number
  correspondingNamesCount : Nat
  panelsForNextTwelveMonths : Prop
  estimatedFrenchAndEnglishSpeakersDistinguished : Prop

structure PanelPreparation (Place Date PanelNumber Term Note : Type) where
  courthouseCity : Place
  drawingDate : Date
  drawnNames : Nat
  panelNumber : PanelNumber
  term : Term
  carriedFromEarlierSession : Nat
  summonsesNotServed : Nat
  candidatesExemptedReferredOrDeferred : Nat
  candidatesRemaining : Nat
  otherInformation : List Note

/-- The official form declares compliance, while the underlying statute
    determines whether the drawing and preparation were actually compliant. -/
structure DrawingAndPanelMinutes
    (Place District Date Officer Number PanelNumber Term Note Signature : Type) where
  district : District
  annualDrawing : AnnualDrawing Place Date Officer Number
  panelPreparation : PanelPreparation Place Date PanelNumber Term Note
  attestationCity : Place
  attestationDate : Date
  sheriffSignature : Signature
  attestsDrawingAndPreparationConformToJurorsAct : Prop

end QuebecLaw.Jurors.SheriffSummonsForms
