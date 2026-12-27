/* _ZN11CHudManager12showMinisaveEv
 * CHudManager::showMinisave()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2072
 * Address: 0x004227c4  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 2072
 * Status: analysis listing
 */

004227c4 <_ZN11CHudManager12showMinisaveEv>:
  4227c4:	e92d4010 	push	{r4, lr}
  4227c8:	e3a01001 	mov	r1, #1	; 0x1
  4227cc:	e1a04000 	mov	r4, r0
  4227d0:	e5900008 	ldr	r0, [r0, #8]
  4227d4:	eb001027 	bl	426878 <_ZN11CWalkingHud12showMinisaveEb>
  4227d8:	e3a01001 	mov	r1, #1	; 0x1
  4227dc:	e594000c 	ldr	r0, [r4, #12]
  4227e0:	e8bd4010 	pop	{r4, lr}
  4227e4:	eaff406e 	b	3f29a4 <_ZN11CDrivingHud12showMinisaveEb>
