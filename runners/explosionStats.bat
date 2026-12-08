set pbrt-location="..\build\Release/pbrt.exe"
set scene-location="..\scenes\explosion\explosion.pbrt"
set image-location="..\runners\Images\explosion.exr"
start "pbrt" %pbrt-location% --stats --pixelstats --outfile %image-location% %scene-location%