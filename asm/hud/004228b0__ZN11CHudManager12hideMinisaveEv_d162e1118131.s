/* _ZN11CHudManager12hideMinisaveEv
 * CHudManager::hideMinisave()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 107
 * Address: 0x004228b0  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 107
 * Status: analysis listing
 */

004228b0 <_ZN11CHudManager12hideMinisaveEv>:
  4228b0:	e92d4010 	push	{r4, lr}
  4228b4:	e3a01000 	mov	r1, #0	; 0x0
  4228b8:	e1a04000 	mov	r4, r0
  4228bc:	e5900008 	ldr	r0, [r0, #8]
  4228c0:	eb000fec 	bl	426878 <_ZN11CWalkingHud12showMinisaveEb>
  4228c4:	e3a01000 	mov	r1, #0	; 0x0
  4228c8:	e594000c 	ldr	r0, [r4, #12]
  4228cc:	e8bd4010 	pop	{r4, lr}
  4228d0:	eaff4033 	b	3f29a4 <_ZN11CDrivingHud12showMinisaveEb>
