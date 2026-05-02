verdiSetActWin -dock widgetDock_<Decl._Tree>
simSetSimulator "-vcssv" -exec "/home/st11/HW4/simv" -args
debImport "-dbdir" "/home/st11/HW4/simv.daidir"
debLoadSimResult /home/st11/HW4/waves.fsdb
wvCreateWindow
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
verdiSetActWin -dock widgetDock_<Inst._Tree>
wvSetCursor -win $_nWave2 45.318587
verdiSetActWin -win $_nWave2
wvSelectGroup -win $_nWave2 {G1}
verdiSetActWin -dock widgetDock_<Inst._Tree>
srcHBSelect "top" -win $_nTrace1
wvCreateWindow
wvSetPosition -win $_nWave3 {("G1" 0)}
wvOpenFile -win $_nWave3 {/home/st11/HW4/waves.fsdb}
srcHBAddObjectToWave -clipboard
wvDrop -win $_nWave3
wvTpfCloseForm -win $_nWave3
wvGetSignalClose -win $_nWave3
wvCloseWindow -win $_nWave3
verdiSetActWin -dock widgetDock_<Inst._Tree>
srcHBSelect "top" -win $_nTrace1
srcHBAddObjectToWave -clipboard
wvDrop -win $_nWave2
wvSelectGroup -win $_nWave2 {top}
verdiSetActWin -win $_nWave2
wvSetCursor -win $_nWave2 89.360595 -snap {("top" 0)}
wvSetCursor -win $_nWave2 243.448476 -snap {("mif(mem_if)" 4)}
wvSelectSignal -win $_nWave2 {( "top/mif(mem_if)" 4 )} 
verdiSetActWin -dock widgetDock_<Inst._Tree>
wvSetCursor -win $_nWave2 294.511673 -snap {("top" 0)}
verdiSetActWin -win $_nWave2
wvSelectGroup -win $_nWave2 {top}
verdiSetActWin -dock widgetDock_<Inst._Tree>
verdiSetActWin -win $_nWave2
sidSaveDesignSnapshot \
/home/st11/HW4/_SNAPSHOT/_hardcopy.snapshot \
-keynote \
{invoke directory: /home/st11/HW4
command line: -elab /home/st11/HW4/simv.daidir/kdb.elab++ -verdi
current trace scope: top
memo:}
debExit
