/* _ZN14ScriptCommands8CinePlay6revertEv
 * ScriptCommands::CinePlay::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27144
 * Address: 0x006050b0  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27144
 * Status: analysis listing
 */

006050b0 <_ZN14ScriptCommands8CinePlay6revertEv>:
  6050b0:	e92d4070 	push	{r4, r5, r6, lr}
  6050b4:	e1a05000 	mov	r5, r0
  6050b8:	ebf62ed8 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  6050bc:	e5d035a8 	ldrb	r3, [r0, #1448]
  6050c0:	e1a04000 	mov	r4, r0
  6050c4:	e3530000 	cmp	r3, #0	; 0x0
  6050c8:	0a000004 	beq	6050e0 <_ZN14ScriptCommands8CinePlay6revertEv+0x30>
  6050cc:	e3a00000 	mov	r0, #0	; 0x0
  6050d0:	e1a01004 	mov	r1, r4
  6050d4:	ebfd510f 	bl	559518 <_ZN13ScriptManager20endCinematicCallbackEPN6glitch5scene19ITimelineControllerEPv>
  6050d8:	e1a00004 	mov	r0, r4
  6050dc:	ebfd4dc5 	bl	5587f8 <_ZN13ScriptManager14cleanCinematicEv>
  6050e0:	e1a00005 	mov	r0, r5
  6050e4:	eb000015 	bl	605140 <_ZN14ScriptCommands8CinePlay10revertTimeEv>
  6050e8:	ebf62ecc 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  6050ec:	e8bd4070 	pop	{r4, r5, r6, lr}
  6050f0:	eafd482a 	b	5571a0 <_ZN13ScriptManager20resumeRunningScriptsEv>
