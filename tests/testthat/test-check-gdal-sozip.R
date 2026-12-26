test_that("GDAL version checked checked", {
  local_mocked_bindings(
    gdal_version = function(...) numeric_version("3.0.0")
  )
  expect_snapshot(
    error = TRUE,
    check_gdal_sozip()
  )
})

test_that("check_gdal_sozip() checks terra and gdalraster GDAL versions", {
  local_mocked_bindings(
    gdal = function(...) "3.0.0",
    .package = "terra"
  )
  expect_error(
    check_gdal_sozip(),
    "3.7"
  )

  skip_if_not_installed("gdalraster")
  local_mocked_bindings(
    gdal = function(...) "3.8.0",
    .package = "terra"
  )
  local_mocked_bindings(
    gdal_version = function(...) c("GDAL 3.0.0", "3000000", "20190101", "3.0.0"),
    .package = "gdalraster"
  )
  expect_error(
    check_gdal_sozip(),
    "3.7"
  )

  local_mocked_bindings(
    gdal_version = function(...) c("GDAL 3.8.0", "3080000", "20231114", "3.8.0"),
    .package = "gdalraster"
  )
  expect_no_error(check_gdal_sozip())
})
