library(sf)
library(rgdal)
library(raster)
library(sp)


library(OpenStreetMap)


library(osmdata)
install.packages("rlang")

#treeH <- raster("E:/Google Drive/GIS/forest/Forest_height_2019_NAM.tif",
#             format="GTiff")

BB <- c(-75.4958,43.0102,-75.3087,43.0941)

# treeC <- crop(treeH, extent(c(-75.4958,-75.3087,43.0102,43.0941)))
#writeRaster(treeC, "E:/Google Drive/GIS/Kirkland/kirkland_height_2019.tif",
#            format="GTiff", overwrite=TRUE)
treeC <- raster("E:/Google Drive/GIS/Kirkland/kirkland_height_2019.tif")

big_streets <-  opq(bbox=BB)|>
  add_osm_feature(key = "highway", 
                  value = c("motorway", "primary", "motorway_link", "primary_link")) |>
  osmdata_sf()

plot(big_streets$osm_lines$geometry)

x <- opq (bbox = "greater london uk") |>
  add_osm_feature (key = "highway", value = "motorway") |>
  osmdata_sf ()

library(sf)
x <- opq(bbox =c(-75.4958,43.0102,-75.3087,43.0941))|>
  add_osm_feature (key = "highway", value = "motorway") |>
  osmdata_sf ()
x_sf <- osmdata_sf (opq_string (x))
sp::plot(cway_sev$osm_lines)


q1 <- opq ("Sevilla") |>
  add_osm_feature (key = "highway", value = "cycleway")
cway_sev <- osmdata_sf (q1)
sp::plot (cway_sev$osm_lines)


q1 <- opq (bbox =c(-75.4,43.0102,-75.3087,43.0941)) |>
  add_osm_feature (key = "highway", value = "cycleway")
cway_sev <- osmdata_sf (q1)
sp::plot (cway_sev$osm_lines)

