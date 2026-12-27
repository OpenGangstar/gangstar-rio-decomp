/* _ZN11CHudManager4showEv
 * CHudManager::show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26570
 * Address: 0x004229c4  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 26570
 * Status: analysis listing
 */

004229c4 <_ZN11CHudManager4showEv>:
  4229c4:	e92d4010 	push	{r4, lr}
  4229c8:	e5903004 	ldr	r3, [r0, #4]
  4229cc:	e1a04000 	mov	r4, r0
  4229d0:	e1a00003 	mov	r0, r3
  4229d4:	e5933000 	ldr	r3, [r3]
  4229d8:	e1a0e00f 	mov	lr, pc
  4229dc:	e593f000 	ldr	pc, [r3]
  4229e0:	e59420cc 	ldr	r2, [r4, #204]
  4229e4:	e3a03000 	mov	r3, #0	; 0x0
  4229e8:	e5c230a1 	strb	r3, [r2, #161]
  4229ec:	e59420d4 	ldr	r2, [r4, #212]
  4229f0:	e5c230a1 	strb	r3, [r2, #161]
  4229f4:	e59420d8 	ldr	r2, [r4, #216]
  4229f8:	e5c230a1 	strb	r3, [r2, #161]
  4229fc:	e59420d0 	ldr	r2, [r4, #208]
  422a00:	e5c230a1 	strb	r3, [r2, #161]
  422a04:	e3a03001 	mov	r3, #1	; 0x1
  422a08:	e5c43115 	strb	r3, [r4, #277]
  422a0c:	e8bd8010 	pop	{r4, pc}
