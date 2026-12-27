/* _ZN11FileManager28_Debug_ClearLoadedRessourcesEv
 * FileManager::_Debug_ClearLoadedRessources()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35168
 * Address: 0x003903b0  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager; source candidate from embedded path
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Alias symbol indices: 35168
 * Status: analysis listing
 */

003903b0 <_ZN11FileManager28_Debug_ClearLoadedRessourcesEv>:
  3903b0:	e5903000 	ldr	r3, [r0]
  3903b4:	e5933000 	ldr	r3, [r3]
  3903b8:	e3530000 	cmp	r3, #0	; 0x0
  3903bc:	d12fff1e 	bxle	lr
  3903c0:	e3a03000 	mov	r3, #0	; 0x0
  3903c4:	e1a01003 	mov	r1, r3
  3903c8:	e5902008 	ldr	r2, [r0, #8]
  3903cc:	e0822203 	add	r2, r2, r3, lsl #4
  3903d0:	e2833001 	add	r3, r3, #1	; 0x1
  3903d4:	e5c2100c 	strb	r1, [r2, #12]
  3903d8:	e5902000 	ldr	r2, [r0]
  3903dc:	e5922000 	ldr	r2, [r2]
  3903e0:	e1520003 	cmp	r2, r3
  3903e4:	cafffff7 	bgt	3903c8 <_ZN11FileManager28_Debug_ClearLoadedRessourcesEv+0x18>
  3903e8:	e12fff1e 	bx	lr
