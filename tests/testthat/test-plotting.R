test_that("plot.single_ab_validation runs without error", {
  gold <- c("<0.25", "8", "64", ">64")
  test <- c("<0.25", "2", "16", "64")
  val <- compare_mic(gold, test)

  # expect no error (warnings are acceptable)
  expect_error(plot(val), NA)
  expect_error(plot(val, match_axes = FALSE), NA)
})

test_that("plot.multi_ab_validation runs without error", {
  gold <- c("<0.25", "8", "64", ">64", "0.5")
  test <- c("<0.25", "2", "16", "64", "1")
  ab <- c("AMK", "AMK", "CIP", "CIP", "AMK")
  val <- compare_mic(gold, test, ab = ab)

  # default should run (our multi-ab function falls back to single when faceting not requested)
  expect_error(plot(val), NA)

  # explicit faceting should also run (allow warnings)
  expect_error(plot(val, facet_wrap_ncol = 2), NA)
})

test_that("plot.mic_validation adjusts geom_text size via text_size", {
  gold <- c("<0.25", "8", "64", ">64")
  test <- c("<0.25", "2", "16", "64")
  val_single <- compare_mic(gold, test)

  p_default <- plot(val_single)
  p_custom <- plot(val_single, text_size = 10)
  expect_equal(unique(ggplot2::layer_data(p_custom, 2)[["size"]]), 10)
  expect_false(identical(unique(ggplot2::layer_data(p_default, 2)[["size"]]), 10))

  ab <- c("AMK", "AMK", "CIP", "CIP")
  val_multi <- compare_mic(gold, test, ab = ab)

  p_pooled <- plot(val_multi, text_size = 8)
  expect_equal(unique(ggplot2::layer_data(p_pooled, 2)[["size"]]), 8)

  p_faceted <- plot(val_multi, facet_wrap_ncol = 2, text_size = 6)
  expect_equal(unique(ggplot2::layer_data(p_faceted, 2)[["size"]]), 6)

  expect_error(plot(val_single, text_size = -1), "positive number")
  expect_error(plot(val_single, text_size = "10"), "positive number")
  expect_error(plot(val_single, text_size = NA_real_), "positive number")
  expect_error(plot(val_single, text_size = Inf), "positive number")
  expect_error(plot(val_single, text_size = c(1, 2)), "positive number")
})
