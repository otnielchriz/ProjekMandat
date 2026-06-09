@echo off

cd /d "C:\Users\hp\Downloads\pdi-ce-11.0.0.0-237 (2)\pdi-ce-11.0.0.0-237\data-integration"

Kitchen.bat ^
/file:"C:\Users\hp\Documents\projek_mandat\Pentaho\JobAutomation.kjb" ^
/level:Detailed ^
> "C:\Users\hp\Documents\projek_mandat\etl_log.txt" 2>&1