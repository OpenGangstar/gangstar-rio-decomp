/* _ZN14ScriptCommands8CinePlay4skipEv
 * ScriptCommands::CinePlay::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11241
 * Address: 0x006050f4  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11241
 * Status: analysis listing
 */

006050f4 <_ZN14ScriptCommands8CinePlay4skipEv>:
  6050f4:	e92d4070 	push	{r4, r5, r6, lr}
  6050f8:	e1a05000 	mov	r5, r0
  6050fc:	ebf62ec7 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  605100:	e1a04000 	mov	r4, r0
  605104:	e3a00000 	mov	r0, #0	; 0x0
  605108:	e1a01004 	mov	r1, r4
  60510c:	ebfd5101 	bl	559518 <_ZN13ScriptManager20endCinematicCallbackEPN6glitch5scene19ITimelineControllerEPv>
  605110:	e1a00004 	mov	r0, r4
  605114:	ebfd4db7 	bl	5587f8 <_ZN13ScriptManager14cleanCinematicEv>
  605118:	e1a00005 	mov	r0, r5
  60511c:	eb000007 	bl	605140 <_ZN14ScriptCommands8CinePlay10revertTimeEv>
  605120:	e59f3014 	ldr	r3, [pc, #20]	; 60513c <_ZN14ScriptCommands8CinePlay4skipEv+0x48>
  605124:	e3a020ff 	mov	r2, #255	; 0xff
  605128:	e79f3003 	ldr	r3, [pc, r3]
  60512c:	e5832000 	str	r2, [r3]
  605130:	ebf62eba 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  605134:	e8bd4070 	pop	{r4, r5, r6, lr}
  605138:	eafd4818 	b	5571a0 <_ZN13ScriptManager20resumeRunningScriptsEv>
  60513c:	00881920 	.word	0x00881920
