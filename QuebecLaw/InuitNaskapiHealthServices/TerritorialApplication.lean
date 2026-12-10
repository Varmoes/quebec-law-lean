namespace QuebecLaw.InuitNaskapiHealthServices.TerritorialApplication

/-- S-4.2, s. 0.2(4). Entire sections excluded in Part IV.3 territory.
Section labels preserve the decimal insertions in the statute. -/
def excludedWholeSections : List String :=
  ["62", "62.1", "63", "64", "65", "65.1", "66", "67", "68", "69", "69.1", "70", "71", "72", "76.12",
   "182.0.2", "182.0.3", "182.0.4", "341", "342", "342.1", "343.0.1", "343.1",
   "348", "350", "351", "354", "355", "356", "357", "358", "360", "361", "361.1", "361.2", "362", "363", "364", "364.1", "365", "366", "366.1", "370.1", "370.2", "370.4", "370.5",
   "370.6", "370.8", "371", "372", "372.1", "377", "377.1", "378", "379", "417.1",
   "417.2", "417.3", "417.4", "417.5", "417.6", "417.7", "417.8", "417.9",
   "417.10", "417.11", "417.12", "417.13", "417.14", "417.15", "417.16",
   "464", "465", "466"]

inductive SectionPortion
  | paragraph (number : Nat)
  | subparagraph (paragraphNumber subparagraphNumber : Nat)
  deriving DecidableEq

/-- S-4.2, s. 0.2(4). Some exclusions are limited to a paragraph or subparagraph. -/
def excludedPortions : List (String × SectionPortion) :=
  [("346", .subparagraph 1 2), ("346", .subparagraph 1 4), ("346", .subparagraph 1 5),
   ("463", .paragraph 3), ("520", .paragraph 2)]

/-- The source section identifies a territory-specific exclusion. Historical
version and transitional applicability are separately verified. -/
def territoryExcludesSection (verifiedPartIV3Territory : Prop) (label : String) : Prop :=
  verifiedPartIV3Territory ∧ label ∈ excludedWholeSections

end QuebecLaw.InuitNaskapiHealthServices.TerritorialApplication
