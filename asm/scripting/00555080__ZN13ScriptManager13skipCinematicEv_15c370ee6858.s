/* _ZN13ScriptManager13skipCinematicEv
 * ScriptManager::skipCinematic()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8092
 * Address: 0x00555080  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 8092
 * Status: analysis listing
 */

00555080 <_ZN13ScriptManager13skipCinematicEv>:
  555080:	e92d4070 	push	{r4, r5, r6, lr}
  555084:	e5905548 	ldr	r5, [r0, #1352]
  555088:	e1a00005 	mov	r0, r5
  55508c:	e5953000 	ldr	r3, [r5]
  555090:	e5934010 	ldr	r4, [r3, #16]
  555094:	e1a0e00f 	mov	lr, pc
  555098:	e593f034 	ldr	pc, [r3, #52]
  55509c:	e1a01000 	mov	r1, r0
  5550a0:	e1a00005 	mov	r0, r5
  5550a4:	e12fff34 	blx	r4
  5550a8:	e8bd8070 	pop	{r4, r5, r6, pc}
