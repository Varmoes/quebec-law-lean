import QuebecLaw.Referendum.Appendix2Positions001To088

namespace QuebecLaw.Referendum.Appendix2SupplementEarly

open QuebecLaw.Referendum.Appendix2Positions001To088 (Applicability)

inductive SourceEdition where
  | french
  | english
  deriving DecidableEq, Repr

/-- Location descriptions refer to the edition underlying the printed
adaptation. A quoted phrase without a numbered locus needs a verified target. -/
inductive Locus where
  | quotedOccurrence
  | paragraph (number : Nat)
  | subparagraph (number : Nat)
  | subparagraphIn (paragraphNumber subparagraphNumber : Nat)
  | printedLines (first last : Nat)
  deriving DecidableEq, Repr

inductive Amendment where
  | replace (locus : Locus) (original replacement : String)
  | deleteParagraph (number : Nat)
  deriving DecidableEq, Repr

private def bilingualReplacement
    (edition : SourceEdition) (frenchLocus englishLocus : Locus)
    (frenchOriginal frenchReplacement englishOriginal englishReplacement : String) : Amendment :=
  match edition with
  | .french => .replace frenchLocus frenchOriginal frenchReplacement
  | .english => .replace englishLocus englishOriginal englishReplacement

private def quotedReplacement
    (edition : SourceEdition)
    (frenchOriginal frenchReplacement englishOriginal englishReplacement : String) : Amendment :=
  bilingualReplacement edition .quotedOccurrence .quotedOccurrence
    frenchOriginal frenchReplacement englishOriginal englishReplacement

/-- The amendment instructions for 19 Appendix 2 destinations, with
whitespace within quoted phrases normalized to spaces. -/
def amendmentInstructions (edition : SourceEdition) (sectionNumber : Nat) : List Amendment :=
  match sectionNumber with
  | 1 => [bilingualReplacement edition (.subparagraph 5) (.subparagraphIn 1 5)
      "Loi sur la consultation populaire (chapitre C-64.1)" "Loi électorale (chapitre E-3.3)"
      "Referendum Act (chapter C-64.1)" "Election Act (chapter E-3.3)"]
  | 87 => [.deleteParagraph 2]
  | 93 => [quotedReplacement edition
      "au représentant officiel de l’entité autorisée à laquelle"
      "à l’agent officiel du comité national auquel"
      "representative of the authorized entity"
      "agent of the national committee"]
  | 95 => [quotedReplacement edition
      "le représentant officiel de l’entité autorisée à laquelle"
      "l’agent officiel du comité national auquel"
      "official representative of the authorized entity"
      "official agent of the national committee"]
  | 96 => [quotedReplacement edition "le représentant" "l’agent" "representative" "agent"]
  | 97 => [quotedReplacement edition "de l’entité autorisée" "du comité national"
      "authorized entity" "national committee"]
  | 98 => [quotedReplacement edition "l’entité autorisée à laquelle" "le comité national auquel"
      "authorized entity" "national committee"]
  | 99 => [quotedReplacement edition "les entités autorisées" "l’agent officiel"
      "authorized entity" "official agent"]
  | 104 => [quotedReplacement edition "le représentant officiel d’une entité autorisée"
      "l’agent officiel d’un comité national"
      "representative of an authorized entity" "agent of a national committee"]
  | 132 => [bilingualReplacement edition (.paragraph 1) (.paragraph 1)
      "d’un parti à l’échelle de la circonscription"
      ", à l’échelle de la circonscription, d’un parti autorisé représenté à l’Assemblée nationale"
      "party authority at the level of the electoral division"
      "authority, at the level of the electoral division, of an authorized party represented in the National Assembly"]
  | 133 => [quotedReplacement edition "électoral" "référendaire" "an election" "a referendum"]
  | 134 => [
      quotedReplacement edition "partis politiques et des candidats indépendants" "comités nationaux"
        "political parties and independent candidates" "national committees",
      quotedReplacement edition "dépenses électorales" "dépenses réglementées"
        "election expenses" "regulated expenses"]
  | 135 => [bilingualReplacement edition .quotedOccurrence (.printedLines 4 5)
      "des mentions que contiendra" "de la question qui apparaîtra sur"
      "particulars that will be contained in" "question that will appear on"]
  | 137 => [bilingualReplacement edition (.paragraph 2) (.paragraph 2)
      "électorale" "référendaire" "an election period" "a referendum period"]
  | 145 => [bilingualReplacement edition (.paragraph 1) (.paragraph 1)
      "une élection" "un référendum" "an election" "a referendum"]
  | 147 => [
      bilingualReplacement edition (.paragraph 1) (.paragraph 1)
        "de l’élection" "du référendum" "election" "referendum",
      bilingualReplacement edition (.paragraph 2) (.paragraph 2)
        "partis" "comités nationaux" "parties" "national committees"]
  | 186 => [.deleteParagraph 1]
  | 187 => [quotedReplacement edition "partis représentés à l’Assemblée nationale"
      "comités nationaux visés à l’article 184"
      "parties represented in the National Assembly" "national committees referred to in section 184"]
  | 214 => [bilingualReplacement edition (.paragraph 3) (.paragraph 3)
      "l’élection" "le référendum" "election" "referendum"]
  | _ => []

/-- Pure transformation of an already located target fragment. Require
exactly one occurrence, so absent or ambiguous text produces no result. The
caller resolves the printed locus and normalized whitespace separately. -/
def replaceUniqueInFragment (amendment : Amendment) (fragment : String) : Option String :=
  match amendment with
  | .replace _ original replacement =>
      match fragment.splitOn original with
      | [before, after] => some (before ++ replacement ++ after)
      | _ => none
  | .deleteParagraph _ => none

/-- Pure transformation of an already parsed section. The printed paragraph
ordinal is one-based. -/
def deleteListedParagraph (amendment : Amendment) (paragraphs : List String) :
    Option (List String) :=
  match amendment with
  | .deleteParagraph (index + 1) =>
      if index < paragraphs.length then
        some (paragraphs.take index ++ paragraphs.drop (index + 1))
      else none
  | _ => none

/-- A listed instruction can govern only after verifying the compatible
base, controlling referendum law and the target in that edition. -/
def verifiedInstruction (law : Applicability) (edition : SourceEdition)
    (sectionNumber : Nat) (amendment : Amendment) (matchingLocusVerified : Prop) : Prop :=
  law.verifiedCompatibleBaseAndReferendumApplicability ∧ matchingLocusVerified ∧
    amendment ∈ amendmentInstructions edition sectionNumber

end QuebecLaw.Referendum.Appendix2SupplementEarly
