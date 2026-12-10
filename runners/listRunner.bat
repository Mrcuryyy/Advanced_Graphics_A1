set "pbrt_location=..\..\..\build\Release\pbrt.exe"
set "imgtool_location=..\..\..\build\Release\imgtool.exe"
set "image_folder=images\"
REM Add pbrt files here, {folder}\{pbrt_name}
REM NO DEEPER OR HIGHER
REM cuz NESTING of cd's going wrong
REM add single space between files
REM set "scenes=explosion\explosion killeroos\killeroo-simple"
set "scenesTxtFile=scenesToRun.txt"
set "aggregates=BVH KDTree"

SETLOCAL ENABLEDELAYEDEXPANSION
for /F %%s in (%scenesTxtFile%) do (
	set "input="
	for /f "tokens=* delims= " %%a in ("%%s") do set input=%%a
	for /l %%a in (1,1,100) do if "!input:~-1!"==" " set input=!input:~0,-1!
	set "image_name_main="
 	for %%F in ("!input!") do (
			set "image_name_main=%%~nxF"
	)
	set "folder=%image_folder%!image_name_main!"
	CD !folder! 2>NUL && CD "..\..\" || MD !folder!
    cd !folder!
	for %%g in (%aggregates%) do (
		set "image_name=!image_name_main!-%%g"
		if exist "..\..\..\scenes\!input!-%%g.pbrt" (
			%pbrt_location% --stats --pixelstats --outfile !image_name!".exr" "..\..\..\scenes\!input!-%%g.pbrt"
			start "imgtool" %imgtool_location% convert --outfile "_"!image_name!".png" !image_name!".exr" 2>NUL
			if %%g == BVH (
				start "imgtool" %imgtool_location% falsecolor --outfile "_"!image_name!"-Nodes_Visited.png" !image_name!"-BVH_Nodes_Visited.exr" 2>NUL
				start "imgtool" %imgtool_location% falsecolor --plusminus --outfile "_"!image_name!"-Nodes_Visited_PM.png" !image_name!"-BVH_Nodes_Visited.exr" 2>NUL
				start "imgtool" %imgtool_location% falsecolor --outfile "_"!image_name!"-Primitives_Checked.png" !image_name!"-BVH_Primitives_Checked.exr" 2>NUL
				start "imgtool" %imgtool_location% falsecolor --plusminus --outfile "_"!image_name!"-Primitives_Checked_PM.png" !image_name!"-BVH_Primitives_Checked.exr" 2>NUL
			)
			if %%g == KDTree (
				start "imgtool" %imgtool_location% falsecolor --outfile "_"!image_name!"-Nodes_Visited.png" !image_name!"-KDTree_Nodes_Visited.exr" 2>NUL
				start "imgtool" %imgtool_location% falsecolor --plusminus --outfile "_"!image_name!"-Nodes_Visited_PM.png" !image_name!"-KDTree_Nodes_Visited.exr" 2>NUL
				start "imgtool" %imgtool_location% falsecolor --outfile "_"!image_name!"-Primitives_Checked.png" !image_name!"-KDTree_Primitives_Checked.exr" 2>NUL
				start "imgtool" %imgtool_location% falsecolor --plusminus --outfile "_"!image_name!"-Primitives_Checked_PM.png" !image_name!"-KDTree_Primitives_Checked.exr" 2>NUL
			)
			start "imgtool" %imgtool_location% falsecolor --outfile "_"!image_name!"-Time.png" !image_name!"-time.exr" 2>NUL
			start "imgtool" %imgtool_location% falsecolor --plusminus --outfile "_"!image_name!"-Time_PM.png" !image_name!"-time.exr" 2>NUL
			start "imgtool" %imgtool_location% falsecolor --outfile "_"!image_name!"-Triangle_Intersection_Tests.png" !image_name!"-Intersections_Ray-Triangle intersection tests.exr" 2>NUL
			start "imgtool" %imgtool_location% falsecolor --plusminus --outfile "_"!image_name!"-Triangle_Intersection_Tests_PM.png" !image_name!"-Intersections_Ray-Triangle intersection tests.exr" 2>NUL
		)
		echo/
	)
	cd "..\..\"
	echo/
)