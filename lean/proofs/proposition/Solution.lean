-- trureturing-ref: f756fd7a6fd9869b09ad875b9114a42b6a8d663d
import Target
import D5.S3.Geometry.Projective.CevaCrossRatio

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro m d hd p q hnum hden
  exact CevaCrossRatio.affine_ceva_eq_prod_crossRatios (m := m) (d := d) hd p q hnum hden
