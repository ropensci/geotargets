test_that("GDAL version checked checked", {
  local_mocked_bindings(
    gdal_version = function(...) "3.0.0"
  )
  expect_snapshot(
    error = TRUE,
    check_gdal_shz()
  )
})

test_that("check_gdal_shz() checks terra's GDAL version", {
  local_mocked_bindings(
    gdal = function(...) "3.0.0",
    .package = "terra"
  )
  expect_error(
    check_gdal_shz(),
    "3.1"
  )

  local_mocked_bindings(
    gdal = function(...) "3.1.0",
    .package = "terra"
  )
  if (requireNamespace("gdalraster", quietly = TRUE)) {
    local_mocked_bindings(
      gdal_version = function(...) stop("gdalraster should not be called"),
      .package = "gdalraster"
    )
  }
  expect_no_error(check_gdal_shz())
})
