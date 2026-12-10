import QuebecLaw.NationalStudentOmbudsman.Commencement2022

namespace QuebecLaw.NationalStudentOmbudsman.Commencement2022

example : originalActAndFirstOrderDate (.wholeSection 92) = some 20220602 := by
  decide

example : originalActAndFirstOrderDate (.paragraph 53 1) = some 20220629 := by
  decide

example : originalActAndFirstOrderDate (.numberedParagraph 71 3) = some 20230915 := by
  decide

example : originalActAndFirstOrderDate (.numberedParagraph 71 2) = none := by
  decide

example : originalActAndFirstOrderDate (.wholeSection 53) = none := by
  decide

end QuebecLaw.NationalStudentOmbudsman.Commencement2022
