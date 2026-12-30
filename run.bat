@echo off
cd /d "%~dp0"
set "V=D:\vivado\Vivado\2019.2\bin"
call "%V%\xvlog.bat" cmp_sort4_ip.v cmp_sort4_reg.v sort_axi.v tb_cmp_sort4_ip.v tb_cmp_sort4_reg.v tb_axi.v
for %%s in (cmp_sort4_ip cmp_sort4_reg axi) do (
call "%V%\xelab.bat" tb_%%s -s sim_%%s -debug typical -mt off -log elab_%%s.log
call "%V%\xsim.bat" sim_%%s -R -log result_%%s.log
)
echo DONE
