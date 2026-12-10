namespace QuebecLaw.FinancialDistribution.RepealSchedules

inductive OriginalProvision where
  | wholeSection (number : Nat)
  | paragraph (sectionNumber paragraphNumber : Nat)
  deriving DecidableEq

def originalConsolidationRepeal (sectionNumber : Nat)
    (inForceOnApril1_1999 revisedChapterCommenced : Prop) : Prop :=
  sectionNumber ≠ 583 ∧ inForceOnApril1_1999 ∧ revisedChapterCommenced

private def april2000Ranges : List (Nat × Nat) :=
  [(14, 16), (18, 25), (33, 39), (41, 57), (66, 69), (73, 157),
   (186, 188), (197, 199), (218, 222), (234, 243), (275, 278), (289, 295),
   (334, 350), (359, 363), (367, 369), (371, 407), (417, 422), (427, 439),
   (444, 502), (507, 509), (511, 542), (544, 567), (569, 571), (574, 576)]

def fullSectionListedForApril2000 (sectionNumber : Nat) : Bool :=
  [12, 27, 29, 30, 60, 71, 191, 192, 230, 249, 250, 298, 300, 301, 317,
   318, 320, 329, 330, 353, 354, 409, 410, 415, 425, 441, 442, 578, 580, 582].contains
    sectionNumber ||
  april2000Ranges.any (fun (first, last) => first ≤ sectionNumber && sectionNumber ≤ last)

def listedForApril2000 : OriginalProvision → Bool
  | .wholeSection number => fullSectionListedForApril2000 number
  | .paragraph sectionNumber paragraphNumber =>
      fullSectionListedForApril2000 sectionNumber ||
      [(13, 1), (233, 2), (256, 3), (274, 1), (274, 2), (288, 2),
       (296, 1), (297, 1), (315, 1), (408, 1), (573, 1)].contains
        (sectionNumber, paragraphNumber)

def april2000UpdateRepeal (provision : OriginalProvision)
    (inForceOnApril1_2000 updateCommenced : Prop) : Prop :=
  listedForApril2000 provision = true ∧ inForceOnApril1_2000 ∧ updateCommenced

def april2003UpdateRepeal (sectionNumber : Nat)
    (inForceOnApril1_2003 updateCommenced : Prop) : Prop :=
  [17, 26, 31, 32].contains sectionNumber = true ∧ inForceOnApril1_2003 ∧ updateCommenced

end QuebecLaw.FinancialDistribution.RepealSchedules
