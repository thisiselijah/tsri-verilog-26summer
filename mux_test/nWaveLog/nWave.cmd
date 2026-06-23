verdiSetActWin -win $_nWave1
wvConvertFile -win $_nWave1 -o "/home/train/tsri08/vloglab/mux_test/mux.vcd.fsdb" \
           "/home/train/tsri08/vloglab/mux_test/mux.vcd"
wvSetPosition -win $_nWave1 {("G1" 0)}
wvOpenFile -win $_nWave1 {/home/train/tsri08/vloglab/mux_test/mux.vcd.fsdb}
wvAddAllSignals -win $_nWave1
wvResizeWindow -win $_nWave1 220 320 960 332
wvResizeWindow -win $_nWave1 220 320 960 333
wvResizeWindow -win $_nWave1 220 320 960 381
wvResizeWindow -win $_nWave1 220 320 960 464
wvResizeWindow -win $_nWave1 220 320 960 464
wvResizeWindow -win $_nWave1 220 320 960 528
wvResizeWindow -win $_nWave1 220 320 960 575
wvResizeWindow -win $_nWave1 220 320 960 590
wvResizeWindow -win $_nWave1 220 320 960 596
wvResizeWindow -win $_nWave1 220 320 959 596
wvResizeWindow -win $_nWave1 220 320 1002 596
wvResizeWindow -win $_nWave1 220 320 1135 596
wvResizeWindow -win $_nWave1 220 320 1202 596
wvResizeWindow -win $_nWave1 220 320 1215 596
wvResizeWindow -win $_nWave1 220 320 1233 596
wvResizeWindow -win $_nWave1 220 320 1259 596
wvResizeWindow -win $_nWave1 220 320 1352 596
wvResizeWindow -win $_nWave1 220 320 1393 596
wvResizeWindow -win $_nWave1 220 320 1395 596
wvResizeWindow -win $_nWave1 220 320 1396 596
wvResizeWindow -win $_nWave1 220 320 1397 596
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvClearAll -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/mux_test"
wvGetSignalSetScope -win $_nWave1 "/mux_test/mux"
wvGetSignalSetScope -win $_nWave1 "/mux_test"
wvSetPosition -win $_nWave1 {("G1" 2)}
wvSetPosition -win $_nWave1 {("G1" 2)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/mux_test/a} -height 16 \
{/mux_test/b} -height 16 \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 1 2 )} 
wvSetPosition -win $_nWave1 {("G1" 2)}
wvGetSignalSetScope -win $_nWave1 "/mux_test/mux"
wvSetPosition -win $_nWave1 {("G1" 2)}
wvSetPosition -win $_nWave1 {("G1" 2)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/mux_test/a} -height 16 \
{/mux_test/b} -height 16 \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 1 2 )} 
wvSetPosition -win $_nWave1 {("G1" 2)}
wvGetSignalClose -win $_nWave1
wvSetCursor -win $_nWave1 0.262902 -snap {("G1" 2)}
wvClearAll -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/mux_test"
wvGetSignalSetScope -win $_nWave1 "/mux_test/mux"
wvGetSignalSetScope -win $_nWave1 "/mux_test"
wvSetPosition -win $_nWave1 {("G1" 4)}
wvSetPosition -win $_nWave1 {("G1" 4)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/mux_test/a} -height 16 \
{/mux_test/b} -height 16 \
{/mux_test/out} -height 16 \
{/mux_test/sel} -height 16 \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 1 2 3 4 )} 
wvSetPosition -win $_nWave1 {("G1" 4)}
wvGetSignalClose -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvResizeWindow -win $_nWave1 220 320 1397 603
wvResizeWindow -win $_nWave1 220 313 1397 663
wvResizeWindow -win $_nWave1 220 253 1397 722
wvResizeWindow -win $_nWave1 220 194 1397 752
wvResizeWindow -win $_nWave1 220 164 1397 772
wvResizeWindow -win $_nWave1 220 144 1397 782
wvExit
