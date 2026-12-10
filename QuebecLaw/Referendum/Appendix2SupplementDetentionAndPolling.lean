import QuebecLaw.Referendum.Appendix2Positions089To176

namespace QuebecLaw.Referendum.Appendix2SupplementDetentionAndPolling

open Appendix2Positions089To176 (Applicability)

inductive Language where
  | french
  | english
  deriving DecidableEq, Repr

/-- A location within the applicable historical section. -/
inductive Location where
  | section
  | paragraph (number : Nat)
  | subparagraph (paragraphNumber subparagraphNumber : Nat)
  deriving DecidableEq, Repr

/-- Identifies the phrase by legal role, without translating the archived source strings. -/
inductive Phrase where
  | authorizedParty
  | officialDelegateOfNationalCommittee
  | candidates
  | officialDelegates
  | placesToConsultCandidateList
  | requiresScheduleIVModel
  | candidate
  | officialDelegate
  | election
  | referendum
  | candidateOrMandatary
  | officialDelegateOfEachNationalCommittee
  | requiresScheduleIIIModel
  | nationalCommittees
  | candidatesAndMandataries
  | nationalCommitteeChairsAndDelegates
  | nationalCommittee
  | option
  | political
  | partyOrCandidate
  | optionSubmittedToReferendum
  | partyOrCandidatePromotedByPublicity
  | nationalCommitteeConcerned
  deriving DecidableEq, Repr

inductive Edit where
  | replace (atLocation : Location) (old new : Phrase)
  | deletePhrase (atLocation : Location) (phrase : Phrase)
  | deleteParagraph (number : Nat)
  deriving DecidableEq, Repr

inductive Destination where
  | s276 | s280 | s290 | s293_5 | s302 | s306 | s313 | s317
  | s318 | s319 | s320 | s328 | s334 | s342 | s350 | s352
  deriving DecidableEq, Repr

/-- The listed changes are instructions for the applicable historical base text. -/
def listedEdits (language : Language) : Destination → List Edit
  | .s276 => [.replace .section .authorizedParty .officialDelegateOfNationalCommittee]
  | .s280 => [.deleteParagraph 2]
  | .s290 => [.replace .section .candidates .officialDelegates]
  | .s293_5 => [
      .deletePhrase (.paragraph 1) .placesToConsultCandidateList,
      .deletePhrase (.paragraph 2) .requiresScheduleIVModel]
  | .s302 => [.replace (.paragraph 5) .candidate .officialDelegate]
  | .s306 => [.replace (.paragraph 1) .election .referendum]
  | .s313 => [
      .replace (.paragraph 1) .candidate .officialDelegate,
      .replace (.paragraph 2) .candidates .officialDelegates]
  | .s317 => [.replace .section .candidateOrMandatary .officialDelegate]
  | .s318 => [.replace .section .candidate .officialDelegateOfEachNationalCommittee]
  | .s319 => [.replace .section .candidateOrMandatary .officialDelegate]
  | .s320 => [.deletePhrase (.paragraph 1) .requiresScheduleIIIModel]
  | .s328 => [.replace (.paragraph 2) .candidates .nationalCommittees]
  | .s334 => [.replace .section .candidatesAndMandataries .nationalCommitteeChairsAndDelegates]
  | .s342 => [.replace .section .candidate .nationalCommittee]
  | .s350 =>
      let differingPinpoint := match language with
        | .french => 3
        | .english => 8
      [
        .replace (.paragraph 1) .candidate .nationalCommittee,
        .replace (.subparagraph 1 differingPinpoint) .election .referendum,
        .replace (.subparagraph 1 4) .candidate .option,
        .replace (.subparagraph 1 5) .election .referendum]
  | .s352 => [
      .deletePhrase (.paragraph 1) .political,
      .replace (.paragraph 1) .partyOrCandidate .optionSubmittedToReferendum,
      .replace (.paragraph 2) .partyOrCandidatePromotedByPublicity .nationalCommitteeConcerned]

/-- The section 350 pinpoint needs independent reconciliation of the two archived readings. -/
def applicableEdits (facts : Applicability) (reconciledSection350Reading : Prop)
    (language : Language) (destination : Destination) (edits : List Edit) : Prop :=
  facts.verified ∧ (destination = .s350 → reconciledSection350Reading) ∧
    edits = listedEdits language destination

end QuebecLaw.Referendum.Appendix2SupplementDetentionAndPolling
