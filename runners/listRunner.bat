set "pbrt_location=..\..\..\build\Release\pbrt.exe"
set "image_folder=images\"
REM Add pbrt files here, {folder}\{pbrt_name}
REM NO DEEPER OR HIGHER
REM cuz NESTING of cd's going wrong
REM add single space between files
set "scenes=explosion\explosion killeroos\killeroo-simple"

SETLOCAL ENABLEDELAYEDEXPANSION
for %%s in (%scenes%) do (
	set "image_name="
 	for %%F in (%%s) do (
			set "image_name=%%~nxF"
	)
	set "folder=%image_folder%!image_name!"
	CD !folder! 2>NUL && CD "..\..\" || MD !folder!
    cd !folder!
	start "pbrt" %pbrt_location% --stats --pixelstats --outfile !image_name!".exr" "..\..\..\scenes\%%s.pbrt"
	cd "..\..\"
	echo/
)