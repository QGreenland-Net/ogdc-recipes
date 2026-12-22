# BedMachine Ice Thickness

Visualization recipe that tiles the BedMachine ice thickness GeoTIFF into
`WGS1984Quad` web tiles (zoom 0-11) and per-tile GeoTIFFs.

## Input

A single-band GeoTIFF converted from the BedMachine NetCDF, read from
`/var/data/curation/BedMachine` through a `pvc_mount` input:

- CRS EPSG:3413, 150 m resolution
- No nodata value set in the file; `0` means no ice

## Output

- `output/web_tiles/ice-thickness/...`: PNG tiles styled with a dark-blue to
  white palette over `[0.001, 3500]` m. Pixels equal to `0` (no ice) are
  transparent.
- `output/geotiff/...`: per-tile GeoTIFFs.

## Notes

- The original `make-tiles.py` made values outside `[0.001, 3500]`
  transparent. The only such value in this file is `0`, so `nodata_val: 0`
  masks the same pixels.
