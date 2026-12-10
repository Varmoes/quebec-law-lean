import QuebecLaw.NationalStudentOmbudsman.Commencement2023

namespace QuebecLaw.NationalStudentOmbudsman.Commencement2023

example : commencementSetByOrder (.wholeSection 17) = some .april1_2023 := by decide
example : commencementSetByOrder (.wholeSection 23) = some .august28_2023 := by decide
example : commencementSetByOrder (.wholeSection 98) = some .august28_2023 := by decide
example : commencementSetByOrder (.wholeSection 92) = none := by decide
example : commencementSetByOrder (.wholeSection 100) = none := by decide
example : commencementSetByOrder (.wholeSection 53) = none := by decide
example : commencementSetByOrder (.paragraph 53 1) = none := by decide
example : commencementSetByOrder (.paragraph 53 2) = some .august28_2023 := by decide
example : commencementSetByOrder (.numberedParagraph 71 3) = none := by decide
example : commencementSetByOrder (.numberedParagraph 71 5) = some .august28_2023 := by decide
example : commencementSetByOrder (.numberedParagraph 79 2) = none := by decide
example : commencementSetByOrder (.numberedParagraph 79 4) = some .august28_2023 := by decide

example : ¬ orderSetsCommencement False (.wholeSection 23) .august28_2023 :=
  fun proof => proof.1

end QuebecLaw.NationalStudentOmbudsman.Commencement2023
