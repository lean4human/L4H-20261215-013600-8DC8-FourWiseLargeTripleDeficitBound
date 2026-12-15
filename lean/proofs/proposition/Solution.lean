-- trureturing-ref: 9a8fa01275de5b8b4f1fc30999c2a6fcc1acdc09
import Target
import D5.S3.Combinatorics.SetFamilies.FourWiseLargeTripleDeficit

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn F hC hFour hThree
  exact D5.S3.Combinatorics.SetFamilies.FourWiseLargeTripleDeficit.minimum_degree_of_large_triple_deficit
    hn F hC hFour hThree
