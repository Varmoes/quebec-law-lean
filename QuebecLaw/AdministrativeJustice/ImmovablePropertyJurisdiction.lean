namespace QuebecLaw.AdministrativeJustice.ImmovablePropertyJurisdiction

/-- The expropriation, preparatory work, reserve and transfer events in paragraph 4. -/
inductive ExpropriationEvent where
  | expropriation
  | preparatoryWork
  | reserve
  | transferByOperationOfLaw
  deriving DecidableEq

/-- Relief specifically named in the Expropriation Act route. -/
inductive ExpropriationRelief where
  | indemnityOrDamages (event : ExpropriationEvent)
  | marketValueOfLotOfferedInReconveyance
  deriving DecidableEq

/--
The statutory basis and, where stated in Schedule II, the required object of proceedings.
Each constructor assumes the proceedings were formed under its named authority.
-/
inductive Route where
  | landUsePlanning117point7
  | assemblyEthics20AcquisitionPriceOrIndemnity
  | montrealMetropolitan104
  | quebecMetropolitan97
  | municipalPowers74
  | municipalPowers107WatercourseDamageIndemnity
  | expropriationAct (relief : ExpropriationRelief)
  | municipalTaxationChapterX
  | watercourses13DamageAssessment
  | jamesBay45ExpropriationCompensation
  | jamesBay137ExpropriationCompensation
  | jamesBay191point29ExpropriationCompensation
  | montrealCharterScheduleC184
  | montrealCharterScheduleC192
  | quebecCharterScheduleC56
  | quebecCharterScheduleC86
  | saguenayReconstruction13
  | varennes9
  | saintBasileLeGrand9
  | contrecoeur9
  | brownsburgChathamLachuteWentworthNord10
  deriving DecidableEq

/-- Number of the Schedule II paragraph conferring jurisdiction under the archived text. -/
def paragraph : Route → String
  | .landUsePlanning117point7 => "1"
  | .assemblyEthics20AcquisitionPriceOrIndemnity => "2"
  | .montrealMetropolitan104 => "3.3"
  | .quebecMetropolitan97 => "3.4"
  | .municipalPowers74 => "3.5"
  | .municipalPowers107WatercourseDamageIndemnity => "3.6"
  | .expropriationAct _ => "4"
  | .municipalTaxationChapterX => "5"
  | .watercourses13DamageAssessment => "9"
  | .jamesBay45ExpropriationCompensation
  | .jamesBay137ExpropriationCompensation
  | .jamesBay191point29ExpropriationCompensation => "10"
  | .montrealCharterScheduleC184
  | .montrealCharterScheduleC192 => "12"
  | .quebecCharterScheduleC56
  | .quebecCharterScheduleC86 => "13"
  | .saguenayReconstruction13 => "14"
  | .varennes9 => "15"
  | .saintBasileLeGrand9 => "16"
  | .contrecoeur9 => "17"
  | .brownsburgChathamLachuteWentworthNord10 => "18"

/-- Paragraph labels preserved as repealed in both archived editions. -/
def repealedParagraphs : List String :=
  ["3", "3.0.1", "3.1", "3.2", "6", "7", "8", "11"]

/-- A Schedule II route, with applicability of the archived version supplied separately. -/
def jurisdictionUnderScheduleII
    (archivedVersionApplies : Prop) (establishedRoute : Option Route) : Prop :=
  archivedVersionApplies ∧ establishedRoute.isSome = true

end QuebecLaw.AdministrativeJustice.ImmovablePropertyJurisdiction
