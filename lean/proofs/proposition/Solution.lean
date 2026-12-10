-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Arith.CubeRecursionFamily

theorem wishpool_solution : wishpool_target_prop := by
  intro t
  have h := D5.S3.Arith.CubeRecursionFamily.result t
  rcases h with ⟨hdegree, _, _, hchart, hconjugacy, horbits⟩
  exact ⟨hdegree, hchart, hconjugacy, horbits⟩
