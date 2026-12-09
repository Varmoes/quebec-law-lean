namespace QuebecLaw.ProfessionalCode.StatutorySchedules

/-- Schedule I, first list. Orders constituted by special Act. -/
def ordersConstitutedBySpecialAct : List String := [
  "Ordre professionnel des acupuncteurs du Québec",
  "Ordre professionnel des agronomes du Québec",
  "Ordre professionnel des architectes du Québec",
  "Ordre professionnel des arpenteurs-géomètres du Québec",
  "Ordre professionnel des audioprothésistes du Québec",
  "Ordre professionnel des avocats du Québec",
  "Ordre professionnel des chimistes du Québec",
  "Ordre professionnel des chiropraticiens du Québec",
  "Ordre professionnel des comptables professionnels agréés du Québec",
  "Ordre professionnel des dentistes du Québec",
  "Ordre professionnel des denturologistes du Québec",
  "Ordre professionnel des géologues du Québec",
  "Ordre professionnel des huissiers de justice du Québec",
  "Ordre professionnel des infirmières et infirmiers du Québec",
  "Ordre professionnel des ingénieurs du Québec",
  "Ordre professionnel des ingénieurs forestiers du Québec",
  "Ordre professionnel des médecins du Québec",
  "Ordre professionnel des médecins vétérinaires du Québec",
  "Ordre professionnel des notaires du Québec",
  "Ordre professionnel des opticiens d’ordonnances du Québec",
  "Ordre professionnel des optométristes du Québec",
  "Ordre professionnel des pharmaciens du Québec",
  "Ordre professionnel des podiatres du Québec",
  "Ordre professionnel des sages-femmes du Québec",
  "Ordre professionnel des technologues en imagerie médicale, en radio-oncologie et en électrophysiologie médicale du Québec"
]

/-- Schedule I, second list. Orders constituted under the Code. -/
def ordersConstitutedUnderCode : List String := [
  "Ordre professionnel des administrateurs agréés du Québec",
  "Ordre professionnel des conseillers et conseillères d’orientation du Québec",
  "Ordre professionnel des conseillers en ressources humaines et en relations industrielles agréés du Québec",
  "Ordre professionnel des criminologues du Québec",
  "Ordre professionnel des diététistes-nutritionnistes du Québec",
  "Ordre professionnel des ergothérapeutes du Québec",
  "Ordre professionnel des évaluateurs agréés du Québec",
  "Ordre professionnel des hygiénistes dentaires du Québec",
  "Ordre professionnel des infirmières et infirmiers auxiliaires du Québec",
  "Ordre professionnel des inhalothérapeutes du Québec",
  "Ordre professionnel des orthophonistes et audiologistes du Québec",
  "Ordre professionnel de la physiothérapie du Québec",
  "Ordre professionnel des psychoéducateurs et psychoéducatrices du Québec",
  "Ordre professionnel des psychologues du Québec",
  "Ordre professionnel des sexologues du Québec",
  "Ordre professionnel des technologistes médicaux du Québec",
  "Ordre professionnel des technologues professionnels du Québec",
  "Ordre professionnel des technologues en prothèses et appareils dentaires du Québec",
  "Ordre professionnel des traducteurs, terminologues et interprètes agréés du Québec",
  "Ordre professionnel des travailleurs sociaux et des thérapeutes conjugaux et familiaux du Québec",
  "Ordre professionnel des urbanistes du Québec"
]

def listedInScheduleI (orderName : String) : Prop :=
  orderName ∈ ordersConstitutedBySpecialAct ∨ orderName ∈ ordersConstitutedUnderCode

/-- Schedule II. Disclosure of something learned in performing the
office-holder's duties requires legal authorization. -/
def oathOfDiscretionObserved (disclosedInformationLearnedInOffice legallyAuthorized : Prop) :
    Prop :=
  disclosedInformationLearnedInOffice → legallyAuthorized

/-- Exceptions listed in the Repeal Schedule for chapter 43 of the 1973 statutes. -/
def historicalRepealExceptions : List Nat :=
  [192, 193, 195, 196, 199, 200, 201, 203, 204, 205, 207, 208, 209, 211, 212, 213,
    215, 216, 217, 219, 220, 221, 223, 224, 225, 227, 228, 229, 231, 232, 233,
    235, 236, 237, 238, 239, 240, 242, 243, 244, 246, 247, 248, 249, 250, 251,
    252, 253, 254, 255, 256, 257, 258, 259, 260, 261, 262, 263, 264, 266, 268]

/-- The Repeal Schedule concerns the historic consolidation and the version
of 1973 chapter 43 in force on December 31, 1977. -/
def historicalSectionRepealed (sectionNumber : Nat) (belongsToSpecified1973ActVersion
    revisedChapterC26InForce : Prop) : Prop :=
  belongsToSpecified1973ActVersion ∧ revisedChapterC26InForce ∧
    sectionNumber ∉ historicalRepealExceptions

end QuebecLaw.ProfessionalCode.StatutorySchedules
